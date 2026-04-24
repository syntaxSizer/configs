" ============================================================================
" 1. AUTO-INSTALL PLUGIN MANAGER
" ============================================================================
if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin('~/.vim/plugged')
" Add this line in your Plug section
Plug 'skanehira/docker-compose.vim'
Plug 'tpope/vim-sensible'
Plug 'itchyny/lightline.vim'
Plug 'joshdick/onedark.vim'
Plug 'preservim/nerdtree'
Plug 'jpalardy/vim-slime'
Plug 'tpope/vim-fugitive'
Plug 'skanehira/denops-docker.vim'
Plug 'vim-denops/denops.vim'
Plug 'neoclide/coc.nvim', {'branch': 'release'} 
Plug 'sheerun/vim-polyglot'
Plug 'jiangmiao/auto-pairs'
Plug 'tpope/vim-commentary'
call plug#end()

" ============================================================================
" 2. CORE SETTINGS
" ============================================================================
set nocompatible
filetype plugin indent on
syntax on

set number relativenumber
set cursorline showmatch termguicolors
set background=dark
silent! colorscheme onedark

set tw=79 nowrap colorcolumn=80
set tabstop=4 softtabstop=4 shiftwidth=4 expandtab smarttab
set ignorecase smartcase hlsearch incsearch
set clipboard=unnamed autoread history=1000
set undofile
set undodir=~/.vim/undodir

" ============================================================================
" 3. THE "NO-ERROR" ENVIRONMENT FIXES
" ============================================================================

" FIX E684: Improved TMUX/Slime Logic
let g:slime_target = "tmux"
let g:slime_paste_file = "$HOME/.slime_paste"

" Docker compose alias
let g:docker_compose_command = 'docker compose'

" Defensive check for TMUX to prevent List Index errors
if exists('$TMUX') && len(split($TMUX, ',')) > 0
    let s:tmux_socket = split($TMUX, ',')[0]
    let g:slime_default_config = {"socket_name": s:tmux_socket, "target_pane": ":.2"}
else
    let g:slime_default_config = {"socket_name": "default", "target_pane": ":.2"}
endif

" FIX DENO PATH: Check /opt/homebrew first (M-series), then /usr/local (Intel)
if executable('/opt/homebrew/bin/deno')
    let g:denops#deno = '/opt/homebrew/bin/deno'
elseif executable('/usr/local/bin/deno')
    let g:denops#deno = '/usr/local/bin/deno'
endif

" FIX NODE PATH for CoC
if executable('/opt/homebrew/bin/node')
    let g:coc_node_path = '/opt/homebrew/bin/node'
endif

" UI Refinements
set list listchars=tab:▸\ ,trail:·,extends:❯,precedes:❮,nbsp:×
set showbreak=…

" ============================================================================
" 4. KEY MAPPINGS
" ============================================================================
let mapleader = " "
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>n :NERDTreeToggle<CR>
nnoremap <leader><CR> :noh<CR>
nnoremap <C-J> <C-W><C-J>
nnoremap <C-K> <C-W><C-K>
nnoremap <C-L> <C-W><C-L>
nnoremap <C-H> <C-W><C-H>
imap <C-F> {<CR>}<Esc>O
nnoremap <leader>dk :Docker<CR>
set autochdir
nnoremap <leader>l :vsp | term dc logs -f backend<CR>

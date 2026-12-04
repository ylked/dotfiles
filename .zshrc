export DOTFILES_DIR="${${(%):-%x}:A:h}"

source "$DOTFILES_DIR/exports.zsh"

if [[ -f $DOTFILES_DIR/local.zsh ]]; then
  source $DOTFILES_DIR/local.zsh
fi

if [[ -f $DOTFILES_DIR/.env ]]; then
  set -a
  source $DOTFILES_DIR/.env
  set +a
fi

if command -v nvim >/dev/null 2>&1; then
    export EDITOR=nvim
elif command -v vim >/dev/null 2>&1; then
    export EDITOR=vim
else
    export EDITOR=vi
fi

plugins=(git zsh-autosuggestions zsh-syntax-highlighting docker)

export ZSH="$HOME/.oh-my-zsh"
source $ZSH/oh-my-zsh.sh

# After oh-my-zsh: zoxide registers its `cd` completion with compdef, which
# only exists once oh-my-zsh has run compinit.
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh --cmd cd)"
fi

# Sourced last: oh-my-zsh hard-overrides aliases such as `ls`, so our
# definitions have to come after it to survive.
source "$DOTFILES_DIR/aliases.zsh"

From: "rverma-sf" <rverma-sf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: version 0.39.1 fails to build on aarch64-darwin (Darwin with Home-Manager)
Date: Sun, 09 Mar 2025 02:15:47 +0000
Message-ID: <388020.c2708625062@nixpkgs.nixlore.dev>
In-Reply-To: <388020@nixpkgs.nixlore.dev>
References: <388020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388020#issuecomment-2708625062
X-GitHub-Login: rverma-sf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if the proposed resolution is correct one. Further the error message is contrary not at all connected to this.

@gesker can you suggest what might be culprit for me. My env is
```
TMPDIR=/var/folders/k4/d0rr2rrx1nn8574pn4n6hknm0000gn/T/
__CFBundleIdentifier=com.apple.Terminal
XPC_FLAGS=0x0
TERM=xterm-256color
SSH_AUTH_SOCK=/private/tmp/com.apple.launchd.Vtpy8fvFSF/Listeners
XPC_SERVICE_NAME=0
TERM_PROGRAM=Apple_Terminal
TERM_PROGRAM_VERSION=455
LC_CTYPE=UTF-8
TERM_SESSION_ID=23AF2369-BCE4-45C6-A5C4-E63D89D9A904
SHELL=/bin/zsh
HOME=/Users/rverma
LOGNAME=rverma
USER=rverma
PATH=/opt/homebrew/bin:/opt/homebrew/sbin:/Users/rverma/.local/bin:/Users/rverma/go/bin:/Users/rverma/.nix-profile/bin:/etc/profiles/per-user/rverma/bin:/run/current-system/sw/bin:/nix/var/nix/profiles/default/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:/Users/rverma/.krew/bin
SHLVL=1
PWD=/Users/rverma
OLDPWD=/Users/rverma
__NIX_DARWIN_SET_ENVIRONMENT_DONE=1
EDITOR=nvim
GOPATH=/Users/rverma/go
JAVA_HOME=/nix/store/c3b63wsrqxkq0dl5v85f0fkjr3f3lkw5-onejdk-17-17.0.12.0.101+65
JAVA_HOME_17=/nix/store/c3b63wsrqxkq0dl5v85f0fkjr3f3lkw5-onejdk-17-17.0.12.0.101+65
JAVA_HOME_21=/nix/store/nyq778s2ycaz7b4hgqm2b3smvx7057m5-onejdk-21-21.0.4.0.101+34
NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
PAGER=less -R
TERMINFO_DIRS=/Users/rverma/.nix-profile/share/terminfo:/etc/profiles/per-user/rverma/share/terminfo:/run/current-system/sw/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/usr/share/terminfo
XDG_CONFIG_DIRS=/Users/rverma/.nix-profile/etc/xdg:/etc/profiles/per-user/rverma/etc/xdg:/run/current-system/sw/etc/xdg:/nix/var/nix/profiles/default/etc/xdg
XDG_DATA_DIRS=/Users/rverma/.nix-profile/share:/etc/profiles/per-user/rverma/share:/run/current-system/sw/share:/nix/var/nix/profiles/default/share
NIX_USER_PROFILE_DIR=/nix/var/nix/profiles/per-user/rverma
NIX_PROFILES=/nix/var/nix/profiles/default /run/current-system/sw /etc/profiles/per-user/rverma /Users/rverma/.nix-profile
__HM_SESS_VARS_SOURCED=1
FZF_DEFAULT_COMMAND=find .
FZF_DEFAULT_OPTS=--bind '?:toggle-preview' --bind 'ctrl-a:select-all' --bind 'ctrl-e:execute(echo {+} | xargs -o nvim)' --bind 'ctrl-y:execute-silent(echo {+} | pbcopy)' --color='hl:148,hl+:154,pointer:032,marker:010,bg+:237,gutter:008' --height=40% --info=inline --layout=reverse --multi --preview '([[ -f {}  ]] && (bat --color=always --style=numbers,changes {} || cat {})) || ([[ -d {}  ]] && (tree -C {} | less)) || echo {} 2> /dev/null | head -200' --preview-window=:hidden --prompt='~ ' --pointer='▶' --marker='✓'
__HM_ZSH_SESS_VARS_SOURCED=1
GRANTED_AWS_CONFIG_FILE=/Users/rverma/.aws/config 
AWS_REGION=ap-south-1 <--removed
KUBECONFIG=/Users/rverma/.kube/config 
VISUAL=nvim
HOMEBREW_PREFIX=/opt/homebrew
HOMEBREW_CELLAR=/opt/homebrew/Cellar
HOMEBREW_REPOSITORY=/opt/homebrew/Library/.homebrew-is-managed-by-nix
INFOPATH=/opt/homebrew/share/info:
ATUIN_SESSION=019578a208ff704299515f6d3eb21c1c
P9K_SSH=0
_P9K_SSH_TTY=/dev/ttys002
P9K_TTY=old
_P9K_TTY=/dev/ttys002
ATUIN_HISTORY_ID=019578a2157078629e53aa30a51336a9
_=/usr/bin/printenv
```

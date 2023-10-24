From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use `--pipe` instead of `--pty`
Date: Tue, 24 Oct 2023 09:17:54 +0000
Message-ID: <262985.c1776833918@nixpkgs.nixlore.dev>
In-Reply-To: <262985@nixpkgs.nixlore.dev>
References: <262985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262985#issuecomment-1776833918
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a big change. It seems to revert the environment cleaning behavior that was introduced in the original PR. It's a smaller change compared to before, but is that what we want? Maybe add `env -i` into the `systemd-run` invocation as well?

Can confirm, didn't know about this:

```
$ sudo systemd-run --collect --no-ask-password --scope --quiet --same-dir  env                                                                                                                                                                                                          10:09:23
LANG=en_IE.UTF-8
XDG_CURRENT_DESKTOP=sway
TERM=xterm-kitty
DISPLAY=:0
TERMINFO_DIRS=/home/thiagoko/.nix-profile/share/terminfo:/nix/profile/share/terminfo:/home/thiagoko/.local/state/nix/profile/share/terminfo:/etc/profiles/per-user/thiagoko/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo
LC_CTYPE=pt_BR.UTF-8
PATH=/home/thiagoko/.local/bin:/nix/store/444jzask4nm2i9vgih417mnfwlzzvd9i-kitty-0.30.1/bin:/nix/store/1viygd70s3wwkm9lhgvmrqdpchi60jg9-imagemagick-7.1.1-19/bin:/nix/store/xj5dj14cmqbfzaicqn7x6bzfx9mal6p1-ncurses-6.4-dev/bin:/run/wrappers/bin:/home/thiagoko/.nix-profile/bin:/nix/profile/bin:/home/thiagoko/.local/state/nix/profile/bin:/etc/profiles/per-user/thiagoko/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/home/thiagoko/.config/emacs/bin:/home/thiagoko/.npm-packages/bin:/home/thiagoko/.go/bin:/home/thiagoko/.zsh/plugins/zim-completion:/home/thiagoko/.zsh/plugins/zim-input:/home/thiagoko/.zsh/plugins/zim-git:/home/thiagoko/.zsh/plugins/zim-ssh:/home/thiagoko/.zsh/plugins/zim-utility:/home/thiagoko/.zsh/plugins/pure:/home/thiagoko/.zsh/plugins/zsh-autopair:/home/thiagoko/.zsh/plugins/zsh-completions:/home/thiagoko/.zsh/plugins/zsh-syntax-highlighting:/home/thiagoko/.zsh/plugins/zsh-history-substring-search
COLORTERM=truecolor
TERMINFO=/nix/store/444jzask4nm2i9vgih417mnfwlzzvd9i-kitty-0.30.1/lib/kitty/terminfo
LS_COLORS=rs=0:di=01;34:ln=01;36:mh=00:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:mi=00:su=37;41:sg=30;43:ca=00:tw=30;42:ow=34;42:st=37;44:ex=01;32:*.tar=01;31:*.tgz=01;31:*.arc=01;31:*.arj=01;31:*.taz=01;31:*.lha=01;31:*.lz4=01;31:*.lzh=01;31:*.lzma=01;31:*.tlz=01;31:*.txz=01;31:*.tzo=01;31:*.t7z=01;31:*.zip=01;31:*.z=01;31:*.dz=01;31:*.gz=01;31:*.lrz=01;31:*.lz=01;31:*.lzo=01;31:*.xz=01;31:*.zst=01;31:*.tzst=01;31:*.bz2=01;31:*.bz=01;31:*.tbz=01;31:*.tbz2=01;31:*.tz=01;31:*.deb=01;31:*.rpm=01;31:*.jar=01;31:*.war=01;31:*.ear=01;31:*.sar=01;31:*.rar=01;31:*.alz=01;31:*.ace=01;31:*.zoo=01;31:*.cpio=01;31:*.7z=01;31:*.rz=01;31:*.cab=01;31:*.wim=01;31:*.swm=01;31:*.dwm=01;31:*.esd=01;31:*.avif=01;35:*.jpg=01;35:*.jpeg=01;35:*.mjpg=01;35:*.mjpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.svg=01;35:*.svgz=01;35:*.mng=01;35:*.pcx=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.m2v=01;35:*.mkv=01;35:*.webm=01;35:*.webp=01;35:*.ogm=01;35:*.mp4=01;35:*.m4v=01;35:*.mp4v=01;35:*.vob=01;35:*.qt=01;35:*.nuv=01;35:*.wmv=01;35:*.asf=01;35:*.rm=01;35:*.rmvb=01;35:*.flc=01;35:*.avi=01;35:*.fli=01;35:*.flv=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.yuv=01;35:*.cgm=01;35:*.emf=01;35:*.ogv=01;35:*.ogx=01;35:*.aac=00;36:*.au=00;36:*.flac=00;36:*.m4a=00;36:*.mid=00;36:*.midi=00;36:*.mka=00;36:*.mp3=00;36:*.mpc=00;36:*.ogg=00;36:*.ra=00;36:*.wav=00;36:*.oga=00;36:*.opus=00;36:*.spx=00;36:*.xspf=00;36:*~=00;90:*#=00;90:*.bak=00;90:*.old=00;90:*.orig=00;90:*.part=00;90:*.rej=00;90:*.swp=00;90:*.tmp=00;90:*.dpkg-dist=00;90:*.dpkg-old=00;90:*.ucf-dist=00;90:*.ucf-new=00;90:*.ucf-old=00;90:*.rpmnew=00;90:*.rpmorig=00;90:*.rpmsave=00;90:
SSH_AUTH_SOCK=/tmp/ssh-XXXXXXsg4EuO/agent.3740
MAIL=/var/mail/root
LOGNAME=root
USER=root
HOME=/root
SHELL=/run/current-system/sw/bin/bash
SUDO_COMMAND=/run/current-system/sw/bin/systemd-run --collect --no-ask-password --scope --quiet --same-dir env
SUDO_USER=thiagoko
SUDO_UID=1000
SUDO_GID=100
GIO_EXTRA_MODULES=/nix/store/74z0q6qcc86xrf5k95g398ydrvz7sa3m-dconf-0.40.0-lib/lib/gio/modules
GTK_PATH=/root/.nix-profile/lib/gtk-2.0:/root/.nix-profile/lib/gtk-3.0:/root/.nix-profile/lib/gtk-4.0:/nix/profile/lib/gtk-2.0:/nix/profile/lib/gtk-3.0:/nix/profile/lib/gtk-4.0:/root/.local/state/nix/profile/lib/gtk-2.0:/root/.local/state/nix/profile/lib/gtk-3.0:/root/.local/state/nix/profile/lib/gtk-4.0:/etc/profiles/per-user/root/lib/gtk-2.0:/etc/profiles/per-user/root/lib/gtk-3.0:/etc/profiles/per-user/root/lib/gtk-4.0:/nix/var/nix/profiles/default/lib/gtk-2.0:/nix/var/nix/profiles/default/lib/gtk-3.0:/nix/var/nix/profiles/default/lib/gtk-4.0:/run/current-system/sw/lib/gtk-2.0:/run/current-system/sw/lib/gtk-3.0:/run/current-system/sw/lib/gtk-4.0
INFOPATH=/root/.nix-profile/info:/root/.nix-profile/share/info:/nix/profile/info:/nix/profile/share/info:/root/.local/state/nix/profile/info:/root/.local/state/nix/profile/share/info:/etc/profiles/per-user/root/info:/etc/profiles/per-user/root/share/info:/nix/var/nix/profiles/default/info:/nix/var/nix/profiles/default/share/info:/run/current-system/sw/info:/run/current-system/sw/share/info
LIBEXEC_PATH=/root/.nix-profile/lib/libexec:/nix/profile/lib/libexec:/root/.local/state/nix/profile/lib/libexec:/etc/profiles/per-user/root/lib/libexec:/nix/var/nix/profiles/default/lib/libexec:/run/current-system/sw/lib/libexec
LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive
NIX_PATH=nixpkgs=/nix/store/4smdp3v5a9bcg1hpdhl2hs70rq385ykq-source
QTWEBKIT_PLUGIN_PATH=/root/.nix-profile/lib/mozilla/plugins/:/nix/profile/lib/mozilla/plugins/:/root/.local/state/nix/profile/lib/mozilla/plugins/:/etc/profiles/per-user/root/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current-system/sw/lib/mozilla/plugins/
TZDIR=/etc/zoneinfo
XCURSOR_PATH=/root/.icons:/root/.local/share/icons:/root/.nix-profile/share/icons:/root/.nix-profile/share/pixmaps:/nix/profile/share/icons:/nix/profile/share/pixmaps:/root/.local/state/nix/profile/share/icons:/root/.local/state/nix/profile/share/pixmaps:/etc/profiles/per-user/root/share/icons:/etc/profiles/per-user/root/share/pixmaps:/nix/var/nix/profiles/default/share/icons:/nix/var/nix/profiles/default/share/pixmaps:/run/current-system/sw/share/icons:/run/current-system/sw/share/pixmaps
XDG_CONFIG_DIRS=/etc/xdg:/root/.nix-profile/etc/xdg:/nix/profile/etc/xdg:/root/.local/state/nix/profile/etc/xdg:/etc/profiles/per-user/root/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg
XDG_DATA_DIRS=/nix/store/49iir6vqp9i726ifpwj2jg8ig43jr96r-desktops/share:/root/.nix-profile/share:/nix/profile/share:/root/.local/state/nix/profile/share:/etc/profiles/per-user/root/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
XDG_DESKTOP_PORTAL_DIR=/nix/store/fx9x0r8p5hg46b890spc61wc3drxvjra-xdg-portals/share/xdg-desktop-portal/portals
INVOCATION_ID=1254b0219e394e3caa94df9583380576
```

```
> Sounds risky. Might this defeat the original purpose of isolating the activation from the caller's lifetime?
```

The main issue #258571 is the TTY disconnections that happen because a combination of SSH+network restart causes. I assume by the simple fact that `systemd-run` disconnect the TTYs it would work fine, but it is true that the current solution is probably more reliable.

Anyway, I also discovered this:

```
$ sudo systemd-run --collect --no-ask-password --collect --quiet --same-dir --pipe --scope env
--pty/--pipe is not compatible in timer or --scope mode.
```

So `--pipe` and `--scope` doesn't combine, and I think the only reason it is working in the tests is because `systemd-run` would ignore the error if it in script mode. I will need to find another solution for this.

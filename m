From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: use makeShellWrapper instead to wrap program to support command line options
Date: Thu, 11 Apr 2024 08:29:15 +0000
Message-ID: <300443.r1993590280@nixpkgs.nixlore.dev>
In-Reply-To: <300443@nixpkgs.nixlore.dev>
References: <300443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300443#pullrequestreview-1993590280
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`./result/bin/qq`:

```
#! /nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash -e
XDG_DATA_DIRS=${XDG_DATA_DIRS:+':'$XDG_DATA_DIRS':'}
XDG_DATA_DIRS=${XDG_DATA_DIRS/':''/nix/store/207cqakykajjglbs6mwrprijwkanhnzz-gtk+3-3.24.41/share/gsettings-schemas/gtk+3-3.24.41'':'/':'}
XDG_DATA_DIRS='/nix/store/207cqakykajjglbs6mwrprijwkanhnzz-gtk+3-3.24.41/share/gsettings-schemas/gtk+3-3.24.41'$XDG_DATA_DIRS
XDG_DATA_DIRS=${XDG_DATA_DIRS#':'}
XDG_DATA_DIRS=${XDG_DATA_DIRS%':'}
export XDG_DATA_DIRS
XDG_DATA_DIRS=${XDG_DATA_DIRS:+':'$XDG_DATA_DIRS':'}
XDG_DATA_DIRS=${XDG_DATA_DIRS/':''/nix/store/glky0wjlb1jc81awd8ddajr4fay1w27w-gsettings-desktop-schemas-45.0/share/gsettings-schemas/gsettings-desktop-schemas-45.0'':'/':'}
XDG_DATA_DIRS='/nix/store/glky0wjlb1jc81awd8ddajr4fay1w27w-gsettings-desktop-schemas-45.0/share/gsettings-schemas/gsettings-desktop-schemas-45.0'$XDG_DATA_DIRS
XDG_DATA_DIRS=${XDG_DATA_DIRS#':'}
XDG_DATA_DIRS=${XDG_DATA_DIRS%':'}
export XDG_DATA_DIRS
LD_LIBRARY_PATH=${LD_LIBRARY_PATH:+':'$LD_LIBRARY_PATH':'}
LD_LIBRARY_PATH=${LD_LIBRARY_PATH/':''/nix/store/lbzynp5cixq6plirnww65qlb6blf44x9-libGL-1.7.0/lib'':'/':'}
LD_LIBRARY_PATH='/nix/store/lbzynp5cixq6plirnww65qlb6blf44x9-libGL-1.7.0/lib'$LD_LIBRARY_PATH
LD_LIBRARY_PATH=${LD_LIBRARY_PATH#':'}
LD_LIBRARY_PATH=${LD_LIBRARY_PATH%':'}
export LD_LIBRARY_PATH
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES:+':'$GIO_EXTRA_MODULES':'}
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES/':''/nix/store/4w42z3xzhsr0zxqy9w3mag42n73n1xwz-dconf-0.40.0-lib/lib/gio/modules'':'/':'}
GIO_EXTRA_MODULES='/nix/store/4w42z3xzhsr0zxqy9w3mag42n73n1xwz-dconf-0.40.0-lib/lib/gio/modules'$GIO_EXTRA_MODULES
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES#':'}
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES%':'}
export GIO_EXTRA_MODULES
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES:+':'$GIO_EXTRA_MODULES':'}
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES/':''/nix/store/4w42z3xzhsr0zxqy9w3mag42n73n1xwz-dconf-0.40.0-lib/lib/gio/modules'':'/':'}
GIO_EXTRA_MODULES='/nix/store/4w42z3xzhsr0zxqy9w3mag42n73n1xwz-dconf-0.40.0-lib/lib/gio/modules'$GIO_EXTRA_MODULES
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES#':'}
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES%':'}
export GIO_EXTRA_MODULES
exec "/nix/store/rbvbaa902vhc9i2p6q04mkjicjxkv4yj-qq-3.2.5-21453/opt/QQ/qq"  ${NIXOS_OZONE_WL:+${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}} "$@" 
```

Diff lgtm.

Reviewed-by: Aleksanaa <Aleksanaa@users.noreply.github.com>

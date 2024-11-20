From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to export NIX_XDG_DESKTOP_PORTAL_DIR to user systemd environment under sway too
Date: Wed, 20 Nov 2024 14:45:03 +0000
Message-ID: <357464.c2488775651@nixpkgs.nixlore.dev>
In-Reply-To: <357464@nixpkgs.nixlore.dev>
References: <357464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357464#issuecomment-2488775651
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do use `programs.sway.enable = true`. And it does set it in my environment
```
$ echo $NIX_XDG_DESKTOP_PORTAL_DIR
/run/current-system/sw/share/xdg-desktop-portal/portals
```
It is just that this isn't being copied to the user systemd environment (so services started by systemd don't see it)
```
$ systemctl --user show-environment
CUPS_DATADIR=/nix/store/djhvfw1wf14mar9my3dmb491g8zmdkzc-cups-progs/share/cups
GDK_PIXBUF_MODULE_FILE=/nix/store/iq8i90xi6qwyq60n28fwpd1lqlpqsks0-gdk-pixbuf-loaders.cache
GIO_EXTRA_MODULES=/nix/store/wv07mkwb06kbms7y20kcg174scg9gacl-dconf-0.40.0-lib/lib/gio/modules
GTK_A11Y=none
GTK_PATH=/home/tyson/.nix-profile/lib/gtk-2.0:/home/tyson/.nix-profile/lib/gtk-3.0:/home/tyson/.nix-profile/lib/gtk-4.0:/nix/profile/lib/gtk-2.0:/nix/profile/lib/gtk-3.0:/nix/profile/lib/gtk-4.0:/home/tyson/.local/state/nix/profile/lib/gtk-2.0:/home/tyson/.local/state/nix>
HOME=/home/tyson
INFOPATH=/home/tyson/.nix-profile/info:/home/tyson/.nix-profile/share/info:/nix/profile/info:/nix/profile/share/info:/home/tyson/.local/state/nix/profile/info:/home/tyson/.local/state/nix/profile/share/info:/etc/profiles/per-user/tyson/info:/etc/profiles/per-user/tyson/sh>
KPACKAGE_DEP_RESOLVERS_PATH=/nix/store/2khzq9a39n1c7604pgd9d3yazqn91mf2-frameworkintegration-5.116.0/libexec/kf5/kpackagehandlers
LANG=en_US.UTF-8
LIBEXEC_PATH=/home/tyson/.nix-profile/libexec:/nix/profile/libexec:/home/tyson/.local/state/nix/profile/libexec:/etc/profiles/per-user/tyson/libexec:/nix/var/nix/profiles/default/libexec:/run/current-system/sw/libexec
LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive
LOGNAME=tyson
NIX_PATH=nixpkgs=flake:nixpkgs:/nix/var/nix/profiles/per-user/root/channels
NO_AT_BRIDGE=1
PATH=/nix/store/h05qs7dk5i6490ji0f9fndia9q2wwjac-systemd-255.9/bin/
QML2_IMPORT_PATH=/home/tyson/.nix-profile/lib/qt-5.15.14/qml:/home/tyson/.nix-profile/lib/qt-6/qml:/nix/profile/lib/qt-5.15.14/qml:/nix/profile/lib/qt-6/qml:/home/tyson/.local/state/nix/profile/lib/qt-5.15.14/qml:/home/tyson/.local/state/nix/profile/lib/qt-6/qml:/etc/prof>
QTWEBKIT_PLUGIN_PATH=/home/tyson/.nix-profile/lib/mozilla/plugins/:/nix/profile/lib/mozilla/plugins/:/home/tyson/.local/state/nix/profile/lib/mozilla/plugins/:/etc/profiles/per-user/tyson/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current>
QT_PLUGIN_PATH=/home/tyson/.nix-profile/lib/qt-5.15.14/plugins:/home/tyson/.nix-profile/lib/qt-6/plugins:/nix/profile/lib/qt-5.15.14/plugins:/nix/profile/lib/qt-6/plugins:/home/tyson/.local/state/nix/profile/lib/qt-5.15.14/plugins:/home/tyson/.local/state/nix/profile/lib/>
SHELL=/run/current-system/sw/bin/fish
TERMINFO_DIRS=/home/tyson/.nix-profile/share/terminfo:/nix/profile/share/terminfo:/home/tyson/.local/state/nix/profile/share/terminfo:/etc/profiles/per-user/tyson/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo
TZDIR=/etc/zoneinfo
USER=tyson
XCURSOR_PATH=/home/tyson/.icons:/home/tyson/.local/share/icons:/home/tyson/.nix-profile/share/icons:/home/tyson/.nix-profile/share/pixmaps:/nix/profile/share/icons:/nix/profile/share/pixmaps:/home/tyson/.local/state/nix/profile/share/icons:/home/tyson/.local/state/nix/pro>
XDG_CONFIG_DIRS=/etc/xdg:/home/tyson/.nix-profile/etc/xdg:/nix/profile/etc/xdg:/home/tyson/.local/state/nix/profile/etc/xdg:/etc/profiles/per-user/tyson/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg
XDG_DATA_DIRS=/nix/store/w6f03ndcjaqirvzyh2bx2689bw7mbcyi-desktops/share:/home/tyson/.nix-profile/share:/nix/profile/share:/home/tyson/.local/state/nix/profile/share:/etc/profiles/per-user/tyson/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
XDG_RUNTIME_DIR=/run/user/1000
DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
DISPLAY=:1
SWAYSOCK=/run/user/1000/sway-ipc.1000.24227.sock
WAYLAND_DISPLAY=wayland-1
XDG_CURRENT_DESKTOP=sway
```

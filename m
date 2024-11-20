From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to export NIX_XDG_DESKTOP_PORTAL_DIR to user systemd environment under sway too
Date: Wed, 20 Nov 2024 14:33:49 +0000
Message-ID: <357464.c2488746643@nixpkgs.nixlore.dev>
In-Reply-To: <357464@nixpkgs.nixlore.dev>
References: <357464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357464#issuecomment-2488746643
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The key difference that you see when you set it to run `xdg-desktop-portal` with the `-v` option is that with out `NIX_XDG_PORTAL_DIR` set it says
```
XDP: load portals from /nix/store/yhf8h0pqdabwpl4gjg66bnj7j7bprylq-xdg-desktop-portal-1.18.4/share/xdg-desktop-portal/portals
```
vs with it set
```
XDP: load portals from /run/current-system/sw/share/xdg-desktop-portal/portals
```

Inspecting these two directories I see
```
$ ls -l /nix/store/yhf8h0pqdabwpl4gjg66bnj7j7bprylq-xdg-desktop-portal-1.18.4/share/xdg-desktop-portal/portals
ls: cannot access '/nix/store/yhf8h0pqdabwpl4gjg66bnj7j7bprylq-xdg-desktop-portal-1.18.4/share/xdg-desktop-portal/portals': No such file or directory
```
vs
```
$ ls -l /run/current-system/sw/share/xdg-desktop-portal/portals/
total 8
lrwxrwxrwx 2 root root 118 Dec 31  1969 kde.portal -> /nix/store/9bv8adrhk0qm55jrm2hh0qqd3xka6v2q-xdg-desktop-portal-kde-5.27.11/share/xdg-desktop-portal/portals/kde.portal
lrwxrwxrwx 2 root root 116 Dec 31  1969 wlr.portal -> /nix/store/5ylrgc8iy6lqn35nkglpnfl6pzxrdwir-xdg-desktop-portal-wlr-0.7.1/share/xdg-desktop-portal/portals/wlr.portal
```
```
$ cat /run/current-system/sw/share/xdg-desktop-portal/portals/wlr.portal
[portal]
DBusName=org.freedesktop.impl.portal.desktop.wlr
Interfaces=org.freedesktop.impl.portal.Screenshot;org.freedesktop.impl.portal.ScreenCast;
UseIn=wlroots;sway;Wayfire;river;phosh;Hyprland;
```

From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Tue, 25 Mar 2025 20:25:35 +0000
Message-ID: <359533.c2752433364@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2752433364
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, I've tried some of the workarounds without success. Anyone got it working on Hyprland?

Here's my extra NixOS config:
```nix
systemd.tmpfiles.rules = [
  "L+ /usr/share/xdg-desktop-portal/portals - - - - /run/current-system/sw/share/xdg-desktop-portal/portals "
  "L+ /usr/libexec/xdg-desktop-portal-gtk - - - - ${pkgs.xdg-desktop-portal-gtk}/libexec/xdg-desktop-portal-gtk "
  "L+ /usr/libexec/xdg-desktop-portal-hyprland - - - - ${pkgs.xdg-desktop-portal-hyprland}/libexec/xdg-desktop-portal-hyprland "
  "L+ /usr/libexec/xdg-desktop-portal - - - - ${pkgs.xdg-desktop-portal}/libexec/xdg-desktop-portal "
];
```
And here's the relevant line from the zoom logs (it shows when I try to share my screen):
```console
ListModel2<T, Key>::getItemIndex(): key not exists!ListModel2<T, Key>::getItemIndex(): key not exists!*** stack smashing detected ***: terminated
```
If I do it via Home Manager's [systemd.user.tmpfiles.rules](https://nix-community.github.io/home-manager/options.xhtml#opt-systemd.user.tmpfiles.rules) instead, I still get the same error.

Portals detected on zoom logs
```console
Linux Client Version is 6.3.11 (7212)
QSG_RENDER_LOOP is 
XDG_CURRENT_DESKTOP = Hyprland;  DESKTOP_SESSION = ; XDG_SESSION_TYPE = wayland
[xdg-desktop-portal info]:
   xdg-desktop-portal: xdg-desktop-portal 1.18.4
   can not find 'xdg-desktop-portal-gnome' command
   can not find 'xdg-desktop-portal-kde' command
   find 'xdg-desktop-portal-gtk'
   find 'xdg-desktop-portal-hyprland'
   can not find 'xdg-desktop-portal-lxqt' command
   can not find 'xdg-desktop-portal-wlr' command
   can not find 'xdg-desktop-portal-xapp' command
[portal info] :
   gnome-keyring.portal
   gtk.portal
   hyprland.portal
[pipewire info] :
   pipewire
   Compiled with libpipewire 1.2.7
   Linked with libpipewire 1.2.7
```

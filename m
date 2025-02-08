From: "body20002" <body20002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xdg-desktop-portal-termfilechooser: init at 0.4.0
Date: Sat, 08 Feb 2025 21:46:47 +0000
Message-ID: <372528.c2645955578@nixpkgs.nixlore.dev>
In-Reply-To: <372528@nixpkgs.nixlore.dev>
References: <372528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372528#issuecomment-2645955578
X-GitHub-Login: body20002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser has been deprecated a week ago, and they recommend to use another fork Out of the forks, there is https://github.com/hunkyburrito/xdg-desktop-portal-termfilechooser which is active

I will check them.

> Has anyone had success to run this with wayland and XDHP? I added it as follows but it just keeps calling the gtk file chooser:
>
> ```nix
> { pkgs, ... }:
> let
>   termfilechooser = (pkgs.callPackage ./pkgs/xdg-desktop-portal-termfilechooser.nix { });
> in
> {
>   xdg = {
>     portal = {
>       enable = true;
>       xdgOpenUsePortal = true;
>       config = {
>         common.default = [ "gtk" ];
>         hyprland.default = [ "gtk" "hyprland" ];
>         hyprland."org.freedesktop.impl.portal.FileChooser" = [ "xdg-desktop-portal-termfilechooser" ];
>       };
>       extraPortals = [
>         pkgs.xdg-desktop-portal-gtk
>         pkgs.xdg-desktop-portal-hyprland
>         termfilechooser
>       ];
>     };
>   };
> 
>   environment.systemPackages = [
>     termfilechooser
>   ];
> }
> ```
did you config termfilechooser too?
you need to do it in the $XDG_CONFIG_HOME/xdg-desktop-portal-termfilechooser/config
something like
```
[filechooser]
cmd=<PATH_TO_WRAPPER>
default_dir=$HOME
```

From: "RMTT" <RMTT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Wed, 24 Jul 2024 01:17:59 +0000
Message-ID: <322970.c2246673220@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2246673220
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Which xdk-desktop-portal backend you use?
> 
> As described in the comment, just the `xdg-desktop-portal` binary. I also tried to symlink it to `xdg-desktop-portal-hyprland`, but I got the pop-up message once again. I also tried adding both:
> 
> ```nix
> systemd.tmpfiles.rules = [
>   "L+ /usr/libexec/xdg-desktop-portal - - - - ${pkgs.xdg-desktop-portal}/libexec/xdg-desktop-portal"
>   "L+ /usr/libexec/xdg-desktop-portal-hyprland - - - - ${pkgs.xdg-desktop-portal-hyprland}/libexec/xdg-desktop-portal-hyprland"
> ];
> ```
> 
> Sill out of luck.

Linking `pkgs.xdg-desktop-portal-hyprland` is unnecessary, you can think of `pkgs.xdg-desktop-portal` is the frontend of `pkgs.xdg-desktop-portal-hyprland`, so just linking `pkgs.xdg-desktop-portal` is  enough.

> The web app is a no-op for me, I need to be able to look at the attendants while I present. Also, it doesn't work for me on Firefox (clicking on share screen results in nothing, but that's a problem for another day).

I also use firefox, but it works well in screensharing, i guess it's related to DE(cause xdg-desktop-portal implementation).

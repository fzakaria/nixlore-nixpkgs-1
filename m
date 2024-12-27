From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaylock, swaybg: apply wrapGAppsHook for gdk-pixbuf to work
Date: Fri, 27 Dec 2024 21:34:32 +0000
Message-ID: <355180.rc1898721252@nixpkgs.nixlore.dev>
In-Reply-To: <355180.rc1898634254@nixpkgs.nixlore.dev>
References: <355180@nixpkgs.nixlore.dev> <355180.rc1898634254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355180#discussion_r1898721252
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaybg/package.nix b/pkgs/by-name/sw/swaybg/package.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchFromGitHub
>  , meson, ninja, pkg-config, scdoc
>  , wayland, wayland-protocols, cairo, gdk-pixbuf
> -, wayland-scanner
> +, wayland-scanner, librsvg, gnome, wrapGAppsHook

The initial state worked for me too, but after switching to `wrapGAppsNoGuiHook` it requires `librsvg` for me.

Swaylock already worked with SVGs when started from my terminal but did not work when started from systemd (swayidle).
To test it, I stopped swayidle and used:
```bash
systemd-run --user --pty --property=Environment="WAYLAND_DISPLAY=wayland-1" swaylock --config none --image=/nix/store/vyay3ccbrjall7qv31r30h46d8wyjmky-gnome-backgrounds-47.0/share/backgrounds/gnome/blobs-d.svg
```

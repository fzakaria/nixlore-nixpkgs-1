From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaylock, swaybg: apply wrapGAppsHook for gdk-pixbuf to work
Date: Fri, 24 Jan 2025 21:57:06 +0000
Message-ID: <355180.rc1929278319@nixpkgs.nixlore.dev>
In-Reply-To: <355180.rc1898634254@nixpkgs.nixlore.dev>
References: <355180@nixpkgs.nixlore.dev> <355180.rc1898634254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355180#discussion_r1929278319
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

I have tested multiple cases by adding these overlays, stopping swayidle and running the `systemd-run` command.
1. Using the original `wrapGAppsHook` works for me.
```nix
prev.swaylock.overrideAttrs (old: {
      nativeBuildInputs = old.nativeBuildInputs ++ [final.wrapGAppsHook4];
    });
```
2. But just adding wrapGAppsNoGuiHook does not work for me.
```nix
prev.swaylock.overrideAttrs (old: {
      nativeBuildInputs = old.nativeBuildInputs ++ [final.wrapGAppsNoGuiHook];
    });
```
3. Additionally, adding librsvg to `nativeBuildInputs` does not work for me.
```nix
prev.swaylock.overrideAttrs (old: {
      nativeBuildInputs = old.nativeBuildInputs ++ [final.wrapGAppsNoGuiHook final.librsvg];
    });
```
4. Adding librsvg to `buildInputs` does not work for me either.
```nix
prev.swaylock.overrideAttrs (old: {
      nativeBuildInputs = old.nativeBuildInputs ++ [final.wrapGAppsNoGuiHook];
      buildInputs = old.buildInputs ++ [final.librsvg];
    });
```
5. Only adding librsvg to both `buildInputs` and `nativeBuildInputs` works for me when using `wrapGAppsNoGuiHook`.
```nix
prev.swaylock.overrideAttrs (old: {
      nativeBuildInputs = old.nativeBuildInputs ++ [final.wrapGAppsNoGuiHook final.librsvg];
      buildInputs = old.buildInputs ++ [final.librsvg];
    });
```

From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaylock, swaybg: apply wrapGAppsHook for gdk-pixbuf to work
Date: Sat, 25 Jan 2025 18:16:31 +0000
Message-ID: <355180.rc1929587551@nixpkgs.nixlore.dev>
In-Reply-To: <355180.rc1898634254@nixpkgs.nixlore.dev>
References: <355180@nixpkgs.nixlore.dev> <355180.rc1898634254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355180#discussion_r1929587551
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

Yes this works.
```nix
prev.swaylock.overrideAttrs (old: {
      nativeBuildInputs = old.nativeBuildInputs ++ [final.wrapGAppsNoGuiHook final.gdk-pixbuf];
      buildInputs = old.buildInputs ++ [final.librsvg];
    });
```

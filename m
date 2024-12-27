From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaylock, swaybg: apply wrapGAppsHook for gdk-pixbuf to work
Date: Fri, 27 Dec 2024 18:53:00 +0000
Message-ID: <355180.rc1898670311@nixpkgs.nixlore.dev>
In-Reply-To: <355180.rc1898634254@nixpkgs.nixlore.dev>
References: <355180@nixpkgs.nixlore.dev> <355180.rc1898634254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355180#discussion_r1898670311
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

```nix
prev.swaylock.overrideAttrs (old: {
      preFixup = ''
        gappsWrapperArgs+=(
          --set GDK_PIXBUF_MODULE_FILE ${final.librsvg}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache
        )
      '';
      nativeBuildInputs = old.nativeBuildInputs ++ [final.wrapGAppsNoGuiHook];
    });
```

This works for me. (Inspired by https://github.com/NixOS/nixpkgs/blob/5048836ab7a6de47e490a6e6259b15822d5f5753/pkgs/applications/audio/hushboard/default.nix)

**EDIT:**
I found a cleaner solution:
```nix
prev.swaylock.overrideAttrs (old: {
      preFixup = ''
        gappsWrapperArgs+=(
          --set GDK_PIXBUF_MODULE_FILE $GDK_PIXBUF_MODULE_FILE
        )
      '';
      nativeBuildInputs = old.nativeBuildInputs ++ [final.wrapGAppsNoGuiHook final.librsvg];
      buildInputs = old.buildInputs ++ [final.librsvg];
    });
```

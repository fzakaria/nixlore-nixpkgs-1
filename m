From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-hyprland: fix build
Date: Sun, 01 Sep 2024 18:08:17 +0000
Message-ID: <338836.rc1740171345@nixpkgs.nixlore.dev>
In-Reply-To: <338836.patch.1284004bf6c6@nixpkgs.nixlore.dev>
References: <338836@nixpkgs.nixlore.dev> <338836.patch.1284004bf6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338836#discussion_r1740171345
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
> @@ -36,6 +36,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  patches = [
> +    # removes wayland-scanner from deps, as it includes a pkg-config that
> +    # defines that it has a non-existent include directory which trips up CMake
> +    (fetchpatch {
> +      url = "https://github.com/hyprwm/xdg-desktop-portal-hyprland/commit/0dd9af698b9386bcf25d3ea9f5017eca721831c1.patch";
> +      hash = "sha256-Y6eWASHoMXVN2rYJ1rs0jy2qP81/qbHsZU+6b7XNBBg=";
> +    })

An additional patch is required for the next one to apply cleanly.
```suggestion
    (fetchpatch {
      url = "https://github.com/hyprwm/xdg-desktop-portal-hyprland/commit/5555f467f68ce7cdf1060991c24263073b95e9da.patch";
      hash = "sha256-yNkg7GCXDPJdsE7M6J98YylnRxQWpcM5N3olix7Oc1A=";
    })
    (fetchpatch {
      url = "https://github.com/hyprwm/xdg-desktop-portal-hyprland/commit/0dd9af698b9386bcf25d3ea9f5017eca721831c1.patch";
      hash = "sha256-Y6eWASHoMXVN2rYJ1rs0jy2qP81/qbHsZU+6b7XNBBg=";
    })
```

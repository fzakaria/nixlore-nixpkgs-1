From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer{,-bin}: 2024.1224.1 -> 2025.101.0
Date: Sun, 05 Jan 2025 22:43:49 +0000
Message-ID: <369925.c2571775604@nixpkgs.nixlore.dev>
In-Reply-To: <369925@nixpkgs.nixlore.dev>
References: <369925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369925#issuecomment-2571775604
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > working great. Not related to the update per-se but the game runs extremely poorly with `OSU_SDL3=1` and `SDL_VIDEO_DRIVER=wayland` set which makes the game run using SDL3 and through native wayland respectively. Some errors about `libEGL warning: egl: failed to create dri2 screen` show up with this combo, which works fine for me under Arch Linux.

This is partially why upstream does not enable Wayland support by default:

> Since upstream does not default to native Wayland support, end-users are supposed to opt into using `SDL_VIDEODRIVER=wayland`. [1]
>
> [1]: https://github.com/ppy/osu/discussions/22651
>
> -- https://github.com/NixOS/nixpkgs/pull/363908

> @trueNAHO is it working well on wayland for you?

Looks good for me on Hyprland 0.45.2:
```console
NIXPKGS_ALLOW_UNFREE=1 nix run \
  --expr '
    let
      pkgs = import <nixpkgs> {};
    in
      pkgs.osu-lazer.override { nativeWayland = true; }
  ' \
  --impure \
  -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/4d91cc9ed4ff5655aa71723b289b1ee4359e27ec.tar.gz \
  --verbose
```

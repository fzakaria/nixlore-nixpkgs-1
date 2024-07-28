From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steam: fix 32bit driver check, use 32bit compatible ldd, make pressure-vessel better
Date: Sun, 28 Jul 2024 18:12:10 +0000
Message-ID: <330468.rc1694294940@nixpkgs.nixlore.dev>
In-Reply-To: <330468.rc1694253736@nixpkgs.nixlore.dev>
References: <330468@nixpkgs.nixlore.dev> <330468.rc1694253736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330468#discussion_r1694294940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -23,9 +23,8 @@ let
>      # Errors in output without those
>      pciutils
>      # run.sh wants ldconfig
> -    glibc.bin
> +    glibc_multi.bin
>      # Games' dependencies
> -    xorg.xrandr

I checked it against the flatpak and the Debian package and they both don't require it. If a specific game requires it, we should work with overwrites instead.

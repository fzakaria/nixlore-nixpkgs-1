From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steam: fix 32bit driver check, use 32bit compatible ldd, make pressure-vessel better
Date: Sun, 28 Jul 2024 14:00:44 +0000
Message-ID: <330468.rc1694253736@nixpkgs.nixlore.dev>
In-Reply-To: <330468.patch.dc8cfc565e66@nixpkgs.nixlore.dev>
References: <330468@nixpkgs.nixlore.dev> <330468.patch.dc8cfc565e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330468#discussion_r1694253736
X-GitHub-Login: tejing1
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

What's the argument for xrandr no longer being necessary? How do we know some games don't still depend on it? Or is it included with steam's runtime as well?

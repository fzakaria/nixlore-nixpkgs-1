From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add meta.platforms, use finalAttrs pattern
Date: Thu, 25 Jan 2024 12:46:15 +0000
Message-ID: <283592.rc1466320407@nixpkgs.nixlore.dev>
In-Reply-To: <283592.patch.1a48d83d1d52@nixpkgs.nixlore.dev>
References: <283592@nixpkgs.nixlore.dev> <283592.patch.1a48d83d1d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283592#discussion_r1466320407
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
> @@ -1,8 +1,8 @@
>  { lib, stdenv, fetchFromGitHub, autoreconfHook, ncurses5
>  , enableSdl2 ? false, SDL2, SDL2_image, SDL2_sound, SDL2_mixer, SDL2_ttf
> +, darwin
>  }:
> -
> -stdenv.mkDerivation rec {
> +let
>    pname = "angband";

I would suggest continuing to put `pname`, `version`, `src` and `meta` in `stdenv.mkDerivation`, and follows the `finalAttrs` pattern ([see here](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#fixed-point-arguments-of-mkderivation-mkderivation-recursive-attributes)), so that the package is easily overridable.

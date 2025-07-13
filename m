From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] dwm{,-status}, dmenu{,-wayland}, st (+ forks): move to `by-name`, refactor
Date: Sun, 13 Jul 2025 06:04:45 +0000
Message-ID: <424634.rc2203170873@nixpkgs.nixlore.dev>
In-Reply-To: <424634.patch.6db88336326c@nixpkgs.nixlore.dev>
References: <424634@nixpkgs.nixlore.dev> <424634.patch.6db88336326c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424634#discussion_r2203170873
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
> @@ -50,25 +49,22 @@ stdenv.mkDerivation rec {
>      makeFlagsArray+=(
>        PREFIX="$out"
>        CC="$CC"
> -      # default config.mk hardcodes dependent libraries and include paths
> -      INCS="`$PKG_CONFIG --cflags fontconfig x11 xft xinerama`"
> -      LIBS="`$PKG_CONFIG --libs   fontconfig x11 xft xinerama`"

@trofi, you introduced these in #348884, but it already compiles successfully without them. do we still need those?

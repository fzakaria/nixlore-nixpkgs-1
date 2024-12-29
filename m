From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipit: fix build on gcc14
Date: Sun, 29 Dec 2024 11:12:07 +0000
Message-ID: <369068.rc1899110715@nixpkgs.nixlore.dev>
In-Reply-To: <369068.patch.297d9f1ccf87@nixpkgs.nixlore.dev>
References: <369068@nixpkgs.nixlore.dev> <369068.patch.297d9f1ccf87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369068#discussion_r1899110715
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipit/package.nix b/pkgs/by-name/cl/clipit/package.nix
> @@ -27,16 +27,21 @@ stdenv.mkDerivation rec {
>      intltoolize --copy --force --automake
>    '';
>  
> +  # Fix build on GCC 14
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=implicit-function-declaration -Wno-error=incompatible-pointer-types";

looks like Debian has patches to fix these:
https://salsa.debian.org/debian/clipit/-/tree/main/debian/patches?ref_type=heads

From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_gcc:_gcc=5F13_=E2=86=92_gcc=5F14?=
Date: Wed, 11 Sep 2024 16:11:13 +0000
Message-ID: <340612.rc1755105181@nixpkgs.nixlore.dev>
In-Reply-To: <340612.rc1754769029@nixpkgs.nixlore.dev>
References: <340612@nixpkgs.nixlore.dev> <340612.rc1754769029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340612#discussion_r1755105181
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mbedtls/generic.nix b/pkgs/development/libraries/mbedtls/generic.nix
> @@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
>      "-DGEN_FILES=off"
>    ];
>  
> +  env = lib.optionalAttrs stdenv.cc.isGNU {
> +    NIX_CFLAGS_COMPILE = "-Wno-error=calloc-transposed-args";

This is a warning turned into an error back to not being an error; it would have been as dire on gcc 13 as with gcc 14.

/cc mbedtls nixpkgs maintainers: @raphaelr

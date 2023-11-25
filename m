From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {mcrypt,libmcrypt}: fix build on darwin
Date: Sat, 25 Nov 2023 19:41:56 +0000
Message-ID: <269600.rc1405212306@nixpkgs.nixlore.dev>
In-Reply-To: <269600.rc1405203795@nixpkgs.nixlore.dev>
References: <269600@nixpkgs.nixlore.dev> <269600.rc1405203795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269600#discussion_r1405212306
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmcrypt/default.nix b/pkgs/development/libraries/libmcrypt/default.nix
> @@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
>        "ac_cv_func_realloc_0_nonnull=yes"
>      ];
>  
> +    env = lib.optionalAttrs stdenv.cc.isClang {
> +      NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";
> +    };

What's the advantage of doing it that way? With `optionalAttrs` you don't set `NIX_CFLAGS_COMPILE` to an empty string.

Though I just noticed there's an indentation error there so lemme fix that real quick.

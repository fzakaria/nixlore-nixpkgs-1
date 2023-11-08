From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 07:51:06 +0000
Message-ID: <265935.rc1386142580@nixpkgs.nixlore.dev>
In-Reply-To: <265935.rc1386007319@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev> <265935.rc1386007319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#discussion_r1386142580
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -408,14 +409,28 @@ lib.pipe ((callFile ./common/builder.nix {}) ({
>        maintainers
>      ;
>    } // lib.optionalAttrs (!atLeast11) {
> -    badPlatforms = if !is49 then [ "aarch64-darwin" ] else lib.platforms.darwin;
> +    badPlatforms = if !(is48 || is49) then [ "aarch64-darwin" ] else lib.platforms.darwin;
>    };
> -} // optionalAttrs is7 {
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.cc.isClang && langFortran) "-Wno-unused-command-line-argument";

Yeah; unfortunately `drv.NIX_CFLAGS_COMPILE=""` and `!(drv?NIX_CFLAGS_COMPILE)` hash differently.

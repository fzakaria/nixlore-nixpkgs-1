From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apbs: fix compiler flag passing
Date: Thu, 16 Jan 2025 09:37:09 +0000
Message-ID: <374252.rc1918129222@nixpkgs.nixlore.dev>
In-Reply-To: <374252.patch.15ef93d934c2@nixpkgs.nixlore.dev>
References: <374252@nixpkgs.nixlore.dev> <374252.patch.15ef93d934c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374252#discussion_r1918129222
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apbs/package.nix b/pkgs/by-name/ap/apbs/package.nix
> @@ -95,12 +92,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      "-DENABLE_TESTS=1"
> +    "-DCMAKE_C_FLAGS=-Wno-error=incompatible-pointer-types"
>    ];
>  
> -  env = lib.optionalAttrs stdenv.cc.isClang {
> -    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-function-pointer-types";
> -  };
> -

Note that these are not the same compiler flags. `incompatible-function-pointer-types` does not work with gcc. Does `incompatible-pointer-types` do the same with Clang?

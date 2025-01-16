From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apbs: fix compiler flag passing
Date: Thu, 16 Jan 2025 10:55:31 +0000
Message-ID: <374252.rc1918247660@nixpkgs.nixlore.dev>
In-Reply-To: <374252.rc1918129222@nixpkgs.nixlore.dev>
References: <374252@nixpkgs.nixlore.dev> <374252.rc1918129222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374252#discussion_r1918247660
X-GitHub-Login: sheepforce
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

The current version also works perfectly fine with `llvmPackages.stdenv` :sheep: :tada:

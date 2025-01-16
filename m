From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apbs: fix compiler flag passing
Date: Thu, 16 Jan 2025 09:40:52 +0000
Message-ID: <374252.rc1918135217@nixpkgs.nixlore.dev>
In-Reply-To: <374252.rc1918129222@nixpkgs.nixlore.dev>
References: <374252@nixpkgs.nixlore.dev> <374252.rc1918129222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374252#discussion_r1918135217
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

I have no idea honestly what Clang does. GCC throws this error and does not accept the "fuction-" version. I will try to make a test with clang and check.

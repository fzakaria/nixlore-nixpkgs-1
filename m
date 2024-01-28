From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftwQuad: Mark unsupported on aarch64
Date: Sun, 28 Jan 2024 19:23:59 +0000
Message-ID: <283554.rc1468923428@nixpkgs.nixlore.dev>
In-Reply-To: <283554.rc1468919596@nixpkgs.nixlore.dev>
References: <283554@nixpkgs.nixlore.dev> <283554.rc1468919596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283554#discussion_r1468923428
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
> @@ -85,5 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
>        }.${precision}
>      ];
>      platforms = platforms.unix;
> +    # quad-precision requires libquadmath from gfortran, but libquadmath is not supported on aarch64
> +    badPlatforms = if (precision == "quad-precision") then platforms.aarch64 else [];

This suggestion caused the package to try and build on aarch64. Fixed by using `lib.optionals` instead, since `platforms.aarch64` is already a list. 

Looks like an instance of this: https://discourse.nixos.org/t/lib-optional-considered-harmful/7081

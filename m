From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftwQuad: Mark unsupported on aarch64
Date: Sun, 28 Jan 2024 18:55:40 +0000
Message-ID: <283554.rc1468919596@nixpkgs.nixlore.dev>
In-Reply-To: <283554.patch.94847c9734c6@nixpkgs.nixlore.dev>
References: <283554@nixpkgs.nixlore.dev> <283554.patch.94847c9734c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283554#discussion_r1468919596
X-GitHub-Login: SuperSandro2000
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

```suggestion
    badPlatforms = lib.optional (precision == "quad-precision") platforms.aarch64;
```

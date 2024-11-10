From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctest_2_3: disable warn as error
Date: Sun, 10 Nov 2024 20:36:32 +0000
Message-ID: <355039.rc1835777095@nixpkgs.nixlore.dev>
In-Reply-To: <355039.rc1835770394@nixpkgs.nixlore.dev>
References: <355039@nixpkgs.nixlore.dev> <355039.rc1835770394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355039#discussion_r1835777095
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catch2/3.nix b/pkgs/development/libraries/catch2/3.nix
> @@ -31,13 +33,13 @@ stdenv.mkDerivation rec {
> [...]
> -    NIX_CFLAGS_COMPILE = "-msse2 -mfpmath=sse";
> -  } // lib.optionalAttrs (stdenv.hostPlatform.isRiscV || stdenv.hostPlatform.isAarch32) {
> +    ++ lib.optional stdenv.hostPlatform.isx86_32 "-msse2 -mfpmath=sse"
>      # Build failure caused by -Werror: https://github.com/catchorg/Catch2/issues/2808
> -    NIX_CFLAGS_COMPILE = "-Wno-error=cast-align";
> -  };
> +    ++ lib.optional (stdenv.hostPlatform.isRiscV || stdenv.hostPlatform.isAarch32) "-Wno-error=cast-align"
> +    ++ lib.optional stdenv.cc.isClang "-Wno-error=c++20-extensions"

and the base code builds fine without it its just that we compile with `CATCH_DEVELOPMENT_BUILD=ON` for some reason which adds the code that triggers the error, IIRC, so disabling the warning seemed minimally invasive.

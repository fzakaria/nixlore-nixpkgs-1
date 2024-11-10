From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctest_2_3: disable warn as error
Date: Sun, 10 Nov 2024 21:04:54 +0000
Message-ID: <355039.rc1835782225@nixpkgs.nixlore.dev>
In-Reply-To: <355039.rc1835770394@nixpkgs.nixlore.dev>
References: <355039@nixpkgs.nixlore.dev> <355039.rc1835770394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355039#discussion_r1835782225
X-GitHub-Login: emilazy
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

They support C++20, e.g.

* https://github.com/catchorg/Catch2/blob/7bbd4b90750ea20a08377c600da924d5d6d7f8ef/docs/release-notes.md?plain=1#L326-L328
* https://github.com/catchorg/Catch2/blob/7bbd4b90750ea20a08377c600da924d5d6d7f8ef/src/catch2/internal/catch_meta.hpp#L31-L33
* https://github.com/catchorg/Catch2/blob/7bbd4b90750ea20a08377c600da924d5d6d7f8ef/tests/SelfTest/UsageTests/Message.tests.cpp#L244-L245

But I guess we turn on the development build because [it enables tests](https://github.com/catchorg/Catch2/blob/7bbd4b90750ea20a08377c600da924d5d6d7f8ef/docs/cmake-integration.md). We should just toggle `CATCH_ENABLE_WERROR` back off, since that’s the default behaviour otherwise and it’s harmful rather than useful for us.

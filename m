From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Fri, 22 Nov 2024 14:46:17 +0000
Message-ID: <357744.rc1854025772@nixpkgs.nixlore.dev>
In-Reply-To: <357744.rc1851227205@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev> <357744.rc1851227205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744#discussion_r1854025772
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -208,6 +217,10 @@
>             then ./Cabal-at-least-3.6-paths-fix-cycle-aarch64-darwin.patch
>             else ./Cabal-3.12-paths-fix-cycle-aarch64-darwin.patch)
>          ]
> +        ++ lib.optionals stdenv.targetPlatform.isWindows [
> +          # https://gitlab.haskell.org/ghc/ghc/-/issues/23688
> +          ./win32-no-hsc2hs.patch

Well, yes, and the error message in the issue isn't what I had either. I simply got the usual "missing dependency" regarding hsc2hs while building Win32.

Maybe I should instead link directly to the comment in that issue?

> The problem seems to be that Hadrian doesn't take into account the build-tool-depends stanza of Win32's cabal file.

I guess one alternative would be opening a separate issue and/or PR

From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Thu, 21 Nov 2024 02:24:22 +0000
Message-ID: <357744.rc1851227205@nixpkgs.nixlore.dev>
In-Reply-To: <357744.patch.13bffd835b74@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev> <357744.patch.13bffd835b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744#discussion_r1851227205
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

I'm not sure whether this is really the way to go about it, but it does make Win32 build

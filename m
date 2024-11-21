From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Thu, 21 Nov 2024 11:26:15 +0000
Message-ID: <357744.rc1851877587@nixpkgs.nixlore.dev>
In-Reply-To: <357744.rc1851227205@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev> <357744.rc1851227205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744#discussion_r1851877587
X-GitHub-Login: maralorn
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

Did you forget to check-in this file?

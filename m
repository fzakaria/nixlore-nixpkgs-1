From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Fri, 22 Nov 2024 09:46:39 +0000
Message-ID: <357744.rc1853639245@nixpkgs.nixlore.dev>
In-Reply-To: <357744.rc1851227205@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev> <357744.rc1851227205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744#discussion_r1853639245
X-GitHub-Login: sternenseemann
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

The linked issue only mentions tests as a problem, we don't build nor run the GHC tests…

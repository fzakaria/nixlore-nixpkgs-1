From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.doctest: fix build and tests on ghc 9.12
Date: Thu, 30 Jan 2025 07:46:59 +0000
Message-ID: <377911.rc1935149821@nixpkgs.nixlore.dev>
In-Reply-To: <377911.patch.7425afaef040@nixpkgs.nixlore.dev>
References: <377911@nixpkgs.nixlore.dev> <377911.patch.7425afaef040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377911#discussion_r1935149821
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
> @@ -57,6 +57,25 @@ self: super: {
> [...]
> +        rev = "77373c5d84cd5e59ea86ec30b9ada874f50fad9e";
> +        hash = "sha256-nPfVDnHlKL2DYo9+IDKxA2AvRnjLQ8kr8YGHHD9APvM=";
> +      };
> +    })
> +    (overrideCabal (drv: {
> +      testFlags = drv.testFlags or [] ++ [
> +        # These tests require cabal-install
> +        "--skip=/Cabal.ReplOptions"

These tests were added to a newer version than LTS so I defaulted to a 9.12 only override, but doctest seemed to build even on 9.8 if I instead added  the `skip` to https://github.com/NixOS/nixpkgs/blob/43c0e522351535cefbc02636c1e17dd9f752681c/pkgs/development/haskell-modules/configuration-nix.nix#L1497-L1504
Maybe we should add it there for simplicity given this would eventually propagate anyway in 2 major LTS releases ? It causes ghc 9.12 itself to be rebuilt, seemingly due to 
`shake -> extra -> quickcheck-instances -> vector -> doctest`

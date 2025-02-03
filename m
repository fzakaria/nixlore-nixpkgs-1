From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.reflex(-dom): override or jailbreak deps on GHC 9.12
Date: Mon, 03 Feb 2025 17:59:01 +0000
Message-ID: <377954.rc1939806348@nixpkgs.nixlore.dev>
In-Reply-To: <377954@nixpkgs.nixlore.dev>
References: <377954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377954#discussion_r1939806348
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
> @@ -195,10 +195,18 @@ in
> [...]
> +      };
> +    in
> +  mapTestOnCross systems.examples.ghcjs {
>      haskell.packages.ghcjs.hello = nativePlatforms;
> -    haskell.packages.native-bignum.ghcHEAD.hello = nativePlatforms;
> -    haskellPackages.hello = nativePlatforms;
> +    haskell.packages.native-bignum.ghcHEAD = testPkgs;
> +    haskellPackages = testPkgs;

Made this purely additive as a first pass. Some thoughts:
1. Old ghcjs is probably safe to remove at this point
2. Why was `ghcHEAD` used for `native-bignum` ?
3. IIRC 9.8 isn't production ready for JS backend, and neither is 9.10  depending on whether one considers the codesize regressions a blocker. However, it feels weird to cache these packages for `pkgsCross.ghcjs.haskell.packages.ghc912` if we're not doing it for `haskell.packages.ghc912`

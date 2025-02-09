From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.reflex(-dom): override or jailbreak deps on GHC 9.12
Date: Sun, 09 Feb 2025 20:09:49 +0000
Message-ID: <377954.rc1948229541@nixpkgs.nixlore.dev>
In-Reply-To: <377954.rc1939806348@nixpkgs.nixlore.dev>
References: <377954@nixpkgs.nixlore.dev> <377954.rc1939806348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377954#discussion_r1948229541
X-GitHub-Login: sternenseemann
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

> Old ghcjs is probably safe to remove at this point

Agreed, it can't be built on Hydra due to out path limitations anyways. (Something to check for new ghcjs actually, no outpath may be (much) over 3GB.)

> Why was `ghcHEAD` used for `native-bignum` ?

Initially, only ghcHEAD worked, see <https://github.com/nixOS/nixpkgs/commit/b612597c3d549>. Should be changed now probably, though `ghcHEAD` is convenient because it's a fresh version and no one has to manually update the attribute name…

> IIRC 9.8 isn't production ready for JS backend, and neither is 9.10 depending on whether one considers the codesize regressions a blocker. However, it feels weird to cache these packages for `pkgsCross.ghcjs.haskell.packages.ghc912` if we're not doing it for `haskell.packages.ghc912`

We could bump up the default `haskellPackages` to `ghc912` in `all-packages.nix` in theory. I think it's fine to prefer specific versions for these weird platforms, just like we do for e.g. LLVM.

From: "moonshxne" <moonshxne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Changes to build GHC 9.8 (and HLS) on `aarch64-darwin`
Date: Tue, 12 Dec 2023 04:56:52 +0000
Message-ID: <273710.rc1423403079@nixpkgs.nixlore.dev>
In-Reply-To: <273710.patch.c238ff1fff06@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev> <273710.patch.c238ff1fff06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710#discussion_r1423403079
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
> @@ -48,27 +49,119 @@ self: super: {
> [...]
> +  ChasingBottoms = dontCheck (doJailbreak super.ChasingBottoms); # base >=4.2 && <4.19
> +
> +  # https://github.com/obsidiansystems/commutative-semigroups/issues/13
> +  commutative-semigroups = doJailbreak super.commutative-semigroups; # base >=4.6 && <4.19
> +
> +  dates = doJailbreak super.dates; # base >=4.9 && <4.16
> +
> +  double-conversion = overrideCabal (drv: {

This [commit to `double-conversion`](https://github.com/haskell/double-conversion/commit/d480fb057c5387251b8cfdeb3666b24087811219) configures Cabal to use `cxx-sources` instead of `c-sources`. Without this change, this derivation wouldn't build because no `cbits/hs-double-conversion-embed.o` would be produced from `cbits/hs-double-conversion-embed.cc` (because of `aarch64-darwin` weirdness? not sure).

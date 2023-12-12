From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Changes to build GHC 9.8 (and HLS) on `aarch64-darwin`
Date: Tue, 12 Dec 2023 12:11:42 +0000
Message-ID: <273710.rc1423904116@nixpkgs.nixlore.dev>
In-Reply-To: <273710.rc1423403079@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev> <273710.rc1423403079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710#discussion_r1423904116
X-GitHub-Login: sternenseemann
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

Have you tried applying this change as a patch instead of bumping the source to an unstable version? That'd be preferrable.

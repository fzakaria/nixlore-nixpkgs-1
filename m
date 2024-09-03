From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {ghc,haskellPackages}: first pass at working on FreeBSD
Date: Tue, 03 Sep 2024 14:58:43 +0000
Message-ID: <328785.rc1742225170@nixpkgs.nixlore.dev>
In-Reply-To: <328785.patch.ae4d6326b052@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev> <328785.patch.ae4d6326b052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785#discussion_r1742225170
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1147,6 +1147,14 @@ self: super: {
>    digestive-functors-blaze = doJailbreak super.digestive-functors-blaze;
>    digestive-functors = doJailbreak super.digestive-functors;
>  
> +  # https://github.com/TeofilC/digest/pull/13
> +  # this patch is nixpkgs specific, since we have no "base system"
> +  digest = super.digest.overrideAttrs {

- Please fetch and apply pathces over ad hoc changing files since it's more maintainable.
- All overrides on Haskell derivations need to use the `overrideCabal` function or further override revert any changes.

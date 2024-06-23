From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-updates fixes: hevm
Date: Sun, 23 Jun 2024 17:11:13 +0000
Message-ID: <303658.rc1650132634@nixpkgs.nixlore.dev>
In-Reply-To: <303658.patch.cccf2b33fe3b@nixpkgs.nixlore.dev>
References: <303658@nixpkgs.nixlore.dev> <303658.patch.cccf2b33fe3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303658#discussion_r1650132634
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2840,6 +2840,21 @@ self: super: {
> [...]
> +  # 2024-06-22: hevm ghc96 fixes
> +  hevm = lib.pipe super.hevm [
> +    (appendPatch (fetchpatch {
> +      url = "https://github.com/ethereum/hevm/compare/02c072f...hellwolf:hevm:c29d3a7.patch";
> +      hash = "sha256-cL26HD77vXsiKqo5G6PXgK0q19MUGMwaNium5x93CBI=";
> +    }))
> +    (overrideCabal (old: {
> +      postPatch = old.pstPatch or "" + ''

```suggestion
      postPatch = old.postPatch or "" + ''
```

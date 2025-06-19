From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 19 Jun 2025 20:10:08 +0000
Message-ID: <391544.rc2157609886@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.bb0bd3d41349@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.bb0bd3d41349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2157609886
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1143,6 +1151,32 @@ let
>          throw
>            "The option `${showOption loc}' was accessed but has no value defined. Try setting the option.";
>  
> +    checkedAndMerged =
> +      (
> +        # This immediately invoked inline function is used to ensure that the merged value
> +        # has the required attributes as defined:
> +        # For future performance optimizations this function adds a cost of: nr.thunks (+5399, +0.08%) on a plain NixOS evaluation

```suggestion
        # This function (which is immediately applied) checks that type.merge
        # returns the proper attrset.
        # Once use of the merge.v2 feature has propagated, consider removing this
        # for an estimated one thousandth performance improvement (NixOS by nr.thunks).
```

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 07 Jun 2025 12:02:20 +0000
Message-ID: <391544.rc2133784395@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2133088588@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2133088588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2133784395
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -801,42 +818,43 @@ let
> [...]
> +                value = mapAttrs (
> +                  n: v:
> +                  if lazy then
> +                    v.optionalValue.value or elemType.emptyValue.value or v.mergedValue
> +                  else
> +                    v.optionalValue.value
> +                ) evals;
> +                valueMeta.attrs = mapAttrs (n: v: v.checkedAndMerged.valueMeta) evals;

That's the idea.

> *anything*

Within reason, yes. I don't think we have reserved names in it. (And some ideas can be bad ideas but I assume you mean the reasonable kind of *anything*)

It does remind me that we want these attributes to be widely usable, so they should be included in the types' documentation.

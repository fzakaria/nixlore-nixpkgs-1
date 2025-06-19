From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 19 Jun 2025 20:28:46 +0000
Message-ID: <391544.rc2157624641@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2133792163@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2133792163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2157624641
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1143,6 +1151,32 @@ let
> [...]
> +              defs = defsFinal;
> +            }
> +          else
> +            {
> +              headError = null;
> +              value = mergedValue;
> +              valueMeta = { };
> +            }

It was supposed to make recursion into the combined type + meta structure easier, and it claims the name `type`, so that it isn't used inconsistently. For instance, if `attrsOf` were to add a `type` to its `valueMeta`, it has a choice whether to put `attrsOf t` (itself) or just `t` (its element type)
By forcing it to be `attrsOf t`, we ensure that this attribute is consistent regardless of what the type does.
In fact, `attrsOf t // { description = "ha"; }` can't even put its type anywhere, because its functions are unaware of the `//`.
The `type` may become particularly relevant if we implement `attrsWith { type = name: ...; }`, in which case the type may be name-dependent. My suggestion adds `valueMeta.attrs.<name>.type` (among other `.type`s), so that users who read `valueMeta` don't have to reconstruct each item's type again.
It's not the only solution to that problem, as `valueMeta.attrTypes` could be added, but then users need to traverse both attrsets simultaneously, and make the assumption that the attribute name sets are equal.
So in conclusion I believe that by deciding this attribute here, we make `valueMeta` more consistent and easier to use.

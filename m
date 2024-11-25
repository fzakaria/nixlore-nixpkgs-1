From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: init {types.attrsWith}
Date: Mon, 25 Nov 2024 23:55:48 +0000
Message-ID: <354738.rc1857486555@nixpkgs.nixlore.dev>
In-Reply-To: <354738.patch.399e582e18d5@nixpkgs.nixlore.dev>
References: <354738@nixpkgs.nixlore.dev> <354738.patch.399e582e18d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354738#discussion_r1857486555
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -582,48 +583,79 @@ rec {
> [...]
> -      name = "lazyAttrsOf";
> -      description = "lazy attribute set of ${optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType}";
> +    lazyAttrsOf = elemType: attrsWith { inherit elemType; lazy = true; };
> +
> +    # base type for lazyAttrsOf and attrsOf
> +    attrsWith =
> +      let
> +        warnWrapped = loc: lib.warn "Using wrapped, use nestedTypes.elemType instead ${showOption loc}";

Quick thought: No reason to put this in the early `let in` anymore, because the warning is nested in a function now (and changes depending on `loc`), so it will always trigger anyways (necessarily).

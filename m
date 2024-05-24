From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: add mkForAllItems
Date: Fri, 24 May 2024 11:13:56 +0000
Message-ID: <314058.rc1613306719@nixpkgs.nixlore.dev>
In-Reply-To: <314058.rc1612212562@nixpkgs.nixlore.dev>
References: <314058@nixpkgs.nixlore.dev> <314058.rc1612212562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314058#discussion_r1613306719
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1036,6 +1036,17 @@ let
> [...]
>  
> +  /*
> +    For use with options of type `attrsOf *`, `lazyAttrsOf *`, or `listOf *`.
> +    Accepts a value that is merged with every element defined elsewhere. May
> +    also accept a function that takes the attribute name or index (1-based),
> +    the result of which is used as above.
> +  */
> +  mkForAllValues = content:

`Items` might be better. Everything except an attribute is already value in the expression language.

`types.nix` currently has `elemType` in `nestedTypes`, which I think was a mistake because `item` is a word and `elem` is not. (Also `elem` is a _function_ in Haskell, fwiw)

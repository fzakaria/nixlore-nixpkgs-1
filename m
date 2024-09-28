From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Sat, 28 Sep 2024 08:36:18 +0000
Message-ID: <344216.rc1779444798@nixpkgs.nixlore.dev>
In-Reply-To: <344216.patch.d504a1e68085@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev> <344216.patch.d504a1e68085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#discussion_r1779444798
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -568,48 +568,52 @@ rec {
> [...]
> +    attrsWith = {
> +      elemType,
> +      name ? "name",
> +      lazy ? false,
> +    }:
> +    let
> +      typeName = "attrsOf";
> +      lazyMergeFn = loc: defs:

Inlining single-use bindings and constants saves a small amount of evaluator memory every time this type is instantiated.

Not refactoring these two merge functions into a single one is good, removing a conditional from the hot path.
So I think the most efficient way to do this is to inline `mergeFn` and `lazyMergeFn`, but then leave their implementations exactly as they are.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: add mkForAllItems
Date: Tue, 28 May 2024 17:28:21 +0000
Message-ID: <314058.rc1617665518@nixpkgs.nixlore.dev>
In-Reply-To: <314058.patch.d376fb3c70f4@nixpkgs.nixlore.dev>
References: <314058@nixpkgs.nixlore.dev> <314058.patch.d376fb3c70f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314058#discussion_r1617665518
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -548,17 +549,23 @@ rec {
> [...]
>        descriptionClass = "composite";
> -      check = isList;
> +      check = x: isList x || x._type or "" == "forAllValues";
>        merge = loc: defs:
> +        let
> +          partitionedDefs = partition (d: d.value._type or "" == "forAllValues") defs;
> +          forAllValueses = partitionedDefs.right;
> +          defs' = partitionedDefs.wrong;

By inlining single-use bindings like these, we could get rid of a few `Env` entries.

To avoid losing the documentation-like role of the names, those could be documented in a comment on `partitionedDefs` instead.

```suggestion
          # partitionedDefs.right: all forAllValues definitions
          # partitionedDefs.wrong: all regular definitions
          partitionedDefs = partition (d: d.value._type or "" == "forAllValues") defs;
```

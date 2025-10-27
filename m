From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 27 Oct 2025 10:54:40 +0000
Message-ID: <422272.rc2465224691@nixpkgs.nixlore.dev>
In-Reply-To: <422272.rc2461112406@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev> <422272.rc2461112406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#discussion_r2465224691
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1407,6 +1410,32 @@ let
> [...]
> +          # We have to be really careful of recursively-defined types here. either is the type used
> +          # to allow finitely-sized values for recursively-defined types, so we have to put limits
> +          # on how we recurse when looking for submodules. To that end, we'll look for submodule
> +          # children, and only recurse into either itself. This means `either str submodule` will
> +          # work, and `either str (attrsOf submodule)` won't, but that's better than nothing.
> +          getSubOptions =
> +            prefix:
> +            lib.recursiveUpdateUntil

The point I'm trying to make is that the option's `loc` is the canonical place where the option's attrpath is defined, not the "actual" attrnames returned by `getSubOptions`. Therefore it is often better to choose arbitrary attrnames that avoid potential name conflicts, rather than attempting to match the attrnames with the option `loc`s.

The `loc` is what is used by `showOption` and/or when you stringify an option with `"${opt}"` string interpolation. It's also what gets used by the docs in `lib.options.optionAttrSetToDocList`. In all these cases, the "actual" attrnames are discarded, and are only really useful when inspecting via the repl.

---

For example, with the freeformType sub-options above, the loc will be something like `foo.<name>.bar` while the attrpath will be something like `_freeformOptions.bar`.

Even if we look at a simpler example, like `attrsOf (submodule { options.bar = ... })`, we'll see a similar inconsistency: loc `<name>.bar` vs simply `bar` (without its `<name>` prefix). Or if we have nested `attrsOf`, like `attrsOf (attrsOf (submodule { options.bar = ... }))` then the loc would be `<name>.<name>.bar`.

One scenario where this may be relevant for an `either` type, is `either (listOf module) (attrsOf module)`, which will produce both `foo.<name>.bar` and `foo.*.bar`; it is important that both show up in the docs. In more complex examples the attrsOf and listOf modules may be different but with some overlap.

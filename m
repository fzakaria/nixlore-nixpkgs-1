From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Fri, 24 Oct 2025 15:55:41 +0000
Message-ID: <422272.rc2461112406@nixpkgs.nixlore.dev>
In-Reply-To: <422272.patch.8895863b02ad@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev> <422272.patch.8895863b02ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#discussion_r2461112406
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

`getSubOptions` shouldn't need to do a recursive update.

The returned subopts attrset doesn't have to match the "real" attrnames, because attrnames are discarded when collecting options for docs.

Elsewhere, we avoid name conflicts and the need to do updates by doing things like:

```nix
getSubOptions = loc: {
  left = t1.getSubOptions loc;
  right = t2.getSubOptions loc;
}
```

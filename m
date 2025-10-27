From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 27 Oct 2025 02:50:29 +0000
Message-ID: <422272.rc2464305011@nixpkgs.nixlore.dev>
In-Reply-To: <422272.rc2461112406@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev> <422272.rc2461112406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#discussion_r2464305011
X-GitHub-Login: lilyball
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

That code isn't what you described before. What you described before was a type that inserted keys for its nested types. We can't do that because it breaks `nixos-option`'s ability to recurse into options, since it promotes types into path elements. What you quoted about freeformType, the `_freeformOptions` is just effectively an option name. And I'd expect that for `nixos-option` that just makes it appear as yet another sub-option.

From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Sun, 26 Oct 2025 09:33:55 +0000
Message-ID: <422272.rc2463515165@nixpkgs.nixlore.dev>
In-Reply-To: <422272.rc2461112406@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev> <422272.rc2461112406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#discussion_r2463515165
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

E.g. for freeformType's sub-options, we nest them in `_freeformOptions`:
https://github.com/NixOS/nixpkgs/blob/35e52de8975d18876c332e6b5923065a005fa31f/lib/types.nix#L1276-L1282

The relevant docs code in `lib.options.optionAttrSetToDocList` uses `lib.collect lib.isOption` to collect all options, then it does this recursively on all options' `type.getSubOptions` unless the option is marked `visible = false` or `visible = "shallow"`.

https://github.com/NixOS/nixpkgs/blob/a033f62db92b52df2f6b88e8a21083df612bc94b/lib/options.nix#L607

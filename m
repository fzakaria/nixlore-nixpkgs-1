From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 27 Oct 2025 12:51:41 +0000
Message-ID: <422272.rc2465550290@nixpkgs.nixlore.dev>
In-Reply-To: <422272.rc2461139142@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev> <422272.rc2461139142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#discussion_r2465550290
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1407,6 +1410,32 @@ let
>                t2
>              ];
>            };
> +          # We have to be really careful of recursively-defined types here. either is the type used
> +          # to allow finitely-sized values for recursively-defined types, so we have to put limits
> +          # on how we recurse when looking for submodules. To that end, we'll look for submodule
> +          # children, and only recurse into either itself. This means `either str submodule` will
> +          # work, and `either str (attrsOf submodule)` won't, but that's better than nothing.

As i have written down in my [other comment](https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3450558514)

A possible solution: deprecate/change `getSubOptions` or maybe introduce a more powerful alternative to it and build that with recursive types and extensibility in mind.

Giving types more control over docs generation is probably generally a good idea. And can be done in a non-breaking way.

For example we could introduce a new `getDocOptions` that takes more arguments than `getSubOptions` given it exists it is called for docs generation instead.

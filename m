From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 27 Oct 2025 02:56:55 +0000
Message-ID: <422272.rc2464310904@nixpkgs.nixlore.dev>
In-Reply-To: <422272.rc2461139142@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev> <422272.rc2461139142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#discussion_r2464310904
X-GitHub-Login: lilyball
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

How do you propose to count recursion depth, without completely replacing `getSubOptions` with something that externally walks the type tree? As for checking for repeated/duplicate nodes, how are you doing that? And how are you going to defend against an infinite type that calls a function at each level of recursion in order to generate a new instance of the type?

I do agree that having restrictions on what types we support isn't great. But it's not arbitrary, it's better than what we have today, and I don't actually see any practical alternative right now.

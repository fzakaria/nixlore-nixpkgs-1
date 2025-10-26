From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Sun, 26 Oct 2025 10:01:58 +0000
Message-ID: <422272.rc2463618201@nixpkgs.nixlore.dev>
In-Reply-To: <422272.rc2461139142@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev> <422272.rc2461139142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#discussion_r2463618201
X-GitHub-Login: MattSturgeon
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

I think the logical difference I was missing between current recursive structures and a recursive `either` structure, is that there's often an option boundary where we can check `(isBool opt.visible && opt.visible) || opt.visible != "shallow"` before recursing into its sub-options. Whereas with plain types, that usually isn't possible.

However I _still_ feel like having arbitrary restrictions on which types we support recursing into is a flawed approach. I much prefer @hsjobeki and @infinisil 's suggestions of counting the recursion depth and/or checking for repeated/duplicate nodes, as that feels like a more general solution. Or perhaps there's another approach?

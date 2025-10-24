From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Fri, 24 Oct 2025 16:02:37 +0000
Message-ID: <422272.rc2461139142@nixpkgs.nixlore.dev>
In-Reply-To: <422272.patch.8895863b02ad@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev> <422272.patch.8895863b02ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#discussion_r2461139142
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

Personally I disagree with this comment.

I _do_ think `either` should try to detect new cases of unhandled recursion, so that it can warn/throw a helpful error message.

But I _don't_ think there should be fundamental limits put in place for which sub types should be recursed into. And I _don't_ think `either` should be considered special when it comes to recursion.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Sun, 22 Sep 2024 20:49:08 +0000
Message-ID: <342372.rc1770633150@nixpkgs.nixlore.dev>
In-Reply-To: <342372.patch.2f1bfe7b6e9e@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev> <342372.patch.2f1bfe7b6e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#discussion_r1770633150
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
> @@ -1,34 +1,155 @@
> [...]
> +        };
>  
> -    assertions = mkOption {
> -      type = types.listOf types.unspecified;
> +        # This might be replaced when tagged submodules or similar are available,
> +        # see https://github.com/NixOS/nixpkgs/pull/254790
> +        checkedAssertionItemType = let
> +          check = x: x ? assertion && x ? message;

Maybe removing `check` is sufficient to make it lazy again?

The unfortunate thing about strictness is that it is not lazy, unless you're checking something that was going to be evaluated anyway, such as most check that are done in the merge function (though for lists or attrsets, `merge` can still evaluate too much if not careful).

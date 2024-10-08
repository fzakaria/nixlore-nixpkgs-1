From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Tue, 08 Oct 2024 10:51:49 +0000
Message-ID: <342372.rc1791651100@nixpkgs.nixlore.dev>
In-Reply-To: <342372.rc1761694796@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev> <342372.rc1761694796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#discussion_r1791651100
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
> @@ -1,34 +1,155 @@
> [...]
>  
> -    assertions = mkOption {
> -      type = types.listOf types.unspecified;
> +        # This might be replaced when tagged submodules or similar are available,
> +        # see https://github.com/NixOS/nixpkgs/pull/254790
> +        checkedAssertionItemType = let
> +          check = x: x ? assertion && x ? message;
> +        in lib.types.addCheck assertionItemType check;

I'm currently using both `config` and `options` for the lazyness toggle in a submodule fixpoint though. I'll have a look at it, but I'm not sure how well it would work with the current solution.

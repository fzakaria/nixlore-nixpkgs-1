From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Mon, 07 Apr 2025 17:54:49 +0000
Message-ID: <396595.rc2031728824@nixpkgs.nixlore.dev>
In-Reply-To: <396595.rc2030206227@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev> <396595.rc2030206227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#discussion_r2031728824
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -417,6 +434,11 @@ in
>            '';
>          }
>        ];
> +
> +    nixpkgs.config.allowUnfreePredicate = lib.mkIf (
> +      builtins.length config.nixpkgs.allowUnfreePackages > 0
> +    ) (pkg: builtins.elem (lib.getName pkg) config.nixpkgs.allowUnfreePackages);

Is there a way to get a feel for the performance tradeoffs of these kind of changes? In procedural languages, it is quite often faster to use lists for these kind of tests - for small lists of around 8 or less items, than produce a hash and add everything to it.

This of course hinges on the assumption that this is only called for the actual unfree packages that are in my closure, which should be usually be exactly as many as are in this list.

From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Mon, 07 Apr 2025 17:50:56 +0000
Message-ID: <396595.rc2031723464@nixpkgs.nixlore.dev>
In-Reply-To: <396595.rc2030205904@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev> <396595.rc2030205904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#discussion_r2031723464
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

@roberth could you point me to some documentation on how to add types to functions? My investigation where allowUnfreePredicate is defined has stopped at [its type definition](https://github.com/NixOS/nixpkgs/blob/33873b2392e066bea63a2fcf0c882fc487553868/nixos/modules/misc/nixpkgs.nix#L35) and [the definition of `nixpkgs.config`](https://github.com/NixOS/nixpkgs/blob/33873b2392e066bea63a2fcf0c882fc487553868/nixos/modules/misc/nixpkgs.nix#L160) where it is defined as just an attribute set.

How would it have to look to replace this attribute set safely by a module with types without breaking existing configs?

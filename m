From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Aria2 module settings
Date: Fri, 12 Apr 2024 13:18:35 +0000
Message-ID: <303429.rc1562541066@nixpkgs.nixlore.dev>
In-Reply-To: <303429.patch.31c9eec06175@nixpkgs.nixlore.dev>
References: <303429@nixpkgs.nixlore.dev> <303429.patch.31c9eec06175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303429#discussion_r1562541066
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -11,86 +9,122 @@ let
> [...]
> +
> +          [0]: https://aria2.github.io/manual/en/html/aria2c.html#synopsis
>          '';
> +        default = { };
> +        type = lib.types.submodule {
> +          freeformType = with lib.types; attrsOf (oneOf [ singleLineStr int float bool ]);
> +        };
>        };

I take it `settings` is supposed to replace `extraArguments`.

If so, please add a `mkRemoveOptionModule` to inform users of the migration step.

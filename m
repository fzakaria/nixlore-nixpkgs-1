From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] nixos/snapper: Add peristentTimer option to config
Date: Tue, 21 May 2024 11:44:43 +0000
Message-ID: <312549.rc1608179235@nixpkgs.nixlore.dev>
In-Reply-To: <312549.patch.81985918248d@nixpkgs.nixlore.dev>
References: <312549@nixpkgs.nixlore.dev> <312549.patch.81985918248d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312549#discussion_r1608179235
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -103,6 +103,18 @@ in
> [...]
>      };
>  
> +    persistentTimer = mkOption {
> +      default = false;
> +      type = types.bool;
> +      example = true;
> +      description = ''
> +        Set the `persistentTimer` option for the

nit: Should it be `Persistent`?  If so, this (and the one in the [borgbackup module](https://github.com/NixOS/nixpkgs/blob/00c95af548cbee2ec12a515ae409a65d651273f2/nixos/modules/services/backup/borgbackup.nix#L364)) can be fixed in a future PR.

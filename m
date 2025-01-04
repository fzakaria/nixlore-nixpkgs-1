From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restic: add unitConfig option
Date: Sat, 04 Jan 2025 23:34:40 +0000
Message-ID: <368234.rc1903168303@nixpkgs.nixlore.dev>
In-Reply-To: <368234.patch.21fb5a168039@nixpkgs.nixlore.dev>
References: <368234@nixpkgs.nixlore.dev> <368234.patch.21fb5a168039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368234#discussion_r1903168303
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -402,6 +413,7 @@ in
>                EnvironmentFile = backup.environmentFile;
>              };
>          }
> +        // lib.optionalAttrs (backup.unitConfig != null) backup.unitConfig

This shouldn't be a `//` update. The issue here is that it doesn't actually merge the values given above with the ones specified in `unitConfig`. For example, if I give `unitConfig.serviceConfig = {};`, it removes all the config given in this module.

I know you can use `updateRecursive` or `mkMerge` here but I'm never sure when you can use one or the other.

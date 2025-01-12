From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restic: add unitConfig option
Date: Sun, 12 Jan 2025 15:32:50 +0000
Message-ID: <368234.rc1912477194@nixpkgs.nixlore.dev>
In-Reply-To: <368234.rc1903168303@nixpkgs.nixlore.dev>
References: <368234@nixpkgs.nixlore.dev> <368234.rc1903168303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368234#discussion_r1912477194
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -402,6 +413,7 @@ in
>                EnvironmentFile = backup.environmentFile;
>              };
>          }
> +        // lib.optionalAttrs (backup.unitConfig != null) backup.unitConfig

`mkMerge` did the trick -- thanks!

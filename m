From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Wed, 30 Oct 2024 21:55:56 +0000
Message-ID: <278704.rc1823456599@nixpkgs.nixlore.dev>
In-Reply-To: <278704.r2406365186@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev> <278704.r2406365186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1823456599
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup.nix b/nixos/modules/services/web-apps/nextcloud-backup.nix
> @@ -0,0 +1,196 @@
> [...]
> +        exit 1
> +      fi
> +    done
> +  '';
> +  backupScript = pkgs.writeShellScriptBin "nextcloud-backup" ''
> +    set -Eeuo pipefail
> +    if [ "$#" != "1" ] || [ "$1" = "-h" ] || [ "$1" = "--help" ] ;then
> +      echo "Usage: nextcloud-backup TARGET_DIR"

It feels like this script is somewhere between a service and a package. It exists as a service, but then some options, like the `TARGET_DIR` aren't settable using nixos but need to be given on the command line. I think you should embrace the service part more, make all inputs configurable as nixos options, and maybe allow overrides on the command line. This would make it easier to use the script inside other modules, and might allow us for example to add our own timed service for backups at a later point.

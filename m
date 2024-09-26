From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Thu, 26 Sep 2024 21:34:22 +0000
Message-ID: <278704.rc1777756958@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1777756958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup.nix b/nixos/modules/services/web-apps/nextcloud-backup.nix
> @@ -0,0 +1,199 @@
> [...]
> +    NEXTCLOUD_DB_TYPE=$(grep "^Database Type:" "$1/nextcloud-backup/metadata.txt" | sed -r "s/Database Type: //")
> +    BACKUP_FORMAT_VERSION=$(grep "^Backup Format Version:" "$1/nextcloud-backup/metadata.txt" | sed -r "s/Backup Format Version: //")
> +    # A few sanity checks to make sure that it's possible to restore the backup.
> +    if [ ! "$BACKUP_FORMAT_VERSION" = "1" ] ;then
> +      # In case there are backwards-incompatible changes to this script in the future
> +      echo "Unknown backup format version $BACKUP_FORMAT_VERSION, aborting."
> +      exit 1
> +    fi

I think this might be a bit over engineered for this backup script

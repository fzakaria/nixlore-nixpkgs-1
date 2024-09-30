From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Mon, 30 Sep 2024 16:21:02 +0000
Message-ID: <278704.rc1781423467@nixpkgs.nixlore.dev>
In-Reply-To: <278704.r2338041959@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev> <278704.r2338041959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1781423467
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup.nix b/nixos/modules/services/web-apps/nextcloud-backup.nix
> @@ -0,0 +1,199 @@
> [...]
> +      exit 1
> +    fi
> +    if [ "$(id -u)" != "0" ] ;then
> +      echo "This script has to be run as root, aborting."
> +      exit 1
> +    fi
> +    # Read backup metadata
> +    NEXTCLOUD_MAJOR_VERSION=$(grep "^Nextcloud Version:" "$1/nextcloud-backup/metadata.txt" | sed -r "s/Nextcloud Version: ([0-9]+)\..*/\1/")

Wouldn't it make sense to use some kind of structured data here? Grepping for texts seems a little brittle IMHO.

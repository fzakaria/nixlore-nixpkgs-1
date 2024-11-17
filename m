From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Sun, 17 Nov 2024 14:03:22 +0000
Message-ID: <278704.rc1845472150@nixpkgs.nixlore.dev>
In-Reply-To: <278704.patch.b698aa94a3bd@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev> <278704.patch.b698aa94a3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1845472150
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup/backup.sh b/nixos/modules/services/web-apps/nextcloud-backup/backup.sh
> @@ -0,0 +1,72 @@
> +# Nextcloud backup script, based on https://docs.nextcloud.com/server/latest/admin_manual/maintenance/backup.html.
> +set -Eeuo pipefail

`writeShellApplication` sets `-e` `-u` and `pipefail`.
You can set `-E` by adding `errtrace` to the `bashOptions` for `writeShellApplication`

From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Fri, 03 Jan 2025 19:54:24 +0000
Message-ID: <370450.rc1902116427@nixpkgs.nixlore.dev>
In-Reply-To: <370450@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1902116427
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/update.sh b/pkgs/by-name/ma/mattermost/update.sh
> @@ -0,0 +1,22 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts prefetch-npm-deps
> +set -euo pipefail
> +
> +version_regex='^v9\.11\.[0-9]+$'
> +
> +# Get latest ESR version (9.11.x series)

Possibly move this comment before the version regex. I think in the future we may use two version regexes (ESR and latest).

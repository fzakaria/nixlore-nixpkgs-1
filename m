From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 0.8.7-beta; nixos/ersatztv init module
Date: Sun, 28 Jul 2024 23:09:11 +0000
Message-ID: <330706.rc1694355158@nixpkgs.nixlore.dev>
In-Reply-To: <330706.patch.cad57c2f18f1@nixpkgs.nixlore.dev>
References: <330706@nixpkgs.nixlore.dev> <330706.patch.cad57c2f18f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330706#discussion_r1694355158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ersatztv/update.sh b/pkgs/by-name/er/ersatztv/update.sh
> @@ -0,0 +1,16 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts gnused nix coreutils
> +
> +set -euo pipefail
> +
> +latestVersion="$(curl -s "https://api.github.com/repos/ersatztv/ersatztv/releases?per_page=1" | jq -r ".[0].tag_name" | sed 's/^v//')"

```suggestion
latestVersion="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/ersatztv/ersatztv/releases?per_page=1" | jq -r ".[0].tag_name" | sed 's/^v//')"
```

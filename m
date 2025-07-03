From: "thrix" <thrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toolhive: init at 0.0.47
Date: Thu, 03 Jul 2025 02:02:55 +0000
Message-ID: <420384.rc2181386211@nixpkgs.nixlore.dev>
In-Reply-To: <420384.rc2170768977@nixpkgs.nixlore.dev>
References: <420384@nixpkgs.nixlore.dev> <420384.rc2170768977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420384#discussion_r2181386211
X-GitHub-Login: thrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toolhive/update.sh b/pkgs/by-name/to/toolhive/update.sh
> @@ -0,0 +1,17 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gnused jq nix-update
> +
> +set -euo pipefail
> +
> +ROOT="$(dirname "$(readlink -f "$0")")"
> +
> +latestVersion=$(curl -sL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/stacklok/toolhive/releases/latest | jq -r .tag_name | sed 's/^v//')

@acid-bong thanks, yes it works, removed and using the `nix-update-script` now

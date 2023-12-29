From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Fri, 29 Dec 2023 05:01:50 +0000
Message-ID: <272895.rc1437988285@nixpkgs.nixlore.dev>
In-Reply-To: <272895@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1437988285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-access-server/update.sh b/pkgs/by-name/wg/wg-access-server/update.sh
> @@ -0,0 +1,24 @@
> [...]
> +#! nix-shell -i bash -p gnugrep gnused coreutils curl wget jq nix-update prefetch-npm-deps nodejs
> +
> +# shellcheck shell=bash
> +
> +set -euo pipefail
> +pushd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +version=$(curl -s "https://api.github.com/repos/freifunkMUC/wg-access-server/tags" | jq -r .[0].name | grep -oP "^v\K.*")

This should optionally take a GITHUB_TOKEN. To not run into rate limits

From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Fri, 03 Jan 2025 02:49:51 +0000
Message-ID: <370450.rc1901431303@nixpkgs.nixlore.dev>
In-Reply-To: <370450@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1901431303
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/update.sh b/pkgs/by-name/ma/mattermost/update.sh
> @@ -0,0 +1,20 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts prefetch-npm-deps
> +set -euo pipefail
> +
> +# Get latest ESR version (9.11.x series)
> +version=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s https://api.github.com/repos/mattermost/mattermost/releases | \
> +    jq -r '[.[] | select(.tag_name | test("^v9\\.11\\.[0-9]+$"))] | .[0].tag_name | sub("^v"; "")')

Probably makes sense to have this test argument (the version regex) in a bash variable toward the top and pass it into jq with --arg. No double escaping necessary.

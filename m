From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamrs-pro: 2.33.0 -> 2.37.1
Date: Sun, 11 May 2025 04:42:24 +0000
Message-ID: <402860.rc2083394599@nixpkgs.nixlore.dev>
In-Reply-To: <402860.rc2067035611@nixpkgs.nixlore.dev>
References: <402860@nixpkgs.nixlore.dev> <402860.rc2067035611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402860#discussion_r2083394599
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamrs-pro/update.sh b/pkgs/by-name/ha/hamrs-pro/update.sh
> @@ -0,0 +1,23 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash nix-update common-updater-scripts nix
> +
> +set -euo pipefail
> +
> +currentVersion=$(nix-instantiate --eval -E "with import ./. {}; hamrs-pro.version or (lib.getVersion hamrs-pro)" | tr -d '"')
> +latestVersion=$(curl -sL https://hamrs.app | grep -E 'Download v[0-9]+\.[0-9]+\.[0-9]+' | grep -o -E '[0-9]+\.[0-9]+\.[0-9]+')

Suggestion: grep on `https://hamrs-dist.s3.amazonaws.com/hamrs-pro-([0-9.]+)` and extract the version number in parentheses. That's a bit safer than expecting "download v xx.xx.x` text on the page.

@jhollowe is this an acceptable compromise?

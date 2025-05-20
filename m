From: "jhollowe" <jhollowe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamrs-pro: 2.33.0 -> 2.37.1
Date: Tue, 20 May 2025 01:17:49 +0000
Message-ID: <402860.rc2096679939@nixpkgs.nixlore.dev>
In-Reply-To: <402860.patch.220f9d8f2857@nixpkgs.nixlore.dev>
References: <402860@nixpkgs.nixlore.dev> <402860.patch.220f9d8f2857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402860#discussion_r2096679939
X-GitHub-Login: jhollowe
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
> +latestVersion=$(curl -sL https://hamrs.app | grep -Po '(?<=hamrs-pro-)[0-9]+\.[0-9]+\.[0-9]+(?=-linux-x86_64\.AppImage)')

add a comment that we are extracting the version from what should be a download link

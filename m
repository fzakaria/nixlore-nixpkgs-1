From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: 1.15.2-2 -> 1.16.1-1
Date: Mon, 23 Dec 2024 02:41:36 +0000
Message-ID: <367029.rc1895176908@nixpkgs.nixlore.dev>
In-Reply-To: <367029.patch.0d0f0be9478a@nixpkgs.nixlore.dev>
References: <367029@nixpkgs.nixlore.dev> <367029.patch.0d0f0be9478a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367029#discussion_r1895176908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/update.sh b/pkgs/by-name/bi/bilibili/update.sh
> @@ -0,0 +1,27 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash --pure --keep GITHUB_TOKEN -p nix git curl cacert nix-prefetch-git jq
> +
> +set -euo pipefail
> +
> +cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))
> +
> +payload=$(curl https://api.github.com/repos/msojocs/bilibili-linux/releases/latest)

This should optionally take a GITHUB_TOKEN

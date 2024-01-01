From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: 5.4 -> 5.5
Date: Mon, 01 Jan 2024 09:19:24 +0000
Message-ID: <275378.rc1438991049@nixpkgs.nixlore.dev>
In-Reply-To: <275378.rc1438530446@nixpkgs.nixlore.dev>
References: <275378@nixpkgs.nixlore.dev> <275378.rc1438530446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275378#discussion_r1438991049
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/update.sh b/pkgs/applications/office/gnucash/update.sh
> @@ -0,0 +1,24 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p curl jq nix-prefetch-github
> +
> +set -euo pipefail
> +
> +latest_version=$(curl -s https://api.github.com/repos/Gnucash/gnucash/releases/latest | jq -r '.tag_name')

Fair point, but for now, since we're fetching the release tarball from GitHub, I feel like it makes sense to check the GitHub releases for updates. If we (or upstream) ever switch to another hosting service, we can update things then.

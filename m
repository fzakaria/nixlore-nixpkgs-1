From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Tue, 07 Oct 2025 00:38:21 +0000
Message-ID: <266880.rc2409036667@nixpkgs.nixlore.dev>
In-Reply-To: <266880.patch.c70a1e268dc2@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.patch.c70a1e268dc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r2409036667
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docuseal/update.sh b/pkgs/by-name/do/docuseal/update.sh
> @@ -0,0 +1,46 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl bundix git ruby_3_3 prefetch-yarn-deps pkg-config xmlstarlet nix-update nixfmt-rfc-style
> +
> +set -eu -o pipefail
> +dir="$(dirname "$(readlink -f "$0")")"
> +
> +latest=$(curl https://github.com/docusealco/docuseal/tags.atom | xmlstarlet sel -N atom="http://www.w3.org/2005/Atom" -t -m /atom:feed/atom:entry -v atom:title -n | head -n1)

Will require GITHUB_TOKEN support to avoid ratelimits.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruijn: init at 0-unstable-2025-06-23
Date: Sun, 22 Jun 2025 10:44:26 +0000
Message-ID: <418817.rc2160296313@nixpkgs.nixlore.dev>
In-Reply-To: <418817.patch.248f4b8deb76@nixpkgs.nixlore.dev>
References: <418817@nixpkgs.nixlore.dev> <418817.patch.248f4b8deb76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418817#discussion_r2160296313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruijn/update.sh b/pkgs/by-name/br/bruijn/update.sh
> @@ -0,0 +1,16 @@
> [...]
> +#!nix-shell -i bash -p coreutils cabal2nix curl jq nixfmt-rfc-style
> +
> +set -euo pipefail
> +
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +{ read -r rev; read -r committer_date; } \
> +  < <(curl https://api.github.com/repos/marvinborner/bruijn/branches/main \

That needs to optionally take a GITHUB_TOKEN because the API is easily rate limitted.

From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: added passthru.updateScript
Date: Thu, 01 Aug 2024 05:10:20 +0000
Message-ID: <325352.rc1699430207@nixpkgs.nixlore.dev>
In-Reply-To: <325352.rc1689983892@nixpkgs.nixlore.dev>
References: <325352@nixpkgs.nixlore.dev> <325352.rc1689983892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325352#discussion_r1699430207
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miru/update.sh b/pkgs/by-name/mi/miru/update.sh
> @@ -0,0 +1,52 @@
> [...]
> +
> +set -euo pipefail
> +
> +ROOT="$(dirname "$(readlink -f "$0")")"
> +if [[ ! "$(basename $ROOT)" == "miru" || ! -f "$ROOT/package.nix" ]]; then
> +    echo "error: Not in the miru folder" >&2
> +    exit 1
> +fi

@pbsds left another comment in #329752 - r-ryantm stopped calling the update script for some reason after that change?

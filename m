From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: added passthru.updateScript
Date: Wed, 24 Jul 2024 15:03:38 +0000
Message-ID: <325352.rc1689983892@nixpkgs.nixlore.dev>
In-Reply-To: <325352.patch.bea3a3f50c29@nixpkgs.nixlore.dev>
References: <325352@nixpkgs.nixlore.dev> <325352.patch.bea3a3f50c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325352#discussion_r1689983892
X-GitHub-Login: pbsds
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

nixpkgs-update and r-ryantm will usually call the update script from nixpkgs root folder. You can test this easily with `nix-update -u miru`

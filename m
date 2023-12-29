From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Fri, 29 Dec 2023 05:01:29 +0000
Message-ID: <272895.rc1437987729@nixpkgs.nixlore.dev>
In-Reply-To: <272895@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1437987729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-access-server/update.sh b/pkgs/by-name/wg/wg-access-server/update.sh
> @@ -0,0 +1,24 @@
> [...]
> +url="https://raw.githubusercontent.com/freifunkMUC/wg-access-server/v$version/"
> +
> +if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then
> +    echo "Already up to date!"
> +    exit 0
> +fi
> +
> +rm -f package-lock.json

This should be in trap to always be cleaned up. The. We don't need to clean it before running the script

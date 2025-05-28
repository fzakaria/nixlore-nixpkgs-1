From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/check-cherry-picks: fix silent failure
Date: Wed, 28 May 2025 11:08:33 +0000
Message-ID: <411476.rc2111579805@nixpkgs.nixlore.dev>
In-Reply-To: <411476.rc2109838714@nixpkgs.nixlore.dev>
References: <411476@nixpkgs.nixlore.dev> <411476.rc2109838714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411476#discussion_r2111579805
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/check-cherry-picks.sh b/maintainers/scripts/check-cherry-picks.sh
> @@ -1,16 +1,23 @@
> [...]
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
>  PICKABLE_BRANCHES=${PICKABLE_BRANCHES:-master staging release-??.?? staging-??.??}
>  problem=0
>  
> +commits="$(git rev-list \
> +  -E -i --grep="cherry.*[0-9a-f]{40}" --reverse \
> +  "$1..$2")"

Agreed. Improved the formatting in #411709.

From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Sun, 17 Aug 2025 14:41:44 +0000
Message-ID: <425219.rc2280906993@nixpkgs.nixlore.dev>
In-Reply-To: <425219.rc2280350265@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev> <425219.rc2280350265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#discussion_r2280906993
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/update.sh b/pkgs/games/anki/update.sh
> @@ -0,0 +1,80 @@
> [...]
> +scriptDir="$(cd "${BASH_SOURCE[0]%/*}" && pwd)"
> +cd "$scriptDir"
> +
> +if [[ "$#" > 2 ]]; then
> +  tag="$2"
> +else
> +  tag="$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s 'https://api.github.com/repos/ankitects/anki/releases' | jq -r  'map(select(.prerelease == false)) | .[0].tag_name')"
> +fi

Oops, updated `$ver` to `$tag` in various places, this should work correctly now for exiting out when an update isn't needed.

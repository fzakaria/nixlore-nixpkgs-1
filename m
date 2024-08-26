From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.2.13 -> 4.3.0
Date: Mon, 26 Aug 2024 20:45:37 +0000
Message-ID: <337545.rc1731805853@nixpkgs.nixlore.dev>
In-Reply-To: <337545.patch.36a83a3bf1d5@nixpkgs.nixlore.dev>
References: <337545@nixpkgs.nixlore.dev> <337545.patch.36a83a3bf1d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337545#discussion_r1731805853
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
> @@ -52,7 +52,7 @@ if [[ -n "$POSITIONAL" ]]; then
>  fi
>  
>  if [[ -z "$REVISION" ]]; then
> -    REVISION="$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s "https://api.github.com/repos/$OWNER/$REPO/releases" | jq -r  'map(select(.prerelease == false)) | .[0].tag_name')"
> +    REVISION="$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s "https://api.github.com/repos/$OWNER/$REPO/releases" | jq -r  'map(select(.prerelease == true)) | .[0].tag_name')"

Todo so we don't forget it later: This shouldn't be merged.

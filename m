From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Sun, 05 Apr 2026 16:49:35 +0000
Message-ID: <404187.rc3037086097@nixpkgs.nixlore.dev>
In-Reply-To: <404187.patch.594027099fa3@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.patch.594027099fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r3037086097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-webui/update-rev.sh b/pkgs/by-name/su/suwayomi-webui/update-rev.sh
> @@ -0,0 +1,15 @@
> [...]
> +
> +COMMIT_SHA="$(curl -s "$API_BASE/git/$REV" | jq -r .object.sha)"
> +REVISION="$(
> +  curl -I -s "$API_BASE"'/commits?per_page=1&sha='"$COMMIT_SHA" \
> +    | sed -n 's/.*"next".*page=\([0-9]*\).*"last".*/\1/p'
> +)"
> +
> +sed -i 's/revision = "[0-9]\+"/revision = "'"$REVISION"'"/' "$(dirname "$(readlink -f "$0")")/package.nix"

```suggestion
COMMIT_SHA="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/Suwayomi/Suwayomi-WebUI/git/$1" | jq -r .object.sha)"
REVISION="$(
  curl -I -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} 'https://api.github.com/repos/Suwayomi/Suwayomi-WebUI/commits?per_page=1&sha='"$COMMIT_SHA" \
    | sed -n 's/.*"next".*page=\([0-9]*\).*"last".*/\1/p'
)"

sed -i 's/revision = "[0-9]\+"/revision = "'"$REVISION"'"/' "$(dirname "$(readlink -f "$0")")/package.nix"
```

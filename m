From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbooks: init at 4.5.0
Date: Sun, 08 Jun 2025 23:13:21 +0000
Message-ID: <403408.rc2134851849@nixpkgs.nixlore.dev>
In-Reply-To: <403408.patch.5b1167fd1450@nixpkgs.nixlore.dev>
References: <403408@nixpkgs.nixlore.dev> <403408.patch.5b1167fd1450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403408#discussion_r2134851849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbooks/update.sh b/pkgs/by-name/op/openbooks/update.sh
> @@ -0,0 +1,46 @@
> [...]
> +rev="v$version"
> +
> +set -euo pipefail
> +
> +NIXPKGS_ROOT="$(git rev-parse --show-toplevel)"
> +
> +if [ -z "$version" ]; then
> +    rev="$(wget -O- "${TOKEN_ARGS[@]}" "https://api.github.com/repos/evan-buss/openbooks/releases?per_page=1" | jq -r '.[0].tag_name')"

```suggestion
    rev="$(wget -q -O- "${TOKEN_ARGS[@]}" "https://api.github.com/repos/evan-buss/openbooks/releases?per_page=1" | jq -r '.[0].tag_name')"
```

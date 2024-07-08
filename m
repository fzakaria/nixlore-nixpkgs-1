From: "d4ilyrun" <d4ilyrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: added passthru.updateScript
Date: Mon, 08 Jul 2024 21:40:36 +0000
Message-ID: <325352.rc1669364874@nixpkgs.nixlore.dev>
In-Reply-To: <325352.patch.bea3a3f50c29@nixpkgs.nixlore.dev>
References: <325352@nixpkgs.nixlore.dev> <325352.patch.bea3a3f50c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325352#discussion_r1669364874
X-GitHub-Login: d4ilyrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miru/update.sh b/pkgs/by-name/mi/miru/update.sh
> @@ -0,0 +1,52 @@
> [...]
> +LINUX_NIX="$ROOT/linux.nix"
> +DARWIN_NIX="$ROOT/darwin.nix"
> +
> +MIRU_LATEST_VER="$(curl -s "https://api.github.com/repos/ThaUnknown/miru/releases/latest" | jq -r .tag_name | sed 's/^v//')"
> +MIRU_CURRENT_VER="$(grep -oP 'version = "\K[^"]+' "$PACKAGE_NIX")"
> +
> +if [[ "$MIRU_LATEST_VER" == "null" ]]; then
> +    echo "error: could not fetch miru latest version from GitHub API"

The `update.py` script only displays the content of stderr when an error occurs.

```suggestion
    echo "error: could not fetch miru latest version from GitHub API" >&2
```

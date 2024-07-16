From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: added passthru.updateScript
Date: Tue, 16 Jul 2024 09:06:27 +0000
Message-ID: <325352.rc1679033450@nixpkgs.nixlore.dev>
In-Reply-To: <325352.patch.bea3a3f50c29@nixpkgs.nixlore.dev>
References: <325352@nixpkgs.nixlore.dev> <325352.patch.bea3a3f50c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325352#discussion_r1679033450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miru/update.sh b/pkgs/by-name/mi/miru/update.sh
> @@ -0,0 +1,52 @@
> [...]
> +MIRU_CURRENT_VER="$(grep -oP 'version = "\K[^"]+' "$PACKAGE_NIX")"
> +
> +if [[ "$MIRU_LATEST_VER" == "null" ]]; then
> +    echo "error: could not fetch miru latest version from GitHub API" >&2
> +    exit 1
> +fi
> +
> +if [ "$MIRU_LATEST_VER" = "$MIRU_CURRENT_VER" ]; then

```suggestion
if [[ "$MIRU_LATEST_VER" == "$MIRU_CURRENT_VER" ]]; then
```
please use new test consistently

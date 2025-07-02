From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-06-24 -> 0-unstable-2025-07-10, fix update script
Date: Wed, 02 Jul 2025 10:59:15 +0000
Message-ID: <421460.rc2179760522@nixpkgs.nixlore.dev>
In-Reply-To: <421460.patch.f5f310b31ae7@nixpkgs.nixlore.dev>
References: <421460@nixpkgs.nixlore.dev> <421460.patch.f5f310b31ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421460#discussion_r2179760522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/update.sh b/pkgs/by-name/we/wezterm/update.sh
> @@ -0,0 +1,45 @@
> [...]
> +echo "Prefetching source for rev $LATEST_REV..."
> +FETCH_JSON=$(nix-prefetch-git --url "https://github.com/$OWNER/$REPO" --rev "$LATEST_REV" --fetch-submodules)
> +FETCH_HASH=$(echo "$FETCH_JSON" | jq --raw-output .hash)
> +
> +echo "Updating $PACKAGE_NIX_ATTR_PATH in Nixpkgs..."
> +(cd "$NIXPKGS_ROOT" && update-source-version "$PACKAGE_NIX_ATTR_PATH" "$NEW_VERSION" "$FETCH_HASH" --rev="$LATEST_REV")
> +
> +echo "Updating src hash for $PACKAGE_NIX_ATTR_PATH..."

```suggestion
echo "Replacing src hash for $PACKAGE_NIX_ATTR_PATH..."
```

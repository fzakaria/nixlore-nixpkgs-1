From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-06-24 -> 0-unstable-2025-07-10, fix update script
Date: Wed, 02 Jul 2025 10:59:05 +0000
Message-ID: <421460.rc2179760205@nixpkgs.nixlore.dev>
In-Reply-To: <421460.patch.f5f310b31ae7@nixpkgs.nixlore.dev>
References: <421460@nixpkgs.nixlore.dev> <421460.patch.f5f310b31ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421460#discussion_r2179760205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/update.sh b/pkgs/by-name/we/wezterm/update.sh
> @@ -0,0 +1,45 @@
> [...]
> +FETCH_PATH=$(echo "$FETCH_JSON" | jq --raw-output .path)
> +CARGO_LOCK_PATH="$FETCH_PATH/Cargo.lock"
> +
> +echo "Computing hash of Cargo.lock at $CARGO_LOCK_PATH"
> +CARGO_HASH_RAW=$(nix-hash --type sha256 --base32 "$CARGO_LOCK_PATH")
> +CARGO_HASH=$(nix-hash --to-sri --type sha256 "$CARGO_HASH_RAW")
> +
> +echo "Updating cargoHash for $PACKAGE_NIX_ATTR_PATH..."

```suggestion
echo "Replacing cargoHash for $PACKAGE_NIX_ATTR_PATH..."
```

I would also be fine with removing that very detailed logging

From: "MXfive" <MXfive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-06-24 -> 0-unstable-2025-07-10, fix update script
Date: Thu, 03 Jul 2025 01:26:30 +0000
Message-ID: <421460.rc2181308112@nixpkgs.nixlore.dev>
In-Reply-To: <421460.rc2179756918@nixpkgs.nixlore.dev>
References: <421460@nixpkgs.nixlore.dev> <421460.rc2179756918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421460#discussion_r2181308112
X-GitHub-Login: MXfive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/update.sh b/pkgs/by-name/we/wezterm/update.sh
> @@ -0,0 +1,45 @@
> [...]
> +echo "Computing hash of Cargo.lock at $CARGO_LOCK_PATH"
> +CARGO_HASH_RAW=$(nix-hash --type sha256 --base32 "$CARGO_LOCK_PATH")
> +CARGO_HASH=$(nix-hash --to-sri --type sha256 "$CARGO_HASH_RAW")
> +
> +echo "Updating cargoHash for $PACKAGE_NIX_ATTR_PATH..."
> +echo "$(which sed)"
> +echo "$(sed --version)"
> +sed -i'' -e "s#cargoHash = \"sha256-.*\"#cargoHash = \"$CARGO_HASH\"#" "$NIXPKGS_ROOT/pkgs/by-name/we/wezterm/package.nix"

After testing again, this is working now and using gnused from line 2.  First time around this didn't work for me somehow.

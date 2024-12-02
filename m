From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Mon, 02 Dec 2024 01:40:08 +0000
Message-ID: <358078.rc1865108503@nixpkgs.nixlore.dev>
In-Reply-To: <358078.rc1865075706@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev> <358078.rc1865075706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#discussion_r1865108503
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/blink-cmp/update.sh b/pkgs/applications/editors/vim/plugins/blink-cmp/update.sh
> @@ -0,0 +1,28 @@
> [...]
> +# update frizbee output hash, update blink.cmp hash
> +FRIZBEE_COMMIT="$(grep -oP -m 1 '(?<=git\+https:\/\/github\.com\/saghen\/frizbee\#)[0-9a-f]{40}' Cargo.lock)"
> +FRIZBEE_HASH="$(nix hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url --type sha256 --unpack "https://github.com/saghen/frizbee/archive/${FRIZBEE_COMMIT}.tar.gz")")"
> +BLINK_CMP_HASH="$(nix hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url --type sha256 --unpack "https://github.com/Saghen/blink.cmp/archive/refs/tags/v${BLINK_CMP_LATEST_VER}.tar.gz")")"
> +
> +sed -i "s#hash = \".*\"#hash = \"$BLINK_CMP_HASH\"#g" default.nix
> +sed -i "s#version = \".*\";#version = \"$BLINK_CMP_LATEST_VER\";#g" default.nix
> +sed -i "s#\"frizbee-0.1.0\" = \".*\";#\"frizbee-0.1.0\" = \"$FRIZBEE_HASH\";#g" default.nix

Good catch! I will rebase my PR from that update, and revert the `useFetchCargoVendor` back to `outputHashes`.

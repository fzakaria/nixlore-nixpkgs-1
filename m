From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Mon, 02 Dec 2024 00:39:17 +0000
Message-ID: <358078.rc1865075706@nixpkgs.nixlore.dev>
In-Reply-To: <358078@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#discussion_r1865075706
X-GitHub-Login: khaneliman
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

This looks like it's written for the old way. https://github.com/NixOS/nixpkgs/commit/bdf12d1a06827bbd421858ddcd0613e693b5afaa#diff-bea4b2fe7e71b5d6044ab3e754f94aa854eac24c600dd8c057722bc48afc9ddf We don't vendor the Cargo.lock anymore with the new fetcher.

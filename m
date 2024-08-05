From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi-unwrapped: auto update cargo.lock
Date: Mon, 05 Aug 2024 07:25:06 +0000
Message-ID: <332269.rc1703658857@nixpkgs.nixlore.dev>
In-Reply-To: <332269.patch.82012fc866cc@nixpkgs.nixlore.dev>
References: <332269@nixpkgs.nixlore.dev> <332269.patch.82012fc866cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332269#discussion_r1703658857
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/update.sh b/pkgs/by-name/ya/yazi-unwrapped/update.sh
> @@ -35,7 +35,11 @@ pushd "$SCRIPT_DIR"
> [...]
> +curl -L -o 'Cargo.lock' "https://raw.githubusercontent.com/sxyazi/yazi/$tagName/Cargo.lock"
> +git add 'Cargo.lock'
> +
>  # Hashes
> -cargoHash=$(nix-prefetch "{ sha256 }: (import $NIXPKGS_DIR {}).yazi-unwrapped.cargoDeps.overrideAttrs (_: { outputHash = sha256; })")
> -sed -i -E 's#\bcargoHash = ".*?"#cargoHash = "'"$cargoHash"'"#' package.nix
> +# cargoHash=$(nix-prefetch "{ sha256 }: (import $NIXPKGS_DIR {}).yazi-unwrapped.cargoDeps.overrideAttrs (_: { outputHash = sha256; })")
> +# sed -i -E 's#\bcargoHash = ".*?"#cargoHash = "'"$cargoHash"'"#' package.nix

Perhaps we can parse the `Cargo.lock` file and see if there are any "git+" dependencies to know whether to use `cargoLock` or `cargoHash`. What do you think?

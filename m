From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edmarketconnector: init at 5.13.1
Date: Sat, 17 May 2025 08:35:55 +0000
Message-ID: <386646.rc2094059257@nixpkgs.nixlore.dev>
In-Reply-To: <386646.patch.9d1654b9816a@nixpkgs.nixlore.dev>
References: <386646@nixpkgs.nixlore.dev> <386646.patch.9d1654b9816a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386646#discussion_r2094059257
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edmarketconnector/package.nix b/pkgs/by-name/ed/edmarketconnector/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +    install -Dm644 ${src}/io.edcd.EDMarketConnector.png $out/share/icons/hicolor/512x512/apps/io.edcd.EDMarketConnector.png
> +
> +    mkdir -p "$out/share/applications/"
> +    cp "$src/io.edcd.EDMarketConnector.desktop" "$out/share/applications/"
> +
> +    substituteInPlace "$out/share/applications/io.edcd.EDMarketConnector.desktop" \
> +      --replace-fail 'edmarketconnector' "$out/bin/edmarketconnector"

It's better to avoid store paths in desktop files. See https://github.com/NixOS/nixpkgs/issues/308324

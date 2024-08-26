From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: init at 5.13.2
Date: Mon, 26 Aug 2024 09:02:36 +0000
Message-ID: <337425.rc1730937446@nixpkgs.nixlore.dev>
In-Reply-To: <337425.patch.549d87cb63a7@nixpkgs.nixlore.dev>
References: <337425@nixpkgs.nixlore.dev> <337425.patch.549d87cb63a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337425#discussion_r1730937446
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    CONFIG_FILE="$out/share/yandex-music.conf"
> +    echo "TRAY_ENABLED=${if trayEnabled then "1" else "0"}" >> "$CONFIG_FILE"
> +    echo "ELECTRON_ARGS=\"${electronArguments}\"" >> "$CONFIG_FILE"
> +
> +
> +    install -Dm755 "$src/templates/yandex-music.sh" "$out/bin/yandex-music"
> +    sed -i "s|%electron_path%|${electron}/bin/electron|g" "$out/bin/yandex-music"
> +    sed -i "s|%asar_path%|$out/share/nodejs/yandex-music.asar|g" "$out/bin/yandex-music"

Nit: better to do this with `substituteInPlace --replace-fail`

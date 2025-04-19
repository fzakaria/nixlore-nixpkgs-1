From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgemodmanager: init at 8.0.0-beta4
Date: Sat, 19 Apr 2025 00:56:51 +0000
Message-ID: <399897.rc2051296953@nixpkgs.nixlore.dev>
In-Reply-To: <399897.patch.d7b4afcd2dc8@nixpkgs.nixlore.dev>
References: <399897@nixpkgs.nixlore.dev> <399897.patch.d7b4afcd2dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399897#discussion_r2051296953
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hedgemodmanager/package.nix b/pkgs/by-name/he/hedgemodmanager/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # https://github.com/hedge-dev/HedgeModManager/blob/8.0.0-beta4/flatpak/io.github.hedge_dev.hedgemodmanager.yml#L53-L55
> +  postInstall = ''
> +    install -Dm644 flatpak/hedgemodmanager.png $out/share/icons/hicolor/256x256/apps/io.github.hedge_dev.hedgemodmanager.png
> +    install -Dm644 flatpak/hedgemodmanager.metainfo.xml $out/share/metainfo/io.github.hedge_dev.hedgemodmanager.metainfo.xml
> +    install -Dm644 flatpak/hedgemodmanager.desktop $out/share/applications/io.github.hedge_dev.hedgemodmanager.desktop
> +  '';
> +
> +  passthru.updateScript = ./update.sh;

The update script handles updating `deps.json`, as far as I know `nix-update` doesn't.

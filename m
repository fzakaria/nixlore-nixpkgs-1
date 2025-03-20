From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.64.0
Date: Thu, 20 Mar 2025 08:30:17 +0000
Message-ID: <385535.rc2005050250@nixpkgs.nixlore.dev>
In-Reply-To: <385535.rc2004893751@nixpkgs.nixlore.dev>
References: <385535@nixpkgs.nixlore.dev> <385535.rc2004893751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385535#discussion_r2005050250
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +    --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +    --set LOCALES_PATH "$out/locales" \
> +    --set GBM_BACKENDS_PATH "${lib.getLib mesa.drivers}/lib/gbm"
> +
> +    cp dist/linux-unpacked/resources/app.asar $out/bin
> +    cp -r dist/linux-unpacked/resources/locales $out
> +    mkdir -p $out/share/pixmaps
> +    cp $getIcon $out/share/pixmaps/scalable.svg

I believe I already tried that and it didn't work; it didn't show any icon.

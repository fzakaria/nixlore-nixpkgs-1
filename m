From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.64.0
Date: Thu, 20 Mar 2025 06:16:03 +0000
Message-ID: <385535.rc2004893751@nixpkgs.nixlore.dev>
In-Reply-To: <385535.patch.418252b2bfe8@nixpkgs.nixlore.dev>
References: <385535@nixpkgs.nixlore.dev> <385535.patch.418252b2bfe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385535#discussion_r2004893751
X-GitHub-Login: uninsane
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

```suggestion
    cp src/renderer/src/icon.svg $out/share/pixmaps/scalable.svg
```

the icon seems to be in the same repo as the source, so if you install it this way does that let you remove the `getIcon = fetchurl { ... }` bit above?

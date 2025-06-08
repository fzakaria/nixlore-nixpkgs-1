From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.64.0
Date: Sun, 08 Jun 2025 06:05:25 +0000
Message-ID: <385535.rc2134440769@nixpkgs.nixlore.dev>
In-Reply-To: <385535.patch.418252b2bfe8@nixpkgs.nixlore.dev>
References: <385535@nixpkgs.nixlore.dev> <385535.patch.418252b2bfe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385535#discussion_r2134440769
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +    runHook preInstall
> +
> +    makeWrapper "${lib.getExe electron}" $out/bin/losslesscut \
> +    --inherit-argv0 \
> +    --add-flags "$out/bin/app.asar" \
> +    --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +    --set LOCALES_PATH "$out/locales" \
> +    --set GBM_BACKENDS_PATH "${lib.getLib mesa.drivers}/lib/gbm"

```suggestion
    --set GBM_BACKENDS_PATH "${lib.getLib mesa}/lib/gbm"
```

evaluation warning: `mesa.drivers` is deprecated, use `mesa` instead

you need to rebase to latest master to see that, and then force push

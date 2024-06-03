From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyaudiosync: init at 1.1.1
Date: Mon, 03 Jun 2024 16:58:13 +0000
Message-ID: <316606.rc1624781682@nixpkgs.nixlore.dev>
In-Reply-To: <316606.patch.34f416de629c@nixpkgs.nixlore.dev>
References: <316606@nixpkgs.nixlore.dev> <316606.patch.34f416de629c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316606#discussion_r1624781682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyaudiosync/default.nix b/pkgs/applications/audio/easyaudiosync/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +      lib.optionalString isLinux ''
> +        install -Dm755 easyaudiosync $out/bin/easyaudiosync
> +
> +        for RES in 48 64 128 256; do
> +          install -Dm755 "$src/assets/icons/easyaudiosync''${RES}.png" "$out/share/icons/hicolor/''${RES}x''${RES}/apps/${pname}.png"
> +        done
> +
> +        install -Dm755 "$src/assets/icons/easyaudiosync.svg" "$out/share/icons/hicolor/scalable/apps/${pname}.svg"

```suggestion
          install -Dm755 "$src/assets/icons/easyaudiosync''${RES}.png" "$out/share/icons/hicolor/''${RES}x''${RES}/apps/easyaudiosync.png"
        done

        install -Dm755 "$src/assets/icons/easyaudiosync.svg" "$out/share/icons/hicolor/scalable/apps/easyaudiosync.svg"
```
substituting pname like this is an anti pattern

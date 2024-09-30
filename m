From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Uppaal: init at 5.0.0
Date: Mon, 30 Sep 2024 22:19:00 +0000
Message-ID: <345571.rc1781846773@nixpkgs.nixlore.dev>
In-Reply-To: <345571.patch.4e0b430f1465@nixpkgs.nixlore.dev>
References: <345571@nixpkgs.nixlore.dev> <345571.patch.4e0b430f1465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345571#discussion_r1781846773
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uppaal/package.nix b/pkgs/by-name/up/uppaal/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    mkdir -p $out/share/icons/hicolor/128x128/apps
> +
> +    cp res/icon-16x16.png $out/share/icons/hicolor/16x16/apps/uppaal.png
> +    cp res/icon-32x32.png $out/share/icons/hicolor/32x32/apps/uppaal.png
> +    cp res/icon-48x48.png $out/share/icons/hicolor/48x48/apps/uppaal.png
> +    cp res/icon-64x64.png $out/share/icons/hicolor/64x64/apps/uppaal.png
> +    cp res/icon-96x96.png $out/share/icons/hicolor/96x96/apps/uppaal.png
> +    cp res/icon-128x128.png $out/share/icons/hicolor/128x128/apps/uppaal.png

Maybe this could be condensed a bit? Not a blocker though

```suggestion
    for size in 16 32 48 64 96 128; do
      install -Dm444 res/icon-"$size"x"$size".png "$out"/share/icons/hicolor/"$size"x"$size"/apps/uppaal.png
    done
```

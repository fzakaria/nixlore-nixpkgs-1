From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-auth: package improvements
Date: Sun, 03 Nov 2024 11:20:13 +0000
Message-ID: <353166.rc1826959046@nixpkgs.nixlore.dev>
In-Reply-To: <353166.patch.ac6a3fa12151@nixpkgs.nixlore.dev>
References: <353166@nixpkgs.nixlore.dev> <353166.patch.ac6a3fa12151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353166#discussion_r1826959046
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -78,16 +76,7 @@ flutter324.buildFlutterApplication rec {
> [...]
> -    install -D $FAV $ICO/ente-auth.png
> -    for size in 24 32 42 64 128 256 512; do
> -      D=$ICO/hicolor/''${size}x''${size}/apps
> -      mkdir -p $D
> -      magick $FAV -resize ''${size}x''${size} $D/ente-auth.png
> -    done
> -
> +    install -Dm644 $out/app/ente-auth/data/flutter_assets/assets/icons/auth-icon.png $out/share/pixmaps/ente-auth.png

```suggestion
    mkdir -p $out/share/pixmaps
    ln -s $out/app/ente-auth/data/flutter_assets/assets/icons/auth-icon.png $out/share/pixmaps/ente-auth.png
```

Didn't spot it before but we don't need two copies of the same file, especially if this icon is 800KB :eyes:

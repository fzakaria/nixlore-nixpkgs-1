From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poptracker: add XDG desktop file and format with nixfmt-rfc-style
Date: Wed, 17 Jul 2024 15:17:40 +0000
Message-ID: <326697.rc1681244491@nixpkgs.nixlore.dev>
In-Reply-To: <326697.patch.b3da0a15ad63@nixpkgs.nixlore.dev>
References: <326697@nixpkgs.nixlore.dev> <326697.patch.b3da0a15ad63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326697#discussion_r1681244491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -60,9 +63,26 @@ stdenv.mkDerivation (finalAttrs: {
>          libsForQt5.kdialog
>        ]
>      }
> +    mkdir -p $out/share/icons/hicolor/{64x64,512x512}/apps
> +    ln -s $out/share/${finalAttrs.pname}/icon.png  $out/share/icons/hicolor/64x64/apps/poptracker.png
> +    ln -s $out/share/${finalAttrs.pname}/icon512.png  $out/share/icons/hicolor/512x512/apps/poptracker.png

```suggestion
    ln -s $out/share/poptracker/icon.png  $out/share/icons/hicolor/64x64/apps/poptracker.png
    ln -s $out/share/poptracker/icon512.png  $out/share/icons/hicolor/512x512/apps/poptracker.png
```
there is a tracking issue about oversuing pname

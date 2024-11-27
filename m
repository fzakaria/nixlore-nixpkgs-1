From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] urh: 2.9.6 -> 2.9.8; install desktop file
Date: Wed, 27 Nov 2024 13:20:16 +0000
Message-ID: <357930.rc1860650469@nixpkgs.nixlore.dev>
In-Reply-To: <357930.patch.ed052e8ac2f5@nixpkgs.nixlore.dev>
References: <357930@nixpkgs.nixlore.dev> <357930.patch.ed052e8ac2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357930#discussion_r1860650469
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
> @@ -25,12 +30,36 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      comment = meta.description;
> +    })
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/icons/hicolor/{48x48,128x128}/apps
> +    convert $src/data/icons/appicon.png -resize 48x48 $out/share/icons/hicolor/48x48/apps/urh.png
> +    convert $src/data/icons/appicon.png -resize 128x128 $out/share/icons/hicolor/128x128/apps/urh.png

```suggestion
    install -Dm644 data/icons/appicon.png $out/share/pixmaps/urh.png
```

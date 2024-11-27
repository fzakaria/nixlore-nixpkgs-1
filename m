From: "pawsen" <pawsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] urh: 2.9.6 -> 2.9.8; install desktop file
Date: Wed, 27 Nov 2024 15:01:51 +0000
Message-ID: <357930.rc1860821174@nixpkgs.nixlore.dev>
In-Reply-To: <357930.rc1860650469@nixpkgs.nixlore.dev>
References: <357930@nixpkgs.nixlore.dev> <357930.rc1860650469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357930#discussion_r1860821174
X-GitHub-Login: pawsen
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

Thanks. I was unsure if the icon size was too big(512x512).
This is much neater.

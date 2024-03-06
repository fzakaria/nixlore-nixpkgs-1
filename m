From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocollage: init at 1.4.6
Date: Wed, 06 Mar 2024 07:04:18 +0000
Message-ID: <277980.rc1513932174@nixpkgs.nixlore.dev>
In-Reply-To: <277980.patch.f192b4b5848e@nixpkgs.nixlore.dev>
References: <277980@nixpkgs.nixlore.dev> <277980.patch.f192b4b5848e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277980#discussion_r1513932174
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocollage/package.nix b/pkgs/by-name/ph/photocollage/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    wrapGAppsHook
> +  ];
> +
> +  postInstall = ''
> +    install -D ./data/photocollage.desktop $out/share/applications/photocollage.desktop
> +
> +    mkdir -p $out/share/icons/hicolor
> +    cp -r ./data/icons/hicolor/* $out/share/icons/hicolor

I'd be more accurate, readable and shorter to do this:

```suggestion
    # Based on the debian package's list of files. Link:
    # https://packages.debian.org/bookworm/all/photocollage/filelist
    install -Dm0644 ./data/photocollage.desktop $out/share/applications/photocollage.desktop
    install -Dm0644 ./data/photocollage.appdata.xml $out/share/appdata/photocollage.appdata.xml
    cp -r ./data/icons $out/share/icons
```

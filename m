From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Fri, 27 Mar 2026 15:37:24 +0000
Message-ID: <390356.rc3001714778@nixpkgs.nixlore.dev>
In-Reply-To: <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r3001714778
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    mkdir -p $out/bin $out/share/applications $out/share/metainfo $out/share/gaiasky $out/share/icons/hicolor/scalable/apps $out/share/icons/hicolor/256x256/apps
> +
> +    cp -r "releases/gaiasky-${finalAttrs.version}.${finalAttrs.version}"/* $out/share/gaiasky/
> +
> +    cp $out/share/gaiasky/gs_icon.svg $out/share/icons/hicolor/scalable/apps/gaiasky.svg
> +    cp $out/share/gaiasky/gs_round_256.png $out/share/icons/hicolor/256x256/apps/gaiasky.png
> +    cp $out/share/gaiasky/space.gaiasky.GaiaSky.metainfo.xml $out/share/metainfo/
> +    cp $out/share/gaiasky/gaiasky.desktop $out/share/applications/

You could use `install` and get rid of `mkdir` and `cp`.

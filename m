From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Sat, 28 Mar 2026 09:43:58 +0000
Message-ID: <390356.rc3004624253@nixpkgs.nixlore.dev>
In-Reply-To: <390356.rc3001715505@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.rc3001715505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r3004624253
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +    cp $out/share/gaiasky/gs_icon.svg $out/share/icons/hicolor/scalable/apps/gaiasky.svg
> +    cp $out/share/gaiasky/gs_round_256.png $out/share/icons/hicolor/256x256/apps/gaiasky.png
> +    cp $out/share/gaiasky/space.gaiasky.GaiaSky.metainfo.xml $out/share/metainfo/
> +    cp $out/share/gaiasky/gaiasky.desktop $out/share/applications/
> +
> +    substituteInPlace $out/share/applications/gaiasky.desktop \
> +      --replace-warn "Icon=/opt/gaiasky/gs_icon.svg" "Icon=gaiasky"

Simple question, simple answer: yes. Better be strict, it won't fail when it is correct from the start. If it build once, it will build all the time (modulo the same version).

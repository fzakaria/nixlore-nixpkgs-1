From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Wed, 06 Dec 2023 15:49:50 +0000
Message-ID: <267259.rc1417566995@nixpkgs.nixlore.dev>
In-Reply-To: <267259.rc1416364724@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev> <267259.rc1416364724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#discussion_r1417566995
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
> @@ -1,74 +1,105 @@
> [...]
> -      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> -      convert -resize $size'x'$size \
> -        protonvpn_gui/assets/icons/protonvpn-logo.png \
> -        $out/share/icons/hicolor/$size'x'$size/apps/protonvpn.png
> -    done
> +    mkdir -p $out/share/{applications,pixmaps}
> +    install -Dm 755 ${src}/rpmbuild/SOURCES/protonvpn-app.desktop $out/share/applications
> +    install -Dm 755 ${src}/rpmbuild/SOURCES/proton-vpn-logo.svg $out/share/pixmaps

Ah I missed the different destinations, but shoudn't the chmod be fine if you set 755 here? +x set after that or do I miss something?

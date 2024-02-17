From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: 0.1.4 -> 0.2.4
Date: Sat, 17 Feb 2024 11:56:34 +0000
Message-ID: <287495.rc1493322070@nixpkgs.nixlore.dev>
In-Reply-To: <287495.rc1493256914@nixpkgs.nixlore.dev>
References: <287495@nixpkgs.nixlore.dev> <287495.rc1493256914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287495#discussion_r1493322070
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
> @@ -63,15 +63,16 @@ else appimageTools.wrapType2 {
> [...]
> -      install -Dm444 ${appimageContents}/spacedrive.desktop -t $out/share/applications
> -      install -Dm444 ${appimageContents}/spacedrive.png -t $out/share/pixmaps
> -      substituteInPlace $out/share/applications/spacedrive.desktop \
> -        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=spacedrive'
> +      install -Dm444 ${appimageContents}/${desktopFile} -t $out/share/applications
> +      install -Dm444 ${appimageContents}/${pname}.png -t $out/share/pixmaps
> +      substituteInPlace $out/share/applications/${desktopFile} \
> +        --replace 'Exec=usr/bin/${pname}' 'Exec=${pname}'

@MikaelFangel would you prefer having raw naming in those fields ?

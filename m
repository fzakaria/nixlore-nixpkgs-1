From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] epsonscan2: 6.7.63.0 -> 6.7.70.0
Date: Mon, 16 Dec 2024 20:40:11 +0000
Message-ID: <365687.rc1887560631@nixpkgs.nixlore.dev>
In-Reply-To: <365687.patch.2d56a18c3ee4@nixpkgs.nixlore.dev>
References: <365687@nixpkgs.nixlore.dev> <365687.patch.2d56a18c3ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365687#discussion_r1887560631
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epsonscan2/default.nix b/pkgs/misc/drivers/epsonscan2/default.nix
> @@ -127,8 +130,8 @@ stdenv.mkDerivation {
>      + lib.optionalString withGui ''
>        # The icon file extension is .ico but it's actually a png!
>        mkdir -p $out/share/icons/hicolor/{48x48,128x128}/apps
> -      convert $src/Resources/Icons/escan2_app.ico -resize 48x48 $out/share/icons/hicolor/48x48/apps/epsonscan2.png
> -      convert $src/Resources/Icons/escan2_app.ico -resize 128x128 $out/share/icons/hicolor/128x128/apps/epsonscan2.png
> +      convert $src/Resources/Icons/escan2_app.ico -resize 48x48 -delete 1,2,3 $out/share/icons/hicolor/48x48/apps/epsonscan2.png
> +      convert $src/Resources/Icons/escan2_app.ico -resize 128x128 -delete 1,2,3 $out/share/icons/hicolor/128x128/apps/epsonscan2.png

icons havent worked, as the ico contains multiple resolutions and resulting in multiple pngs after convertion and thus not being named correctly

From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video: Add optional GUI and firmware components
Date: Sun, 13 Jul 2025 03:06:07 +0000
Message-ID: <424621.rc2203097877@nixpkgs.nixlore.dev>
In-Reply-To: <424621.rc2202823606@nixpkgs.nixlore.dev>
References: <424621@nixpkgs.nixlore.dev> <424621.rc2202823606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424621#discussion_r2203097877
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
> @@ -84,17 +115,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    + lib.optionalString desktopVideoGUI ''
> +      mkdir -p $out/{share/{icons,applications},bin/plugins}
> +      cp -r $unpacked/usr/share/doc/desktopvideo-gui $out/share/doc
> +      cp $unpacked/usr/share/man/man1/BlackmagicDesktopVideoSetup.1 $out/share/man/man1
> +      cp -r $unpacked/usr/share/icons/* $out/share/icons
> +      cp $unpacked/usr/share/applications/BlackmagicDesktopVideoSetup.desktop $out/share/applications
> +      cp -r $unpacked/usr/lib/blackmagic/DesktopVideo/plugins $out/bin/plugins
> +      cp $unpacked/usr/lib/blackmagic/DesktopVideo/qt.conf $out/bin/

Putting these configs and the gui binaries in opt as well, I dont have enough knowledge of qt to be certain whether these need to be next to the binary or not

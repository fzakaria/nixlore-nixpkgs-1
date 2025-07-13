From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video: Add optional GUI and firmware components
Date: Sun, 13 Jul 2025 03:04:31 +0000
Message-ID: <424621.rc2203097646@nixpkgs.nixlore.dev>
In-Reply-To: <424621.rc2202823430@nixpkgs.nixlore.dev>
References: <424621@nixpkgs.nixlore.dev> <424621.rc2202823430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424621#discussion_r2203097646
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
> @@ -84,17 +115,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        --replace-fail "/usr/lib/blackmagic/DesktopVideo/DesktopVideoHelper" "$out/bin/DesktopVideoHelper"
> +    ''
> +    + lib.optionalString desktopVideoUpdater ''
> +      mkdir -p $out/{bin/Firmware,share/icons,share/applications}
> +      cp $unpacked/usr/share/man/man1/DesktopVideo{UpdateTool,Updater}.1 $out/share/man/man1
> +      cp -r $unpacked/usr/share/icons/* $out/share/icons
> +      cp $unpacked/usr/share/applications/DesktopVideoUpdater.desktop $out/share/applications
> +      cp -r $unpacked/usr/lib/blackmagic/DesktopVideo/Firmware $out/bin/Firmware  # UpdateTool expects Firmware dir next to it

Truth be told, I am not 100% sure about putting the firmware dir next to the update tool. It is my best guess of how the tool works considering that I couldn't find the original path embedded anywhere in the binary. It seems to work as intended but further testing is needed. But I will go ahead assuming that Im right and put it all in opt for now

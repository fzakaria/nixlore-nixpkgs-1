From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video: Add optional GUI and firmware components
Date: Sat, 12 Jul 2025 17:02:54 +0000
Message-ID: <424621.rc2202823430@nixpkgs.nixlore.dev>
In-Reply-To: <424621.patch.122c845450ad@nixpkgs.nixlore.dev>
References: <424621@nixpkgs.nixlore.dev> <424621.patch.122c845450ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424621#discussion_r2202823430
X-GitHub-Login: Naxdy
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

`$out/bin` is only supposed to contain executable binaries, or symlinks to executable binaries. If the update tool requires the firmware next to it, I suggest putting it somewhere in `opt` instead. I successfully tested the following, for example:

```bash
mkdir -p $out/opt/blackmagic/DesktopVideo

cp $unpacked/usr/lib/blackmagic/DesktopVideo/DesktopVideo{UpdateTool,Updater} $out/opt/blackmagic/DesktopVideo
ln -s $out/opt/blackmagic/DesktopVideo/DesktopVideoUpdateTool $out/bin/DesktopVideoUpdateTool
ln -s $out/opt/blackmagic/DesktopVideo/DesktopVideoUpdater $out/bin/DesktopVideoUpdater
```

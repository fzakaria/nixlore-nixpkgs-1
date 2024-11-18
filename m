From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: remove absolute path in desktop entry
Date: Mon, 18 Nov 2024 13:05:09 +0000
Message-ID: <348601.rc1846551289@nixpkgs.nixlore.dev>
In-Reply-To: <348601.patch.824cbe992255@nixpkgs.nixlore.dev>
References: <348601@nixpkgs.nixlore.dev> <348601.patch.824cbe992255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348601#discussion_r1846551289
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamepad-tool/package.nix b/pkgs/by-name/ga/gamepad-tool/package.nix
> @@ -31,7 +31,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      cp -r usr/share/icons $out/share/icons
>      substitute usr/share/applications/gamepad-tool-debian.desktop \
>        $out/share/applications/gamepad-tool.desktop \
> -      --replace "Exec=gamepad-tool" "Exec=$out/bin/gamepad-tool" \
>        --replace "/usr/share/icons/hicolor/256x256/apps/gamepad-tool.png" "$out/share/icons/hicolor/256x256/apps/gamepad-tool.png"

This should also be changed at some point, but no need to do it in this pr.

```suggestion
      --replace "/usr/share/icons/hicolor/256x256/apps/gamepad-tool.png" "gamepad-tool"
```

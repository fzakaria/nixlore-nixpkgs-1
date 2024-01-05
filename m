From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 3.119.3 -> 3.122.5, use appimage
Date: Fri, 05 Jan 2024 20:06:19 +0000
Message-ID: <278953.rc1443325881@nixpkgs.nixlore.dev>
In-Reply-To: <278953.rc1443181251@nixpkgs.nixlore.dev>
References: <278953@nixpkgs.nixlore.dev> <278953.rc1443181251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278953#discussion_r1443325881
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,61 +1,43 @@
> [...]
> -  desktopItems = makeDesktopItem {
> -    name = pname;
> -    exec = "tutanota-desktop";
> -    icon = "tutanota-desktop";
> -    comment = meta.description;
> -    desktopName = "Tutanota Desktop";
> -    genericName = "Email Reader";
> +  appimageContents = appimageTools.extractType2 {

Why use `extract` specifically? I ask this because `pkgs/by-name` has only two packages with `extract`:
```
grep -r 'appimageTools.extract' pkgs/by-name/
pkgs/by-name/hi/hifile/package.nix:  appimageContents = appimageTools.extractType2 {
pkgs/by-name/ca/caido/package.nix:  appimageContents = appimageTools.extractType2 { inherit pname src version; };
# HERE
pkgs/by-name/lu/lunar-client/package.nix:  appimageContents = appimageTools.extract { inherit pname version src; };
pkgs/by-name/be/beekeeper-studio/package.nix:  appimageContents = appimageTools.extractType2 { inherit pname version src; };
pkgs/by-name/an/anytype/package.nix:  appimageContents = appimageTools.extractType2 { inherit name src; };
pkgs/by-name/ar/arduino-ide/package.nix:  appimageContents = appimageTools.extractType2 { inherit pname version src; };
pkgs/by-name/li/listen1/package.nix:  appimageContents = appimageTools.extractType2 { inherit pname version src; };
# HERE
pkgs/by-name/si/simplex-chat-desktop/package.nix:  appimageContents = appimageTools.extract {
pkgs/by-name/sp/spacedrive/package.nix:      appimageContents = appimageTools.extractType2 { inherit pname version src; };
```
Is there something on the documentation specifying this?

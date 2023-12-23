From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentabletdriver: 0.6.3.0 -> 0.6.4.0
Date: Sat, 23 Dec 2023 13:51:31 +0000
Message-ID: <276287.rc1435609434@nixpkgs.nixlore.dev>
In-Reply-To: <276287.patch.77a17f4be60e@nixpkgs.nixlore.dev>
References: <276287@nixpkgs.nixlore.dev> <276287.patch.77a17f4be60e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276287#discussion_r1435609434
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/opentabletdriver/default.nix b/pkgs/tools/X11/opentabletdriver/default.nix
> @@ -87,8 +89,8 @@ buildDotnetModule rec {
>      install -Dm644 $src/OpenTabletDriver.UX/Assets/otd.png -t $out/share/pixmaps
>  
>      # TODO: Ideally this should be build from OpenTabletDriver/OpenTabletDriver-udev instead
> -    dpkg-deb --fsys-tarfile ${debPkg} | tar xf - ./usr/lib/udev/rules.d/99-opentabletdriver.rules
> -    install -Dm644 ./usr/lib/udev/rules.d/99-opentabletdriver.rules -t $out/lib/udev/rules.d
> +    dpkg-deb --fsys-tarfile ${debPkg} | tar xf - ./usr/lib/udev/rules.d/70-opentabletdriver.rules
> +    install -Dm644 ./usr/lib/udev/rules.d/70-opentabletdriver.rules -t $out/lib/udev/rules.d

Can we use this script instead of copying the rules from the `.deb` package?
https://github.com/OpenTabletDriver/OpenTabletDriver/blob/v0.6.4.0/generate-rules.sh.

This way we can simplify the build and drop the download from the `.deb`.

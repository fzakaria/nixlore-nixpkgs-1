From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentabletdriver: 0.6.3.0 -> 0.6.4.0
Date: Sat, 23 Dec 2023 17:04:27 +0000
Message-ID: <276287.rc1435654154@nixpkgs.nixlore.dev>
In-Reply-To: <276287.rc1435609434@nixpkgs.nixlore.dev>
References: <276287@nixpkgs.nixlore.dev> <276287.rc1435609434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276287#discussion_r1435654154
X-GitHub-Login: gepbird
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

Updating udev rules broke the NixOS test
This line is causing some trouble: `KERNEL=="js[0-9]*", SUBSYSTEM=="input", ATTRS{name}=="OpenTabletDriver Virtual Tablet", RUN+="/usr/bin/env rm %E{DEVNAME}"`
And the test fails with this message: `/usr/bin/env is called in udev rules but is not executable or does not exist`

Using generate-rules.sh script instead of the deb package to obtain udev rules works, however it could be improved:
- the script depends on git and bash, pulling in unnecessary dependencies, should we patch these out from the script if possible?
- running the script with `./generate-rules.sh` results in the error `./generate-rules.sh: cannot execute: required file not found`, as a workaround I'm running it with `bash generate-rules.sh`

I'll get back to this PR in a few days, in the meantime any help is well appreciated :)

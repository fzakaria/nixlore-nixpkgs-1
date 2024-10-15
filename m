From: "wdcocq" <wdcocq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Klipper flash script is broken
Date: Tue, 15 Oct 2024 15:06:50 +0000
Message-ID: <279552.c2414205844@nixpkgs.nixlore.dev>
In-Reply-To: <279552@nixpkgs.nixlore.dev>
References: <279552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279552#issuecomment-2414205844
X-GitHub-Login: wdcocq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> This issue is mostly about flash script itself, not firmware building process.

Yes, and they are broken because klipper-firmware now only provides the final binary, where klipper-flash expects all project files.

 Besides that there are still issues with the flash scripts, but those are outside of the scope of klipper-flash (it just exposes the flash options klipper does).

 But those have nothing to do with your initial reported error:
```
line 1: /nix/store/6qc8zvk3y12dcisg9f7f9yr1i221cjzz-klipper-firmware-printer-unstable-2023-11-16/board-link: Read-only file system
Makefile:103: /nix/store/6qc8zvk3y12dcisg9f7f9yr1i221cjzz-klipper-firmware-printer-unstable-2023-11-16/board-link: No such file or directory
make: *** [Makefile:101: /nix/store/6qc8zvk3y12dcisg9f7f9yr1i221cjzz-klipper-firmware-printer-unstable-2023-11-16/board-link] Error 1
make: Leaving directory '/nix/store/8wzv1hfgxxpc9lnw2k3dry9mnknmwfga-source'
```
It tries to rebuild the binary while it's already built because of how the Makefile is set up.

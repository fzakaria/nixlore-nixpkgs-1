From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.40.4 -> 2.41
Date: Sun, 23 Mar 2025 03:18:58 +0000
Message-ID: <391562.c2745995472@nixpkgs.nixlore.dev>
In-Reply-To: <391562@nixpkgs.nixlore.dev>
References: <391562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391562#issuecomment-2745995472
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, we can at least fix `util-linuxMinimal` which fails due to this:
```
util-linux-minimal> Running phase: buildPhase
util-linux-minimal> build flags: -j64 SHELL=/nix/store/qs3260bv46fbmqanb1kjxyxl02dc4cyj-bash-5.2p37/bin/bash usrbin_execdir=/nix/store/xm6lhaqwl32cf52j3jcamy9swc0588gp-util-linux-minimal-2.41-bin/bin usrlib_execdir=/nix/store/ibksdw55m8azir8yj3xf14bw3zpiy6lw-util-linux-minimal-2.41-lib/lib usrsbin_execdir=/nix/store/xm6lhaqwl32cf52j3jcamy9swc0588gp-util-linux-minimal-2.41-bin/sbin
util-linux-minimal> make  all-recursive
util-linux-minimal> make[1]: Entering directory '/build/util-linux-2.41'
util-linux-minimal> Making all in po
util-linux-minimal> make[2]: Entering directory '/build/util-linux-2.41/po'
util-linux-minimal> make[2]: Nothing to be done for 'all'.
util-linux-minimal> make[2]: Leaving directory '/build/util-linux-2.41/po'
util-linux-minimal> make[2]: Entering directory '/build/util-linux-2.41'
util-linux-minimal>   CC       sys-utils/umount-umount.o
util-linux-minimal>   CC       sys-utils/wdctl-wdctl.o
util-linux-minimal>   CC       sys-utils/mountpoint-mountpoint.o
util-linux-minimal>   GEN      errnos.h
util-linux-minimal> /nix/store/qs3260bv46fbmqanb1kjxyxl02dc4cyj-bash-5.2p37/bin/bash: line 1: ./tools/all_errnos: cannot execute: required file not found
util-linux-minimal> make[2]: *** [Makefile:19494: errnos.h] Error 127
util-linux-minimal>   CC       lib/agetty-logindefs.o
util-linux-minimal> make[2]: *** Waiting for unfinished jobs....
util-linux-minimal> make[2]: Leaving directory '/build/util-linux-2.41'
util-linux-minimal> make[1]: *** [Makefile:17521: all-recursive] Error 1
util-linux-minimal> make[1]: Leaving directory '/build/util-linux-2.41'
util-linux-minimal> make: *** [Makefile:7553: all] Error 2
```

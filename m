From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golly: fix build on darwin
Date: Wed, 21 May 2025 19:26:34 +0000
Message-ID: <409514.c2899007539@nixpkgs.nixlore.dev>
In-Reply-To: <409514@nixpkgs.nixlore.dev>
References: <409514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409514#issuecomment-2899007539
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what happens if I remove the preBuild:

```
       > ar rcu liblua.a lapi.o lcode.o lctype.o ldebug.o ldo.o ldump.o lfunc.o lgc.o llex.o lmem.o lobject.o lopcodes.o lparser.o lstate.o lstring.o ltable.o ltm.o lundump.o lvm.o lzio.o lauxlib.o lbaselib.o lcorolib.o ldblib.o liolib.o lmathlib.o loslib.o lstrlib.o ltablib.o lutf8lib.o loadlib.o linit.o
       > ranlib liblua.a
       > make[1]: Leaving directory '/private/tmp/nix-build-golly-4.3.drv-1/golly-4.3-src/lua'
       > ar rcu liblua.a lapi.o lcode.o lctype.o ldebug.o ldo.o ldump.o lfunc.o lgc.o llex.o lmem.o lobject.o lopcodes.o lparser.o lstate.o lstring.o ltable.o ltm.o lundump.o lvm.o lzio.o lauxlib.o lbaselib.o lcorolib.o ldblib.o liolib.o lmathlib.o loslib.o lstrlib.o ltablib.o lutf8lib.o loadlib.o linit.o
       > ar: error: unable to load 'liblua.a': file too small to be an archive
       > make[1]: *** [Makefile:22: liblua.a] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-golly-4.3.drv-1/golly-4.3-src/lua'
       > make: *** [makefile-gtk:132: ../lua/liblua.a] Error 2
       For full logs, run:
         nix log /nix/store/rmxggzbdkjiyz5sb6rbxc2jgclb6ms0y-golly-4.3.drv

```

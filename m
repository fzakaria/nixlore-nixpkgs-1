From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Wed, 09 Oct 2024 14:12:08 +0000
Message-ID: <346043.c2402464879@nixpkgs.nixlore.dev>
In-Reply-To: <346043@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#issuecomment-2402464879
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is helpful / if I'm doing everything correctly (and I'm quite new to nix, so the chance of the latter is rather high)...

but I tried to pull in this PR through an overlay into my flake (merged it with another PR you have for `rpm` package darwin fix - which is why I started looking at this patch here in the first place), and the build is going well for a while (AFAIU rebuilding the whole sdk for the `rpm` overlayed package?) until it fails on `gcc` derivation as follows:
```
make[3]: Leaving directory '/private/tmp/nix-build-gcc-13.3.0.drv-0/build/gcc'
mkdir -p -- aarch64-apple-darwin/libgcc
Checking multilib configuration for libgcc...
Configuring stage 1 in aarch64-apple-darwin/libgcc
configure: creating cache ./config.cache
checking build system type... aarch64-apple-darwin
checking host system type... aarch64-apple-darwin
checking for --enable-version-specific-runtime-libs... no
checking for a BSD-compatible install... /nix/store/gq7qsvivia8015x3dqyz8w7hka58gvdi-coreutils-9.5/bin/install -c
checking for gawk... gawk
checking for aarch64-apple-darwin-ar... ar
checking for aarch64-apple-darwin-lipo... lipo
checking for aarch64-apple-darwin-nm... /private/tmp/nix-build-gcc-13.3.0.drv-0/build/./gcc/nm
checking for aarch64-apple-darwin-ranlib... ranlib
checking for aarch64-apple-darwin-strip... strip
checking whether ln -s works... yes
checking for aarch64-apple-darwin-gcc... /private/tmp/nix-build-gcc-13.3.0.drv-0/build/./gcc/xgcc -B/private/tmp/nix-build-gcc-13.3.0.drv-0/build/./gcc/ -O2 -I/nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSys
tem-B/include -B/nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/lib/ -idirafter /nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/include -Wl,-rpath,/nix/store/wj6m3rm7llzf34w1l0cphsq76yz52878-gc
c-13.3.0-lib/lib -Wl,-L/nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/lib -Wl,-rpath -Wl,/nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/lib -Wl,-L/nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-l
ibSystem-B/lib -Wl,-arch -Wl,arm64 --sysroot=/  -fno-checking
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether /private/tmp/nix-build-gcc-13.3.0.drv-0/build/./gcc/xgcc -B/private/tmp/nix-build-gcc-13.3.0.drv-0/build/./gcc/ -O2 -I/nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/include -B/nix/sto
re/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/lib/ -idirafter /nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/include -Wl,-rpath,/nix/store/wj6m3rm7llzf34w1l0cphsq76yz52878-gcc-13.3.0-lib/lib -Wl,-L/
nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/lib -Wl,-rpath -Wl,/nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/lib -Wl,-L/nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/lib -Wl,-arch
 -Wl,arm64 --sysroot=/  -fno-checking accepts -g... yes
checking for /private/tmp/nix-build-gcc-13.3.0.drv-0/build/./gcc/xgcc -B/private/tmp/nix-build-gcc-13.3.0.drv-0/build/./gcc/ -O2 -I/nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/include -B/nix/store/0
ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/lib/ -idirafter /nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/include -Wl,-rpath,/nix/store/wj6m3rm7llzf34w1l0cphsq76yz52878-gcc-13.3.0-lib/lib -Wl,-L/nix/
store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/lib -Wl,-rpath -Wl,/nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/lib -Wl,-L/nix/store/0ar9056681qnagwdmkhcl2cq1bbpnwrf-libSystem-B/lib -Wl,-arch -Wl
,arm64 --sysroot=/  -fno-checking option to accept ISO C89... unsupported
checking how to run the C preprocessor... /lib/cpp
configure: error: in `/private/tmp/nix-build-gcc-13.3.0.drv-0/build/aarch64-apple-darwin/libgcc':
configure: error: C preprocessor "/lib/cpp" fails sanity check
See `config.log' for more details
make[2]: *** [Makefile:18092: configure-stage1-target-libgcc] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-gcc-13.3.0.drv-0/build'
make[1]: *** [Makefile:23582: stage1-bubble] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-gcc-13.3.0.drv-0/build'
make: *** [Makefile:23903: bootstrap] Error 2
```
Here is how I plugged the PR into my flake, in case it's important:
```
      import inputs.nixpkgs {
        inherit system;
        config = { allowUnfree = true; };
        overlays = [
          <some other overlays>
          (final: prev: {
            inherit (inputs.nixpkgs-rpm.legacyPackages.${prev.system})
              rpm;
          })
          <some other overlays>
        ];
```
In config log for libgcc, I see this:
```
configure:4149: /lib/cpp  conftest.c
/private/tmp/nix-build-gcc-13.3.0.drv-0/gcc-13.3.0/libgcc/configure: line 1527: /lib/cpp: No such file or directory
configure:4149: $? = 127
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "GNU C Runtime Library"
| #define PACKAGE_TARNAME "libgcc"
| #define PACKAGE_VERSION "1.0"
| #define PACKAGE_STRING "GNU C Runtime Library 1.0"
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL "http://www.gnu.org/software/libgcc/"
| /* end confdefs.h.  */
| #ifdef __STDC__
| # include <limits.h>
| #else
| # include <assert.h>
| #endif
| 		     Syntax error
configure:4179: error: in `/private/tmp/nix-build-gcc-13.3.0.drv-0/build/aarch64-apple-darwin/libgcc':
configure:4181: error: C preprocessor "/lib/cpp" fails sanity check
```
Which is, maybe relevant to the SDK PR? I figured it won't hurt if I report it here. :)

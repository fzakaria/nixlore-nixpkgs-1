From: "utkarshgupta137" <utkarshgupta137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 1.17.0 -> 1.17.1
Date: Wed, 03 Jan 2024 10:44:41 +0000
Message-ID: <278333.c1875167621@nixpkgs.nixlore.dev>
In-Reply-To: <278333@nixpkgs.nixlore.dev>
References: <278333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278333#issuecomment-1875167621
X-GitHub-Login: utkarshgupta137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it is related to this PR, but I'm unable to update to 1.17.1 from 1.17.0 on aarch64-darwin. Getting:
```
The following warnings were emitted during compilation:

warning: error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/I2FLID7C1CDF/Cocoa-3N46Q1ILJJI73.pcm': 'No such file or directory'
warning: In file included from objc/notify.m:1:
warning: objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
warning: #import <Cocoa/Cocoa.h>
warning:  ~~~~~~~^
warning: error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/I2FLID7C1CDF/CoreServices-2KVNYK9WO8W58.pcm': 'No such file or directory'
warning: error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/I2FLID7C1CDF/Foundation-36W7A6K9XC7LQ.pcm': 'No such file or directory'
warning: error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/I2FLID7C1CDF/ObjectiveC-1MCLJG09OQRJB.pcm': 'No such file or directory'
warning: 5 errors generated.

error: failed to run custom build command for `mac-notification-sys v0.6.1`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-starship-1.17.1.drv-0/source/target/release/build/mac-notification-sys-03b7cfeae5cf7bc0/build-script-build` (exit status: 1)
  --- stdout
  TARGET = Some("aarch64-apple-darwin")
  OPT_LEVEL = Some("3")
  HOST = Some("aarch64-apple-darwin")
  cargo:rerun-if-env-changed=CC_aarch64-apple-darwin
  CC_aarch64-apple-darwin = None
  cargo:rerun-if-env-changed=CC_aarch64_apple_darwin
  CC_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=HOST_CC
  HOST_CC = Some("/nix/store/vwh2qqal1q101wv4jy40giavp73q0msd-clang-wrapper-16.0.6/bin/cc")
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some("false")
  CARGO_CFG_TARGET_FEATURE = Some("aes,crc,dit,dotprod,dpb,dpb2,fcma,fhm,flagm,fp16,frintts,jsconv,lor,lse,neon,paca,pacg,pan,pmuv3,ras,rcpc,rcpc2,rdm,sb,sha2,sha3,ssbs,vh")
  cargo:rerun-if-env-changed=CFLAGS_aarch64-apple-darwin
  CFLAGS_aarch64-apple-darwin = None
  cargo:rerun-if-env-changed=CFLAGS_aarch64_apple_darwin
  CFLAGS_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  running: env -u IPHONEOS_DEPLOYMENT_TARGET "/nix/store/vwh2qqal1q101wv4jy40giavp73q0msd-clang-wrapper-16.0.6/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-arch" "arm64" "-Wall" "-Wextra" "-fmodules" "-Wno-deprecated-declarations" "-mmacos-version-min=11.0" "-o" "/private/tmp/nix-build-starship-1.17.1.drv-0/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-723f11dcedbc426f/out/objc/notify.o" "-c" "objc/notify.
m"
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/I2FLID7C1CDF/Cocoa-3N46Q1ILJJI73.pcm': 'No such file or directory'

  cargo:warning=In file included from objc/notify.m:1:

  cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Cocoa'

  cargo:warning=#import <Cocoa/Cocoa.h>

  cargo:warning= ~~~~~~~^

  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/I2FLID7C1CDF/CoreServices-2KVNYK9WO8W58.pcm': 'No such file or directory'

  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/I2FLID7C1CDF/Foundation-36W7A6K9XC7LQ.pcm': 'No such file or directory'

  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/I2FLID7C1CDF/ObjectiveC-1MCLJG09OQRJB.pcm': 'No such file or directory'

  cargo:warning=5 errors generated.

  exit status: 1

  --- stderr


  error occurred: Command env -u IPHONEOS_DEPLOYMENT_TARGET "/nix/store/vwh2qqal1q101wv4jy40giavp73q0msd-clang-wrapper-16.0.6/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-arch" "arm64" "-Wall" "-Wextra" "-fmodules" "-Wno-deprecated-declarations" "-mmacos-version-min=11.0" "-o" "/private/tmp/nix-build-starship-1.17.1.drv-0/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-723f11dcedbc426f/out/objc/notify.o" "-c
" "objc/notify.m" with args "cc" did not execute successfully (status code exit status: 1).
```

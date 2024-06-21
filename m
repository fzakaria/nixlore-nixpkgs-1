From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caligula: mark darwin as no longer broken
Date: Fri, 21 Jun 2024 09:47:59 +0000
Message-ID: <321426.c2182410122@nixpkgs.nixlore.dev>
In-Reply-To: <321426@nixpkgs.nixlore.dev>
References: <321426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321426#issuecomment-2182410122
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error Log (`nix-build -A caligula`):

```console
The following warnings were emitted during compilation:

warning: caligula@0.4.7: native/darwin/REDiskList.m:30:13: warning: 'NSArray' may not respond to 'sortUsingSelector:'
warning: caligula@0.4.7:     [_disks sortUsingSelector:@selector(localizedCaseInsensitiveCompare:)];
warning: caligula@0.4.7:      ~~~~~~ ^
warning: caligula@0.4.7: 1 warning generated.

error: failed to run custom build command for `caligula v0.4.7 (/private/tmp/nix-build-caligula-0.4.7.drv-0/source)`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-caligula-0.4.7.drv-0/source/target/release/build/caligula-9e3751de27258196/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=native/darwin/enumdisk.h
  cargo:rerun-if-changed=native/darwin/enumdisk.m
  cargo:rustc-link-search=native/darwin
  cargo:rustc-link-lib=caliguladarwin
  cargo:rustc-link-lib=framework=Cocoa
  cargo:rustc-link-lib=framework=IOKit
  cargo:rustc-link-lib=framework=Foundation
  cargo:rustc-link-lib=framework=DiskArbitration
  TARGET = Some("aarch64-apple-darwin")
  OPT_LEVEL = Some("2")
  HOST = Some("aarch64-apple-darwin")
  cargo:rerun-if-env-changed=CC_aarch64-apple-darwin
  CC_aarch64-apple-darwin = None
  cargo:rerun-if-env-changed=CC_aarch64_apple_darwin
  CC_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=HOST_CC
  HOST_CC = Some("/nix/store/c1ib07kj7baid3s3wf5m98hcpbvgs8mk-clang-wrapper-16.0.6/bin/cc")
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some("false")
  cargo:rerun-if-env-changed=CFLAGS_aarch64-apple-darwin
  CFLAGS_aarch64-apple-darwin = None
  cargo:rerun-if-env-changed=CFLAGS_aarch64_apple_darwin
  CFLAGS_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:warning=native/darwin/REDiskList.m:30:13: warning: 'NSArray' may not respond to 'sortUsingSelector:'
  cargo:warning=    [_disks sortUsingSelector:@selector(localizedCaseInsensitiveCompare:)];
  cargo:warning=     ~~~~~~ ^
  cargo:warning=1 warning generated.
  cargo:rerun-if-env-changed=AR_aarch64-apple-darwin
  AR_aarch64-apple-darwin = None
  cargo:rerun-if-env-changed=AR_aarch64_apple_darwin
  AR_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=HOST_AR
  HOST_AR = None
  cargo:rerun-if-env-changed=AR
  AR = Some("ar")
  cargo:rerun-if-env-changed=ARFLAGS_aarch64-apple-darwin
  ARFLAGS_aarch64-apple-darwin = None
  cargo:rerun-if-env-changed=ARFLAGS_aarch64_apple_darwin
  ARFLAGS_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=HOST_ARFLAGS
  HOST_ARFLAGS = None
  cargo:rerun-if-env-changed=ARFLAGS
  ARFLAGS = None
  cargo:rustc-link-lib=static=caliguladarwin
  cargo:rustc-link-search=native=/private/tmp/nix-build-caligula-0.4.7.drv-0/source/target/aarch64-apple-darwin/release/build/caligula-57495cc3b485df2d/out

  --- stderr
  thread 'main' panicked at /private/tmp/nix-build-caligula-0.4.7.drv-0/caligula-0.4.7-vendor.tar.gz/bindgen/./lib.rs:2393:31:
  Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.dylib'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```

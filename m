From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add darwin support and do minor refactor
Date: Fri, 07 Mar 2025 12:11:11 +0000
Message-ID: <369559.c2706296154@nixpkgs.nixlore.dev>
In-Reply-To: <369559@nixpkgs.nixlore.dev>
References: <369559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369559#issuecomment-2706296154
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on aarch64-darwin failed.
```
warning: desktop_objc@0.0.0: src/native/autofill/commands/sync.m:6:9: fatal error: 'AuthenticationServices/ASPasskeyCredentialIdentity.h' file not found
warning: desktop_objc@0.0.0:     6 | #import <AuthenticationServices/ASPasskeyCredentialIdentity.h>
warning: desktop_objc@0.0.0:       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
warning: desktop_objc@0.0.0: src/native/autofill/commands/sync.m:6:9: note: did not find header 'ASPasskeyCredentialIdentity.h' in framework 'AuthenticationServices' (loaded f>
warning: desktop_objc@0.0.0: 1 error generated.
error: failed to run custom build command for `desktop_objc v0.0.0 (/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/objc)`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/debug/build/desktop_objc-f9b4e9a72c4f323>
  --- stdout
  cargo::rerun-if-changed=src/native/autofill/commands/status.m
  cargo::rerun-if-changed=src/native/autofill/commands/sync.m
  cargo::rerun-if-changed=src/native/autofill/run_autofill_command.m
  cargo::rerun-if-changed=src/native/interop.m
  cargo::rerun-if-changed=src/native/run_command.m
  cargo::rerun-if-changed=src/native/utils.m
  OUT_DIR = Some(/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/debug/build/desktop_objc-29677cbebbe9f926/out)
  OPT_LEVEL = Some(0)
  TARGET = Some(aarch64-apple-darwin)
  HOST = Some(aarch64-apple-darwin)
  cargo:rerun-if-env-changed=CC_aarch64-apple-darwin
  CC_aarch64-apple-darwin = None
  cargo:rerun-if-env-changed=CC_aarch64_apple_darwin
  CC_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=HOST_CC
  HOST_CC = None
  cargo:rerun-if-env-changed=CC
  CC = Some(clang)
  cargo:rerun-if-env-changed=CC_KNOWN_WRAPPER_CUSTOM
  CC_KNOWN_WRAPPER_CUSTOM = None
  RUSTC_WRAPPER = None
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some(true)
  cargo:rerun-if-env-changed=MACOSX_DEPLOYMENT_TARGET
  MACOSX_DEPLOYMENT_TARGET = Some(11.3)
  cargo:rerun-if-env-changed=CFLAGS_aarch64-apple-darwin
  CFLAGS_aarch64-apple-darwin = None
  cargo:rerun-if-env-changed=CFLAGS_aarch64_apple_darwin
  CFLAGS_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  CARGO_ENCODED_RUSTFLAGS = Some(-C^_target-feature=-crt-static)
  cargo:warning=Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in>
  cargo:warning=Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in>
  cargo:warning=src/native/autofill/commands/sync.m:6:9: fatal error: 'AuthenticationServices/ASPasskeyCredentialIdentity.h' file not found
  cargo:warning=    6 | #import <AuthenticationServices/ASPasskeyCredentialIdentity.h>
  cargo:warning=      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=src/native/autofill/commands/sync.m:6:9: note: did not find header 'ASPasskeyCredentialIdentity.h' in framework 'AuthenticationServices' (loaded from '/nix/sto>
  cargo:warning=1 error generated.

  --- stderr


  error occurred in cc-rs: Command env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL="C" "clang" "-O0" "-ffunction-sections" "-fdata-sections" "-fPIC" "-gdwarf-2" "-fno-omit-frame-poin>


warning: build failed, waiting for other jobs to finish...
(node:68823) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `node --trace-deprecation ...` to show where the warning was created)
Internal Error: Command failed: cargo build
    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at checkExecSyncError (node:child_process:882:11)
    at Object.execSync (node:child_process:954:15)
    at BuildCommand.<anonymous> (/nix/store/vzjfcjm9hx3w7qpys4sqb4jz5q6zfcq7-napi-rs-cli-2.17.0/lib/napi-rs-cli/index.js:11555:30)
    at Generator.next (<anonymous>)
    at /nix/store/vzjfcjm9hx3w7qpys4sqb4jz5q6zfcq7-napi-rs-cli-2.17.0/lib/napi-rs-cli/index.js:3552:69
    at new Promise (<anonymous>)
    at __awaiter$1 (/nix/store/vzjfcjm9hx3w7qpys4sqb4jz5q6zfcq7-napi-rs-cli-2.17.0/lib/napi-rs-cli/index.js:3548:10)
    at BuildCommand.execute (/nix/store/vzjfcjm9hx3w7qpys4sqb4jz5q6zfcq7-napi-rs-cli-2.17.0/lib/napi-rs-cli/index.js:11325:16)
```

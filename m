From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Sat, 17 May 2025 01:54:53 +0000
Message-ID: <387308.c2887954898@nixpkgs.nixlore.dev>
In-Reply-To: <387308@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#issuecomment-2887954898
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure on aarch64-darwin after removing valgrind:
```
   Compiling test_syntax v0.0.1 (/private/tmp/nix-build-roc-0-alpha3.drv-0/source/crates/compiler/test_syntax)
error: failed to run custom build command for `roc_bitcode_bc v0.0.1 (/private/tmp/nix-build-roc-0-alpha3.drv-0/source/crates/compiler/builtins/bitcode/bc)`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-roc-0-alpha3.drv-0/source/target/release/build/roc_bitcode_bc-c38b13705d847eb5/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  Compiling host ir to: /private/tmp/nix-build-roc-0-alpha3.drv-0/source/crates/compiler/builtins/bitcode/bc/../zig-out/builtins-host.ll
  Compiling 64-bit bitcode to: /private/tmp/nix-build-roc-0-alpha3.drv-0/source/crates/compiler/builtins/bitcode/bc/../zig-out/builtins-host.bc

  --- stderr
  An internal compiler expectation was broken.
  This is definitely a compiler bug.
  Please file an issue here: <https://github.com/roc-lang/roc/issues/new/choose>
  zig build ir -Drelease=true failed with:

    error: the following build command crashed:
  /private/tmp/nix-build-roc-0-alpha3.drv-0/source/crates/compiler/builtins/bitcode/.zig-cache/o/1123be7415387bda4b58e6b0df919c1d/build /nix/store/pjabnfvndmiqckgsw855xqw06vcagmkk-zig-0.13.0/bin/zig /private/tmp/nix-build-roc-0-alpha3.drv-0/source/crates/compiler/builtins/bitcode /private/tmp/nix-build-roc-0-alpha3.drv-0/source/crates/compiler/builtins/bitcode/.zig-cache /private/tmp/nix-build-roc-0-alpha3.drv-0/.tmpzsE88v --seed 0xfe600e80 -Z0bfa589d9f375c0b ir -Drelease=true


  Location: crates/compiler/builtins/bitcode/bc/build.rs:115:21
warning: build failed, waiting for other jobs to finish...
warning: `roc_gen_dev` (lib) generated 2 warnings
```

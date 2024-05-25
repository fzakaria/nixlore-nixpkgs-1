From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmtime: fix build on aarch64
Date: Sat, 25 May 2024 08:40:21 +0000
Message-ID: <314409.rc1614469390@nixpkgs.nixlore.dev>
In-Reply-To: <314409.rc1614422587@nixpkgs.nixlore.dev>
References: <314409@nixpkgs.nixlore.dev> <314409.rc1614422587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314409#discussion_r1614469390
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
> @@ -21,11 +21,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  doCheck = with stdenv.buildPlatform; (isx86_64 -> sse3Support && ssse3Support && sse4_1Support);
> -  cargoTestFlags = ["--package" "wasmtime-runtime"];
> +  # rustfmt is brought into scope to fix the following
> +  #   warning: cranelift-codegen@0.108.0:
> +  #   Failed to run `rustfmt` on ISLE-generated code: Os
> +  #   { code: 2, kind: NotFound, message: "No such file or directory" }
> +  nativeBuildInputs = [ rustfmt ];
> +

When I build https://github.com/basvandijk/nixpkgs/commit/731e23be27db152d015b51973b325b657efc7aba I get the following error when building the tests on aarch64-darwin:
```
$ nix-build -A wasmtime
...
buildPhase completed in 1 minutes 41 seconds
Running phase: checkPhase
Executing cargoCheckHook
++ cargo test -j 10 --profile release --target aarch64-apple-darwin --frozen -- --test-threads=10
...
      Finished release [optimized] target(s) in 14.77s
  running: env -u CARGO_ENCODED_RUSTFLAGS CARGO_TARGET_DIR="/private/tmp/nix-build-wasmtime-21.0.0.drv-3/source/target/aarch64-apple-darwin/release/build/test-programs-artifacts-2bb492d5129f5bc1/out" RUSTFLAGS="" "cargo" "build" "--release" "--package=wasi-preview1-component-adapter" "--target=wasm32-unknown-unknown" "--no-default-features" "--features=command"
     Compiling wasi-preview1-component-adapter v21.0.0 (/private/tmp/nix-build-wasmtime-21.0.0.drv-3/source/crates/wasi-preview1-component-adapter)
      Finished release [optimized] target(s) in 2.91s
  running: env -u CARGO_ENCODED_RUSTFLAGS CARGO_TARGET_DIR="/private/tmp/nix-build-wasmtime-21.0.0.drv-3/source/target/aarch64-apple-darwin/release/build/test-programs-artifacts-2bb492d5129f5bc1/out" RUSTFLAGS="" "cargo" "build" "--release" "--package=wasi-preview1-component-adapter" "--target=wasm32-unknown-unknown" "--no-default-features" "--features=proxy"
     Compiling wasi-preview1-component-adapter v21.0.0 (/private/tmp/nix-build-wasmtime-21.0.0.drv-3/source/crates/wasi-preview1-component-adapter)
      Finished release [optimized] target(s) in 1.62s
  running: env -u CARGO_ENCODED_RUSTFLAGS CARGO_PROFILE_DEV_DEBUG="1" CARGO_TARGET_DIR="/private/tmp/nix-build-wasmtime-21.0.0.drv-3/source/target/aarch64-apple-darwin/release/build/test-programs-artifacts-2bb492d5129f5bc1/out" RUSTFLAGS="" "cargo" "build" "--target=wasm32-wasi" "--package=test-programs"
...
 error[E0463]: can't find crate for `core`
    |
    = note: the `wasm32-wasi` target may not be installed
    = help: consider downloading the target with `rustup target add wasm32-wasi`

  error[E0463]: can't find crate for `compiler_builtins`

  For more information about this error, try `rustc --explain E0463`.
  error: could not compile `tinyvec_macros` (lib) due to 2 previous errors
  warning: build failed, waiting for other jobs to finish...
  error[E0463]: can't find crate for `core`
    --> /private/tmp/nix-build-wasmtime-21.0.0.drv-3/wasmtime-21.0.0-vendor.tar.gz/typenum/src/bit.rs:13:5
     |
  13 | use core::ops::{BitAnd, BitOr, BitXor, Not};
     |     ^^^^ can't find crate
     |
     = note: the `wasm32-wasi` target may not be installed
     = help: consider downloading the target with `rustup target add wasm32-wasi`

  error[E0463]: can't find crate for `core`
    --> /private/tmp/nix-build-wasmtime-21.0.0.drv-3/wasmtime-21.0.0-vendor.tar.gz/typenum/src/int.rs:37:5
     |
  37 | use core::ops::{Add, Div, Mul, Neg, Rem, Sub};
     |     ^^^^ can't find crate
     |
     = note: the `wasm32-wasi` target may not be installed
     = help: consider downloading the target with `rustup target add wasm32-wasi`
...
```
and many more compile errors after that.

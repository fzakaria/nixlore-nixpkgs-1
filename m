From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfx: init at 0.27.0
Date: Wed, 11 Jun 2025 01:10:56 +0000
Message-ID: <415275.c2960931521@nixpkgs.nixlore.dev>
In-Reply-To: <415275@nixpkgs.nixlore.dev>
References: <415275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415275#issuecomment-2960931521
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds, except for aarch64-linux. They have a build.rs which only allows the following platforms:
- `x86_64-linux`
- `x86_64-darwin`
- `x86_64-windows`
- `aarch64-darwin`

Source: https://github.com/dfinity/sdk/blob/ae2558460777fba7b8d1fd6b499799ebc611283a/src/dfx/assets/build.rs#L98

I don't know wether or not this has a convenient way to set it, other than maybe just `badPlatforms = [ "aarch64-linux" ]`

Edit: wait no it doesn't build. Did you turn off the sandbox?

## `nixpkgs-review` result for [#415275](https://github.com/NixOS/nixpkgs/pull/415275)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415275`

Logs: https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/15564501658

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dfx

---

Error logs: `x86_64-linux`

dfx
<pre>  cargo:rerun-if-env-changed=DFX_ASSETS
  cargo:rerun-if-changed=/build/source/src/dfx/assets/dfx-asset-sources.json
  cargo:rerun-if-changed=/build/source/src/dfx/assets/prepare_assets.rs
  cargo:rerun-if-changed=/build/source/src/dfx/assets/build.rs
  cargo:rerun-if-changed=/build/source/src/distributed/assetstorage.did
  cargo:rerun-if-changed=/build/source/src/distributed/assetstorage.wasm.gz
  cargo:rerun-if-changed=/build/source/src/distributed/ui.did
  cargo:rerun-if-changed=/build/source/src/distributed/ui.wasm
  cargo:rerun-if-changed=/build/source/src/distributed/wallet.did
  cargo:rerun-if-changed=/build/source/src/distributed/wallet.wasm.gz

  --- stderr

  thread 'tokio-runtime-worker' panicked at src/dfx/assets/prepare_assets.rs:161:6:
  called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Request, url: "https://github.com/dfinity/motoko/releases/download/0.14.8/motoko-base-library.tar.gz", source: hyper_util::client::legacy::Error(Connect, ConnectError("dns error", Custom { kind: Uncategorized, error: "failed to lookup address information: Temporary failure in name resolution" })) }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

  thread 'main' panicked at src/dfx/assets/prepare_assets.rs:99:62:
  called `Result::unwrap()` on an `Err` value: JoinError::Panic(Id(6), "called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Request, url: \"https://github.com/dfinity/motoko/releases/download/0.14.8/motoko-base-library.tar.gz\", source: hyper_util::client::legacy::Error(Connect, ConnectError(\"dns error\", Custom { kind: Uncategorized, error: \"failed to lookup address information: Temporary failure in name resolution\" })) }", ...)
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- dfx

---

Error logs: `aarch64-linux`

dfx
<pre>  process didn't exit successfully: `/build/source/target/release/build/dfx-10229fb3b3b0886c/build-script-build` (exit status: 101)
  --- stdout
  cargo:rustc-env=DFX_ASSET_REPLICA_REV=f195ba756bc3bf170a2888699e5e74101fdac6ba
  cargo:rerun-if-env-changed=DFX_ASSETS
  cargo:rerun-if-changed=/build/source/src/dfx/assets/dfx-asset-sources.json
  cargo:rerun-if-changed=/build/source/src/dfx/assets/prepare_assets.rs
  cargo:rerun-if-changed=/build/source/src/dfx/assets/build.rs
  cargo:rerun-if-changed=/build/source/src/distributed/assetstorage.did
  cargo:rerun-if-changed=/build/source/src/distributed/assetstorage.wasm.gz
  cargo:rerun-if-changed=/build/source/src/distributed/ui.did
  cargo:rerun-if-changed=/build/source/src/distributed/ui.wasm
  cargo:rerun-if-changed=/build/source/src/distributed/wallet.did
  cargo:rerun-if-changed=/build/source/src/distributed/wallet.wasm.gz

  --- stderr

  thread 'main' panicked at src/dfx/assets/build.rs:104:27:
  Unsupported OS type aarch64-linux
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dfx

---

Error logs: `aarch64-darwin`

dfx
<pre>  cargo:rustc-env=DFX_ASSET_REPLICA_REV=f195ba756bc3bf170a2888699e5e74101fdac6ba
  cargo:rerun-if-env-changed=DFX_ASSETS
  cargo:rerun-if-changed=/private/tmp/nix-build-dfx-0.27.0.drv-0/source/src/dfx/assets/dfx-asset-sources.json
  cargo:rerun-if-changed=/private/tmp/nix-build-dfx-0.27.0.drv-0/source/src/dfx/assets/prepare_assets.rs
  cargo:rerun-if-changed=/private/tmp/nix-build-dfx-0.27.0.drv-0/source/src/dfx/assets/build.rs
  cargo:rerun-if-changed=/private/tmp/nix-build-dfx-0.27.0.drv-0/source/src/distributed/assetstorage.did
  cargo:rerun-if-changed=/private/tmp/nix-build-dfx-0.27.0.drv-0/source/src/distributed/assetstorage.wasm.gz
  cargo:rerun-if-changed=/private/tmp/nix-build-dfx-0.27.0.drv-0/source/src/distributed/ui.did
  cargo:rerun-if-changed=/private/tmp/nix-build-dfx-0.27.0.drv-0/source/src/distributed/ui.wasm
  cargo:rerun-if-changed=/private/tmp/nix-build-dfx-0.27.0.drv-0/source/src/distributed/wallet.did
  cargo:rerun-if-changed=/private/tmp/nix-build-dfx-0.27.0.drv-0/source/src/distributed/wallet.wasm.gz

  --- stderr

  thread 'tokio-runtime-worker' panicked at src/dfx/assets/prepare_assets.rs:161:6:
  called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Request, url: "https://github.com/dfinity/bitcoin-canister/releases/download/release%2F2024-08-30/ic-btc-canister.wasm.gz", source: hyper_util::client::legacy::Error(Connect, ConnectError("dns error", Custom { kind: Uncategorized, error: "failed to lookup address information: nodename nor servname provided, or not known" })) }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

  thread 'main' panicked at src/dfx/assets/prepare_assets.rs:99:62:
  called `Result::unwrap()` on an `Err` value: JoinError::Panic(Id(8), "called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Request, url: \"https://github.com/dfinity/bitcoin-canister/releases/download/release%2F2024-08-30/ic-btc-canister.wasm.gz\", source: hyper_util::client::legacy::Error(Connect, ConnectError(\"dns error\", Custom { kind: Uncategorized, error: \"failed to lookup address information: nodename nor servname provided, or not known\" })) }", ...)</pre>

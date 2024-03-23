From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 1.6.2 -> 1.7.1
Date: Sat, 23 Mar 2024 12:07:23 +0000
Message-ID: <296653.rc1536622762@nixpkgs.nixlore.dev>
In-Reply-To: <296653.rc1527571665@nixpkgs.nixlore.dev>
References: <296653@nixpkgs.nixlore.dev> <296653.rc1527571665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296653#discussion_r1536622762
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix

I've just tried this and got

```
Caused by:
meilisearch>   process didn't exit successfully: `/build/source/target/release/build/can
dle-kernels-3b9b742630013187/build-script-build` (exit status: 101)
meilisearch>   --- stdout
meilisearch>   cargo:rerun-if-changed=build.rs
meilisearch>   cargo:rustc-env=CUDA_INCLUDE_DIR=/nix/store/h3jh9jkj492ahl4ryj7gjkgq7n67y
gjd-meilisearch-cuda-env/include
meilisearch>   cargo:rerun-if-changed=src/
meilisearch>   cargo:rerun-if-env-changed=CUDA_COMPUTE_CAP
meilisearch>   cargo:rustc-env=CUDA_COMPUTE_CAP=6.0
meilisearch>
meilisearch>   --- stderr
meilisearch>   thread 'main' panicked at /build/cargo-vendor-dir/candle-kernels-0.3.1/bu
ild.rs:106:41:
meilisearch>   Could not get Cuda compute cap: Could not parse code
meilisearch>
meilisearch>   Caused by:
meilisearch>       invalid digit found in string
meilisearch>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

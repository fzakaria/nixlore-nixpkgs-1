From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 1.6.2 -> 1.7.1
Date: Sat, 23 Mar 2024 18:05:05 +0000
Message-ID: <296653.rc1536670923@nixpkgs.nixlore.dev>
In-Reply-To: <296653.rc1527571665@nixpkgs.nixlore.dev>
References: <296653@nixpkgs.nixlore.dev> <296653.rc1527571665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296653#discussion_r1536670923
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix

the dropdot is working better
I'm still getting an error
```
 error: failed to run custom build command for `candle-kernels v0.3.1 (https://github.com/huggingface/candle.git#5270224f)`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/target/release/build/candle-kernels-3b9b742630013187/build-script-build` (exit status: 101)
       >   --- stdout
       >   cargo:rerun-if-changed=build.rs
       >   cargo:rustc-env=CUDA_INCLUDE_DIR=/nix/store/h3jh9jkj492ahl4ryj7gjkgq7n67ygjd-meilisearch-cuda-env/include
       >   cargo:rerun-if-changed=src/
       >   cargo:rerun-if-env-changed=CUDA_COMPUTE_CAP
       >   cargo:rustc-env=CUDA_COMPUTE_CAP=60
       >
       >   --- stderr
       >   thread 'main' panicked at /build/cargo-vendor-dir/candle-kernels-0.3.1/build.rs:211:18:
       >   `nvcc` failed. Ensure that you have CUDA installed and that `nvcc` is in your PATH.: Os { code: 2, kind: NotFound, message: "No such file or directory" }
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
```
but I see that the dependency is quite old, I'm going to give it another go on the next meilisearch update.

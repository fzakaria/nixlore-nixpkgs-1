From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.153.6 -> 0.154.1
Date: Wed, 25 Sep 2024 21:48:07 +0000
Message-ID: <344362.c2375322962@nixpkgs.nixlore.dev>
In-Reply-To: <344362@nixpkgs.nixlore.dev>
References: <344362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344362#issuecomment-2375322962
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need `cmake` in `nativeBuildInputs` now.

```
$ nix build github:GaetanLepage/nixpkgs/zed#zed-editor
error: builder for '/nix/store/gdqdkwvy9rjscfr4rib0rpnrx94zafmm-zed-editor-0.154.1.drv' failed with exit code 101;
       last 25 log lines:
       >    Compiling serde_json_lenient v0.2.1
       >    Compiling tree-sitter-json v0.23.0
       >    Compiling wasmtime-c-api-macros v24.0.0
       >    Compiling spin v0.5.2
       >    Compiling rustls v0.20.9
       >    Compiling pem-rfc7468 v0.7.0
       >    Compiling untrusted v0.7.1
       >    Compiling zstd-safe v5.0.2+zstd.1.5.2
       >    Compiling data-encoding v2.6.0
       >    Compiling palette v0.7.6
       >    Compiling by_address v1.2.1
       > error: failed to run custom build command for `wasmtime-c-api-impl v24.0.0`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/target/release/build/wasmtime-c-api-impl-df8f3b445655ca4e/build-script-build` (exit status: 101)
       >   --- stdout
       >   cargo:rerun-if-changed=cmake/features.cmake
       >   cargo:rerun-if-changed=cmake/install-headers.cmake
       >   cargo:rerun-if-changed=include
       >
       >   --- stderr
       >   thread 'main' panicked at /build/cargo-vendor-dir/wasmtime-c-api-impl-24.0.0/build.rs:41:33:
       >   failed to spawn `cmake`: Os { code: 2, kind: NotFound, message: "No such file or directory" }
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/gdqdkwvy9rjscfr4rib0rpnrx94zafmm-zed-editor-0.154.1.drv'.
```

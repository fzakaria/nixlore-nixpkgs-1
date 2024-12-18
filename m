From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.165.4 -> 0.166.1
Date: Wed, 18 Dec 2024 23:38:59 +0000
Message-ID: <366365.c2552468812@nixpkgs.nixlore.dev>
In-Reply-To: <366365@nixpkgs.nixlore.dev>
References: <366365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366365#issuecomment-2552468812
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on linux too:
```
error: failed to run custom build command for `webrtc-sys v0.3.5 (https://github.com/zed-industries/rust-sdks?rev=799f10133d93ba2a88642cd480d01ec4da53408c#799f1013)`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/webrtc-sys-091b330ae11dd50f/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=LK_DEBUG_WEBRTC
  cargo:rerun-if-env-changed=LK_CUSTOM_WEBRTC
  cargo:CXXBRIDGE_PREFIX=webrtc-sys
  cargo:CXXBRIDGE_DIR0=/build/source/target/aarch64-unknown-linux-gnu/release/build/webrtc-sys-57ce24bac8ee323e/out/cxxbridge/include
  cargo:CXXBRIDGE_DIR1=/build/source/target/aarch64-unknown-linux-gnu/release/build/webrtc-sys-57ce24bac8ee323e/out/cxxbridge/crate

  --- stderr

  CXX include path:
    /build/source/target/aarch64-unknown-linux-gnu/release/build/webrtc-sys-57ce24bac8ee323e/out/cxxbridge/include
    /build/source/target/aarch64-unknown-linux-gnu/release/build/webrtc-sys-57ce24bac8ee323e/out/cxxbridge/crate
  thread 'main' panicked at /build/zed-editor-0.166.1-vendor/webrtc-sys-0.3.5/build.rs:85:45:
  called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Builder, source: Os { code: 2, kind: NotFound, message: "No such file or directory" } }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```

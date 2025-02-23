From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screen-pipe: 0.1.48 -> 0.2.58
Date: Sun, 23 Feb 2025 21:58:20 +0000
Message-ID: <384611.c2677136952@nixpkgs.nixlore.dev>
In-Reply-To: <384611@nixpkgs.nixlore.dev>
References: <384611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384611#issuecomment-2677136952
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build on Darwin I'm afraid:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 384611`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- screen-pipe

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- screen-pipe

Log:
```
error: failed to run custom build command for `cidre v0.4.0 (https://github.com/yury/cidre.git?rev=f05c428#f05c4288)`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-screen-pipe-0.2.58.drv-0/source/target/release/build/cidre-d809aa97052c7ea5/build-script-build` (exit status: 101)
  --- stdout
  cargo:rustc-link-lib=clang_rt.osx
  cargo:rustc-link-search=/nix/store/kkli1gw5bwp1r0b6d3kiaj51qh7242xb-clang-wrapper-19.1.7/resource-root/lib/darwin
  cargo:rustc-link-search=framework=/System/Library/PrivateFrameworks
  cargo:rustc-link-search=framework=/Library/Apple/System/Library/PrivateFrameworks

  --- stderr
  thread 'main' panicked at /private/tmp/nix-build-screen-pipe-0.2.58.drv-0/screen-pipe-0.2.58-vendor/cidre-0.4.0/build.rs:131:14:
  called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```

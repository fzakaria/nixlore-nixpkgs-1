From: "tqwewe" <tqwewe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Mon, 04 Mar 2024 12:57:33 +0000
Message-ID: <284010.c1976526616@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1976526616
X-GitHub-Login: tqwewe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on MacOS (Intel) with Nix, and I got the following error when trying to build Zed using this pkg:
```
error: failed to run custom build command for `media v0.1.0 (/private/tmp/nix-build-zed-0.124.8.drv-0/source/crates/media)`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-zed-0.124.8.drv-0/source/target/release/build/media-3732038783e2f>
  ---
  thread 'main' panicked at /private/tmp/nix-build-zed-0.124.8.drv-0/cargo-vendor-dir/bindgen-0.65.1/ir/ty.rs:1074:22:
  Not able to resolve array element?: Continue
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

I saw above about adding `CoreMedia`, but I checked and it seems to be already added, so I'm not sure why I'm getting this error.

This file is where the error originates from: https://github.com/zed-industries/zed/blob/main/crates/media/build.rs

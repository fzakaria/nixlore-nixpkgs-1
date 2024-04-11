From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.129.2 -> 0.130.6
Date: Thu, 11 Apr 2024 00:37:07 +0000
Message-ID: <303233.c2048650618@nixpkgs.nixlore.dev>
In-Reply-To: <303233@nixpkgs.nixlore.dev>
References: <303233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303233#issuecomment-2048650618
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review` fail on `darwin` when using the nix-community darwin builder:
> 
> ```
> sandbox-exec: pattern serialization length 71524 exceeds maximum (65535)
> ```
> 
> Could someone owning a mac check if this new version builds fine please ?

on it :)

Edit:

```
error: failed to run custom build command for `live_kit_client v0.1.0 (/private/tmp/nix-build-zed-0.130.5.drv-0/source/crates/live_kit_client)`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-zed-0.130.5.drv-0/source/target/release/build/live_kit_client-2bd9642389c89a37/build-script-build` (exit status: 101)
  --- stderr
  thread 'main' panicked at crates/live_kit_client/build.rs:130:10:
  called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

Edit 2: This error is also the case for the already merged nixpkgs version of zed. There are no cached darwin binaries for it and letting it try to build it from source results in the above error. I'll have a look tomorrow into which path is missing here.

Edit 3: It's because of [LiveKitBridge](https://github.com/zed-industries/zed/tree/v0.130.5/crates/live_kit_client/LiveKitBridge), a Swift package inside Zed. It's disabled on Linux, but enabled on macOS. So two options: disable it on macOS too, or see how we can incorporate `swiftpm2nix` here. `build.rs` needs direct access to `swift` for compiling LiveKitBridge.

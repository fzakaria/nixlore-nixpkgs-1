From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.6.0 -> 0.6.2
Date: Mon, 27 Jan 2025 23:27:23 +0000
Message-ID: <375874.c2617124718@nixpkgs.nixlore.dev>
In-Reply-To: <375874@nixpkgs.nixlore.dev>
References: <375874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375874#issuecomment-2617124718
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't appear to be a Nix specific issue.

I can recreate the issue by building one of the examples in the Dioxus repo.

```bash
cargo run --package dioxus-cli --features no-downloads,optimizations -- build --example hello_world --platform web --release  
```

Changing [this line](https://github.com/DioxusLabs/dioxus/blob/v0.6.2/packages/cli/src/build/bundle.rs#L337) seems to fix the issue.

```diff
// Only run wasm-opt if the feature is enabled
// Wasm-opt has an expensive build script that makes it annoying to keep enabled for iterative dev
// We put it behind the "wasm-opt" feature flag so that it can be disabled when iterating on the cli
- self.run_wasm_opt(&self.build.exe_dir())?;
+ self.run_wasm_opt(&self.build.wasm_bindgen_out_dir())?;
```

```bash
   1.446s  INFO Running optimization with wasm-opt...
   8.776s  INFO Copying asset (0/2): /home/cmullan/workspace/dioxus/target/dx/hello_world/release/web/public/wasm-bindgen/hello_world.js
   8.776s  INFO Copying asset (1/2): /home/cmullan/workspace/dioxus/target/dx/hello_world/release/web/public/wasm-bindgen/hello_world_bg.wasm
  14.343s  INFO Build completed successfully! 🚀 path="/home/cmullan/workspace/dioxus/target/dx/hello_world/release/web/public"
  ```

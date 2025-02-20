From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc: add wasm32v1-none target
Date: Thu, 20 Feb 2025 22:04:24 +0000
Message-ID: <383765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383765
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust 1.84 includes a new target wasm32v1-none (https://doc.rust-lang.org/beta/rustc/platform-support/wasm32v1-none.html). This target could be used by some of the packages that are currently targeting `wasm32-unknown-unknown`, namely polkadot which I maintain (https://github.com/paritytech/polkadot-sdk/pull/7008). I added the target to rustc by adding `wasm32v1-none` [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/rust/rustc.nix#L164). Unfortunately this did not work since the rustc build system will by default try to build docs for all targets, including docs for std which will fail for `wasm32v1-none` since it's a no-std target. To workaround this I tried building rustc with `--disable-docs` which worked and the `wasm32v1-none` worked correctly to build polkadot. Not sure how to tune the rustc build to only build docs for std targets.

cc @alyssais

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383765

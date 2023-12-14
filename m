From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustCrate: do not forcibly disable rustc parallelism
Date: Thu, 14 Dec 2023 03:39:30 +0000
Message-ID: <274135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274135
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our `buildRustCrate` currently cripples all parallelism, unlike our `buildRustPackage`.  We should not do this.

Our `buildRustCrate` for sets `codegen-units` to `1` if unspecified.  The `codegen-units` option controls the amount of process-level parallelism that LLVM employs during the build.

The [default is supposed to be 16](https://doc.rust-lang.org/rustc/codegen-options/index.html#codegen-units), but we should simply leave the option unspecified in order to track any future changes to the default.  By forcing this to `1` we are disabling all intra-derivation  parallelism.  This makes `buildRustCrate` and `crate2nix` much  slower than `cargo`, for no good reason.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/274135
base-commit: b1fa2b763ee903ec78247ab5961c5d72195fdd85

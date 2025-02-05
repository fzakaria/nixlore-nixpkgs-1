From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust-platform: allow overriding whether `cc` or `ld` is used as linker by `buildRustPackage`
Date: Wed, 05 Feb 2025 18:08:10 +0000
Message-ID: <379666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379666
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into a specific problem where a Rust build in its `build.rs` injects specific flags (https://github.com/seL4/rust-sel4/blob/5b9ebfd0a3a9805f28cc9222cd558e8d56a3919d/crates/sel4-kernel-loader/build.rs#L106-L119) only suitable directly to `ld`. `cc`/`gcc` do not understand these linker flags.

What would really help would be overriding `CARGO_TARGET_..._LINKER` to use `{stdenv.cc.targetPrefix}ld`, however, that is not easily possible via environment variables (as the direct respective setting [is set directly in the `cargo build` call](https://github.com/NixOS/nixpkgs/blob/2ee381841c1b4d72a826fb703579456f35b094f0/pkgs/build-support/rust/hooks/cargo-build-hook.sh#L41) ).

The substitution for `setEnv` in https://github.com/NixOS/nixpkgs/blob/2ee381841c1b4d72a826fb703579456f35b094f0/pkgs/build-support/rust/hooks/cargo-build-hook.sh#L41 comes from `rust.envVars`, [which does not provide an obvious mechanism to actually override the value that drives the linker `ccForBuild`](https://github.com/NixOS/nixpkgs/blob/2ee381841c1b4d72a826fb703579456f35b094f0/pkgs/build-support/rust/lib/default.nix#L15-L82).

In short, I could not find any way to have a different linker used except for overriding `buildPhase` (and reverse engineering all the other trickery that the Rust buildPhase has), which seems a bit excessive for something that would normally just require setting one environment variable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379666

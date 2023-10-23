From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeRustPlatform prevents cargo*Hook from being spliced
Date: Mon, 23 Oct 2023 20:25:52 +0000
Message-ID: <263019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263019
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

splice.nix walks the packageset attribute tree, but it can't see through invocations of `makeRustPlatform` (unless they get `inherit`ed into the top-level packageset).

To see that this is true, move `cargoSetupHook` from `nativeBuildInputs` to `buildInputs` in `build-rust-package/default.nix` and run `nix-diff` on something like `pkgsMusl.fd`.  You'll see that the derivation moves from `buildInputs` to `nativeBuildInputs`, but the script is exactly the same, in spite of the fact that `cargoSetupHook` writes `stdenv.{build,host,target}Platform` into its output!

The fact that our rust hooks are unspliced has a few consequences which we will simply need to keep in mind until this gets fixed (likely by eliminating `rustPlatform`):

1. Unlike all other hooks, the hooks in `rust/hooks/default.nix` are NOT phase-shifted back one phase.  So the changes in https://github.com/NixOS/nixpkgs/pull/260068 are correct, but as soon as we fix the unspliced hooks, we must undo those changes.
2. A lot of `rust.lib.envVars` appears unnecessary, because of the lack of splicing.  e.g. https://github.com/NixOS/nixpkgs/pull/260167

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263019

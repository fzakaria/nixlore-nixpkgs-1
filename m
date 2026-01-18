From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: add opt-in argument to include `rust-src` component in `pkgs.rustc`
Date: Sun, 18 Jan 2026 14:42:29 +0000
Message-ID: <393680.c3765366487@nixpkgs.nixlore.dev>
In-Reply-To: <393680@nixpkgs.nixlore.dev>
References: <393680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393680#issuecomment-3765366487
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get pretty far with this pattern (for a no_std ESP32C project requiring build-std), which I spied in [another package that needed a wasm build](https://github.com/NixOS/nixpkgs/blob/fb5a4b26401829d68c83e0e92b221f1b4447e4cc/pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix#L35).
```rust
let
  sysroot = pkgs.symlinkJoin {
    name = "rustc_unwrapped_with_libsrc";
    paths = [
      pkgs.buildPackages.rustc.unwrapped
    ];
    postBuild = ''
      mkdir -p $out/lib/rustlib/src/rust
      ln -s ${pkgs.rustPlatform.rustLibSrc} $out/lib/rustlib/src/rust/library
    '';
  };
  rustcWithLibSrc = pkgs.buildPackages.rustc.override { inherit sysroot; };
  buildRustPackage = pkgs.rustPlatform.buildRustPackage.override {
    rustc = rustcWithLibSrc;
    cargo = pkgs.buildPackages.cargo.override { rustc = rustcWithLibSrc; };
  };
in
buildRustPackage { ... }
```
Unfortunately I eventually run into [this issue](https://github.com/oxalica/rust-overlay/issues/245) where it needs two conflicting versions of `wasm` (even though mine isn't a wasm project -- just required for build-std).

My WIP: <https://github.com/n8henrie/esp32c3-rust-mqtt/tree/build-without-oxalica>

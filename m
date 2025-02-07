From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Fri, 07 Feb 2025 13:52:45 +0000
Message-ID: <377863.c2643006211@nixpkgs.nixlore.dev>
In-Reply-To: <377863@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#issuecomment-2643006211
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thunderbird fails to compile with:

```
[1m[32m   Compiling[0m rust_decimal v1.28.1
[1m[32m   Compiling[0m unicode-xid v0.2.4
[1m[32m   Compiling[0m icu_locid_transform_data v1.4.0
[1m[32m   Compiling[0m async-trait v0.1.68
[1m[32m   Compiling[0m icu_locid_transform v1.4.0
[1m[31merror[0m[1m:[0m could not compile `uniffi_bindgen` (lib)

Caused by:
  process didn't exit successfully: `/nix/store/7fzvh652h1j6qd0vamwamrzr8anvss8h-rustc-wrapper-1.84.0/bin/rustc --crate-name uniffi_bindgen --edition=2021 /private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/comm/third_party/rust/uniffi_bindgen/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=2 -C embed-bitcode=no --check-cfg 'cfg(docsrs)' --check-cfg 'cfg(feature, values("clap"))' -C metadata=e294d49c845b78c5 -C extra-filename=-e294d49c845b78c5 --out-dir /private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps --target aarch64-apple-darwin -C linker=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/build/cargo-linker -C strip=debuginfo -L dependency=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps -L dependency=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/release/deps --extern anyhow=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libanyhow-34a418f62ac81df7.rmeta --extern askama=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libaskama-a00cd7823469559b.rmeta --extern camino=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libcamino-0ed9401af6dc93fc.rmeta --extern cargo_metadata=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libcargo_metadata-cd52e061601586a6.rmeta --extern fs_err=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libfs_err-c838615ca489b772.rmeta --extern glob=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libglob-ef219351cfd9cadd.rmeta --extern goblin=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libgoblin-c94f2924c457084b.rmeta --extern heck=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libheck-5449faf5e712af25.rmeta --extern once_cell=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libonce_cell-3b805377bd592ff6.rmeta --extern paste=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/release/deps/libpaste-78e717513fb75fbc.dylib --extern serde=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libserde-5f398c21cb0f5f80.rmeta --extern textwrap=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libtextwrap-93e04db987f09c01.rmeta --extern toml=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libtoml-13c659e93e62bec7.rmeta --extern uniffi_meta=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libuniffi_meta-47ba903680aa74f8.rmeta --extern uniffi_testing=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libuniffi_testing-c2b6e6a9b6b6ade9.rmeta --extern uniffi_udl=/private/tmp/nix-build-thunderbird-unwrapped-128.6.1esr.drv-0/thunderbird-128.6.1/objdir/aarch64-apple-darwin/release/deps/libuniffi_udl-413f87398843c49f.rmeta --cap-lints allow -C debuginfo=2 -C force-frame-pointers=yes --cap-lints warn -Cembed-bitcode=yes -C codegen-units=1` (signal: 11, SIGSEGV: invalid memory reference)
[1m[33mwarning[0m[1m:[0m build failed, waiting for other jobs to finish...

```

Need to check if this happens without this patch.

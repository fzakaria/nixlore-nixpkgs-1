From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wastebin: fix build on darwin
Date: Sun, 30 Jun 2024 12:44:09 +0000
Message-ID: <323545.c2198550873@nixpkgs.nixlore.dev>
In-Reply-To: <323545@nixpkgs.nixlore.dev>
References: <323545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323545#issuecomment-2198550873
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 323545` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> >
> >   1 package failed to build:
> >
> >     * wastebin
>
> Can you share logs?

Sure, here you go:
```
[nix-shell:~/.cache/nixpkgs-review/pr-323545-1]$ nix log /nix/store/qqyzyf5n07slvv4v31mk91vcmmijjkry-wastebin-2.4.3.drv | cat
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/qqyzyf5n07slvv4v31mk91vcmmijjkry-wastebin-2.4.3.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/684dmh8g0q98wba8cfa111dlah3i11gn-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/rdgh4dw4qwbkqis5f1jwjl1djhgp9zcf-wastebin-2.4.3-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-wastebin-2.4.3.drv-0/source/Cargo.lock and /private/tmp/nix-build-wastebin-2.4.3.drv-0/wastebin-2.4.3-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing cargoBuildHook
++ env CC_AARCH64_APPLE_DARWIN=/nix/store/9g8qxz6r8x7g01hkzy739m5j6bawk4d5-clang-wrapper-16.0.6/bin/cc CXX_AARCH64_APPLE_DARWIN=/nix/store/9g8qxz6r8x7g01hkzy739m5j6bawk4d5-clang-wrapper-16.0.6/bin/c++ CARGO_TARGET_AARCH64_APPLE_DARWIN_LINKER=/nix/store/9g8qxz6r8x7g01hkzy739m5j6bawk4d5-clang-wrapper-16.0.6/bin/cc CC_AARCH64_APPLE_DARWIN=/nix/store/9g8qxz6r8x7g01hkzy739m5j6bawk4d5-clang-wrapper-16.0.6/bin/cc CXX_AARCH64_APPLE_DARWIN=/nix/store/9g8qxz6r8x7g01hkzy739m5j6bawk4d5-clang-wrapper-16.0.6/bin/c++ CARGO_TARGET_AARCH64_APPLE_DARWIN_LINKER=/nix/store/9g8qxz6r8x7g01hkzy739m5j6bawk4d5-clang-wrapper-16.0.6/bin/cc CARGO_BUILD_TARGET=aarch64-apple-darwin HOST_CC=/nix/store/9g8qxz6r8x7g01hkzy739m5j6bawk4d5-clang-wrapper-16.0.6/bin/cc HOST_CXX=/nix/store/9g8qxz6r8x7g01hkzy739m5j6bawk4d5-clang-wrapper-16.0.6/bin/c++ cargo build -j 8 --target aarch64-apple-darwin --offline --profile release
warning: `/private/tmp/nix-build-wastebin-2.4.3.drv-0/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
warning: `/private/tmp/nix-build-wastebin-2.4.3.drv-0/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
   Compiling libc v0.2.152
   Compiling version_check v0.9.4
   Compiling cfg-if v1.0.0
   Compiling proc-macro2 v1.0.76
   Compiling unicode-ident v1.0.12
   Compiling once_cell v1.19.0
   Compiling autocfg v1.1.0
   Compiling itoa v1.0.10
   Compiling typenum v1.17.0
   Compiling bytes v1.5.0
   Compiling pin-project-lite v0.2.13
   Compiling smallvec v1.11.2
   Compiling log v0.4.20
   Compiling generic-array v0.14.7
   Compiling ahash v0.8.7
   Compiling zerocopy v0.7.32
   Compiling futures-core v0.3.30
   Compiling fnv v1.0.7
   Compiling lock_api v0.4.11
   Compiling tracing-core v0.1.32
   Compiling serde v1.0.195
   Compiling parking_lot_core v0.9.9
   Compiling allocator-api2 v0.2.16
   Compiling pkg-config v0.3.28
   Compiling hashbrown v0.14.3
   Compiling http v1.0.0
   Compiling quote v1.0.35
   Compiling getrandom v0.2.12
   Compiling jobserver v0.1.27
   Compiling scopeguard v1.2.0
   Compiling syn v2.0.48
   Compiling rand_core v0.6.4
   Compiling futures-task v0.3.30
   Compiling cc v1.0.83
   Compiling crypto-common v0.1.6
   Compiling memchr v2.7.1
   Compiling pin-utils v0.1.0
   Compiling futures-util v0.3.30
   Compiling mio v0.8.10
   Compiling parking_lot v0.12.1
   Compiling signal-hook-registry v1.4.1
   Compiling num_cpus v1.16.0
   Compiling socket2 v0.5.5
   Compiling subtle v2.5.0
   Compiling rustversion v1.0.14
   Compiling http-body v1.0.0
   Compiling unicase v2.7.0
   Compiling percent-encoding v2.3.1
   Compiling equivalent v1.0.1
   Compiling zstd-sys v2.0.9+zstd.1.5.5
   Compiling indexmap v2.1.0
   Compiling block-buffer v0.10.4
   Compiling slab v0.4.9
   Compiling futures-sink v0.3.30
   Compiling digest v0.10.7
   Compiling tower-service v0.3.2
   Compiling base64 v0.21.7
   Compiling tower-layer v0.3.2
   Compiling time-core v0.1.2
   Compiling crc32fast v1.3.2
   Compiling httparse v1.8.0
   Compiling powerfmt v0.2.0
   Compiling async-trait v0.1.77
   Compiling time-macros v0.2.16
   Compiling http-body-util v0.1.0
   Compiling mime_guess v2.0.4
   Compiling cpufeatures v0.2.12
   Compiling axum-core v0.4.3
   Compiling httpdate v1.0.3
   Compiling serde_json v1.0.111
   Compiling minimal-lexical v0.2.1
   Compiling libm v0.2.8
   Compiling ryu v1.0.16
   Compiling mime v0.3.17
   Compiling vcpkg v0.2.15
   Compiling alloc-no-stdlib v2.0.4
   Compiling zstd-safe v7.0.0
   Compiling adler v1.0.2
   Compiling miniz_oxide v0.7.1
   Compiling alloc-stdlib v0.2.2
   Compiling nom v7.1.3
   Compiling libsqlite3-sys v0.27.0
   Compiling form_urlencoded v1.2.1
   Compiling aho-corasick v1.1.2
   Compiling futures-channel v0.3.30
   Compiling num-traits v0.2.17
   Compiling tinyvec_macros v0.1.1
   Compiling ppv-lite86 v0.2.17
   Compiling sync_wrapper v0.1.2
   Compiling regex-syntax v0.8.2
   Compiling rand_chacha v0.3.1
   Compiling serde_derive v1.0.195
   Compiling tracing-attributes v0.1.27
   Compiling tokio-macros v2.2.0
   Compiling pin-project-internal v1.1.3
   Compiling askama_parser v0.2.0
   Compiling tokio v1.35.1
   Compiling regex-automata v0.4.3
   Compiling pin-project v1.1.3
   Compiling tracing v0.1.40
   Compiling tinyvec v1.6.0
   Compiling flate2 v1.0.28
   Compiling brotli-decompressor v2.5.1
   Compiling axum v0.7.4
   Compiling inout v0.1.3
   Compiling cookie v0.18.0
   Compiling safemem v0.3.3
   Compiling tokio-util v0.7.10
   Compiling thiserror v1.0.56
   Compiling zeroize v1.7.0
   Compiling h2 v0.4.1
   Compiling bit-vec v0.6.3
   Compiling bitflags v2.4.1
   Compiling deranged v0.3.11
   Compiling basic-toml v0.1.8
   Compiling serde_urlencoded v0.7.1
   Compiling serde_path_to_error v0.1.15
   Compiling bit-set v0.5.3
   Compiling askama_derive v0.12.4
   Compiling time v0.3.31
   Compiling cipher v0.4.4
   Compiling line-wrap v0.1.1
   Compiling tower v0.4.13
   Compiling brotli v3.4.0
   Compiling regex v1.10.2
   Compiling humansize v2.1.3
   Compiling unicode-normalization v0.1.22
   Compiling zstd v0.13.0
   Compiling thiserror-impl v1.0.56
   Compiling hyper v1.1.0
   Compiling rand v0.8.5
   Compiling sha1 v0.10.6
   Compiling sha2 v0.10.8
   Compiling hyper-util v0.1.2
   Compiling hmac v0.12.1
   Compiling universal-hash v0.5.1
   Compiling quick-xml v0.31.0
   Compiling headers-core v0.3.0
   Compiling hashlink v0.8.4
   Compiling matchit v0.7.3
   Compiling fallible-iterator v0.3.0
   Compiling rusqlite_migration v1.1.0
   Compiling askama_escape v0.10.3
   Compiling constant_time_eq v0.3.0
   Compiling fallible-streaming-iterator v0.1.9
   Compiling lazy_static v1.4.0
   Compiling arrayref v0.3.7
   Compiling arrayvec v0.7.4
   Compiling opaque-debug v0.3.0
   Compiling unicode-bidi v0.3.14
   Compiling overload v0.1.1
   Compiling same-file v1.0.6
   Compiling blake2b_simd v1.0.2
   Compiling walkdir v2.4.0
   Compiling idna v0.5.0
   Compiling async-compression v0.4.5
   Compiling nu-ansi-term v0.46.0
   Compiling poly1305 v0.8.0
   Compiling sharded-slab v0.1.7
   Compiling askama v0.12.1
   Compiling plist v1.6.0
   Compiling headers v0.4.0
   Compiling fancy-regex v0.11.0
   Compiling chacha20 v0.9.1
   Compiling bincode v1.3.3
   Compiling aead v0.5.2
   Compiling tracing-log v0.2.0
   Compiling thread_local v1.1.7
   Compiling bitflags v1.3.2
   Compiling regex-syntax v0.7.5
   Compiling chacha20poly1305 v0.10.1
   Compiling tracing-subscriber v0.3.18
   Compiling askama_axum v0.4.0
   Compiling tower-http v0.5.0
   Compiling url v2.5.0
   Compiling rust-argon2 v2.1.0
   Compiling lru v0.12.1
   Compiling qrcodegen v1.8.0
   Compiling hex v0.4.3
   Compiling syntect v5.1.0
   Compiling axum-extra v0.9.2
   Compiling rusqlite v0.30.0
   Compiling wastebin v2.4.3 (/private/tmp/nix-build-wastebin-2.4.3.drv-0/source)
    Finished `release` profile [optimized] target(s) in 1m 03s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 1 minutes 4 seconds
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: checkPhase
Executing cargoCheckHook
++ cargo test -j 8 --profile release --target aarch64-apple-darwin --offline -- --test-threads=8
warning: `/private/tmp/nix-build-wastebin-2.4.3.drv-0/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
warning: `/private/tmp/nix-build-wastebin-2.4.3.drv-0/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
   Compiling unicode-normalization v0.1.22
   Compiling unicode-bidi v0.3.14
   Compiling http v0.2.11
   Compiling cookie v0.16.2
   Compiling core-foundation-sys v0.8.6
   Compiling system-configuration-sys v0.5.0
   Compiling libsqlite3-sys v0.27.0
   Compiling try-lock v0.2.5
   Compiling matches v0.1.10
   Compiling psl-types v2.0.11
   Compiling core-foundation v0.9.4
   Compiling want v0.3.1
   Compiling encoding_rs v0.8.33
   Compiling idna v0.3.0
   Compiling idna v0.5.0
   Compiling h2 v0.3.23
   Compiling publicsuffix v2.2.3
   Compiling url v2.5.0
   Compiling http-body v0.4.6
   Compiling idna v0.2.3
   Compiling system-configuration v0.5.1
   Compiling ipnet v2.9.0
   Compiling cookie_store v0.16.2
   Compiling hyper v0.14.28
   Compiling reqwest v0.11.23
   Compiling rusqlite v0.30.0
   Compiling rusqlite_migration v1.1.0
   Compiling wastebin v2.4.3 (/private/tmp/nix-build-wastebin-2.4.3.drv-0/source)
    Finished `release` profile [optimized] target(s) in 1m 00s
     Running unittests src/main.rs (target/aarch64-apple-darwin/release/deps/wastebin-17303be19e202673)

running 15 tests
test cache::tests::cache_key ... ok
test id::tests::convert_id_from_string ... ok
test id::tests::convert_u32_to_id_and_back ... ok
test db::tests::delete ... ok
test db::tests::insert ... ok
test routes::tests::insert_via_form ... FAILED
test routes::tests::burn_after_reading_with_encryption ... FAILED
test routes::tests::download ... FAILED
test routes::tests::insert_via_json ... FAILED
test routes::tests::delete_via_link ... FAILED
test routes::tests::burn_after_reading ... FAILED
test routes::tests::unknown_paste ... FAILED
test routes::tests::insert_via_json_encrypted ... FAILED
test crypto::tests::roundtrip ... ok
test db::tests::expired_does_not_exist ... ok

failures:

---- routes::tests::insert_via_form stdout ----
thread 'routes::tests::insert_via_form' panicked at src/test_helpers.rs:29:14:
Could not bind ephemeral socket: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- routes::tests::burn_after_reading_with_encryption stdout ----
thread 'routes::tests::burn_after_reading_with_encryption' panicked at src/test_helpers.rs:29:14:
Could not bind ephemeral socket: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- routes::tests::download stdout ----
thread 'routes::tests::download' panicked at src/test_helpers.rs:29:14:
Could not bind ephemeral socket: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- routes::tests::insert_via_json stdout ----
thread 'routes::tests::insert_via_json' panicked at src/test_helpers.rs:29:14:
Could not bind ephemeral socket: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- routes::tests::delete_via_link stdout ----
thread 'routes::tests::delete_via_link' panicked at src/test_helpers.rs:29:14:
Could not bind ephemeral socket: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- routes::tests::burn_after_reading stdout ----
thread 'routes::tests::burn_after_reading' panicked at src/test_helpers.rs:29:14:
Could not bind ephemeral socket: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- routes::tests::unknown_paste stdout ----
thread 'routes::tests::unknown_paste' panicked at src/test_helpers.rs:29:14:
Could not bind ephemeral socket: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- routes::tests::insert_via_json_encrypted stdout ----
thread 'routes::tests::insert_via_json_encrypted' panicked at src/test_helpers.rs:29:14:
Could not bind ephemeral socket: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }


failures:
    routes::tests::burn_after_reading
    routes::tests::burn_after_reading_with_encryption
    routes::tests::delete_via_link
    routes::tests::download
    routes::tests::insert_via_form
    routes::tests::insert_via_json
    routes::tests::insert_via_json_encrypted
    routes::tests::unknown_paste

test result: FAILED. 7 passed; 8 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.01s

error: test failed, to rerun pass `--bin wastebin`
```

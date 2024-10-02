From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sendme: 0.16.0 -> 0.17.0
Date: Wed, 02 Oct 2024 04:15:35 +0000
Message-ID: <345831.c2387592968@nixpkgs.nixlore.dev>
In-Reply-To: <345831@nixpkgs.nixlore.dev>
References: <345831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345831#issuecomment-2387592968
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  This package failed to build and throw the following error on aarch64-darwin.
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/33a5jjw8zvvivap9964nympnkphj1vn5-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/bada8hrfmk8js4fm3qsiyf9x4yrvihmm-sendme-0.17.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-sendme-0.17.0.drv-0/source/Cargo.lock and /private/tmp/nix-build-sendme-0.17.0.drv-0/sendme-0.17.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
++ env CC_AARCH64_APPLE_DARWIN=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/cc CXX_AARCH64_APPLE_DARWIN=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/c++ CARGO_TARGET_AARCH64_APPLE_DARWIN_LINKER=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/cc CC_AARCH64_APPLE_DARWIN=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/cc CXX_AARCH64_APPLE_DARWIN=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/c++ CARGO_TARGET_AARCH64_APPLE_DARWIN_LINKER=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/cc CARGO_BUILD_TARGET=aarch64-apple-darwin HOST_CC=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/cc HOST_CXX=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/c++ cargo build -j 10 --target aarch64-apple-darwin --offline --profile release
[1m[33mwarning[0m[1m:[0m `/private/tmp/nix-build-sendme-0.17.0.drv-0/.cargo/config` is deprecated in favor of `config.toml`
[1m[36mnote[0m[1m:[0m if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
[1m[33mwarning[0m[1m:[0m `/private/tmp/nix-build-sendme-0.17.0.drv-0/.cargo/config` is deprecated in favor of `config.toml`
[1m[36mnote[0m[1m:[0m if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
[1m[32m   Compiling[0m proc-macro2 v1.0.86
[1m[32m   Compiling[0m unicode-ident v1.0.13
[1m[32m   Compiling[0m libc v0.2.158
[1m[32m   Compiling[0m cfg-if v1.0.0
[1m[32m   Compiling[0m serde v1.0.210
[1m[32m   Compiling[0m autocfg v1.3.0
[1m[32m   Compiling[0m pin-project-lite v0.2.14
[1m[32m   Compiling[0m version_check v0.9.5
[1m[32m   Compiling[0m zeroize v1.8.1
[1m[32m   Compiling[0m scopeguard v1.2.0
[1m[32m   Compiling[0m futures-core v0.3.30
[1m[32m   Compiling[0m memchr v2.7.4
[1m[32m   Compiling[0m typenum v1.17.0
[1m[32m   Compiling[0m subtle v2.6.1
[1m[32m   Compiling[0m once_cell v1.19.0
[1m[32m   Compiling[0m itoa v1.0.11
[1m[32m   Compiling[0m parking_lot_core v0.9.10
[1m[32m   Compiling[0m generic-array v0.14.7
[1m[32m   Compiling[0m lock_api v0.4.12
[1m[32m   Compiling[0m thiserror v1.0.63
[1m[32m   Compiling[0m log v0.4.22
[1m[32m   Compiling[0m slab v0.4.9
[1m[32m   Compiling[0m futures-io v0.3.30
[1m[32m   Compiling[0m futures-sink v0.3.30
[1m[32m   Compiling[0m shlex v1.3.0
[1m[32m   Compiling[0m cc v1.1.19
[1m[32m   Compiling[0m tinyvec_macros v0.1.1
[1m[32m   Compiling[0m tinyvec v1.8.0
[1m[32m   Compiling[0m futures-channel v0.3.30
[1m[32m   Compiling[0m futures-task v0.3.30
[1m[32m   Compiling[0m pin-utils v0.1.0
[1m[32m   Compiling[0m tracing-core v0.1.32
[1m[32m   Compiling[0m byteorder v1.5.0
[1m[32m   Compiling[0m unicode-normalization v0.1.23
[1m[32m   Compiling[0m fnv v1.0.7
[1m[32m   Compiling[0m quote v1.0.37
[1m[32m   Compiling[0m ring v0.17.8
[1m[32m   Compiling[0m syn v2.0.77
[1m[32m   Compiling[0m spin v0.9.8
[1m[32m   Compiling[0m percent-encoding v2.3.1
[1m[32m   Compiling[0m unicode-bidi v0.3.15
[1m[32m   Compiling[0m aho-corasick v1.1.3
[1m[32m   Compiling[0m form_urlencoded v1.2.1
[1m[32m   Compiling[0m idna v0.5.0
[1m[32m   Compiling[0m num-traits v0.2.19
[1m[32m   Compiling[0m getrandom v0.2.15
[1m[32m   Compiling[0m rand_core v0.6.4
[1m[32m   Compiling[0m socket2 v0.5.7
[1m[32m   Compiling[0m signal-hook-registry v1.4.2
[1m[32m   Compiling[0m mio v1.0.2
[1m[32m   Compiling[0m crypto-common v0.1.6
[1m[32m   Compiling[0m block-buffer v0.10.4
[1m[32m   Compiling[0m cpufeatures v0.2.14
[1m[32m   Compiling[0m rustls-pki-types v1.8.0
[1m[32m   Compiling[0m digest v0.10.7
[1m[32m   Compiling[0m regex-syntax v0.8.4
[1m[32m   Compiling[0m untrusted v0.9.0
[1m[32m   Compiling[0m httparse v1.9.4
[1m[32m   Compiling[0m semver v1.0.23
[1m[32m   Compiling[0m num-conv v0.1.0
[1m[32m   Compiling[0m syn v1.0.109
[1m[32m   Compiling[0m time-core v0.1.2
[1m[32m   Compiling[0m rustls v0.23.13
[1m[32m   Compiling[0m core-foundation-sys v0.8.7
[1m[32m   Compiling[0m powerfmt v0.2.0
[1m[32m   Compiling[0m time-macros v0.2.18
[1m[32m   Compiling[0m parking v2.2.1
[1m[32m   Compiling[0m bitflags v2.6.0
[1m[32m   Compiling[0m crossbeam-utils v0.8.20
[1m[32m   Compiling[0m regex-lite v0.1.6
[1m[32m   Compiling[0m inout v0.1.3
[1m[32m   Compiling[0m base64 v0.22.1
[1m[32m   Compiling[0m regex-automata v0.4.7
[1m[32m   Compiling[0m rustc_version v0.4.1
[1m[32m   Compiling[0m ucd-parse v0.1.13
[1m[32m   Compiling[0m lazy_static v1.5.0
[1m[32m   Compiling[0m curve25519-dalek v4.1.3
[1m[32m   Compiling[0m try-lock v0.2.5
[1m[32m   Compiling[0m want v0.3.1
[1m[32m   Compiling[0m cipher v0.4.4
[1m[32m   Compiling[0m num-integer v0.1.46
[1m[32m   Compiling[0m serde_derive v1.0.210
[1m[32m   Compiling[0m thiserror-impl v1.0.63
[1m[32m   Compiling[0m tokio-macros v2.4.0
[1m[32m   Compiling[0m futures-macro v0.3.30
[1m[32m   Compiling[0m zerocopy-derive v0.7.35
[1m[32m   Compiling[0m tracing-attributes v0.1.27
[1m[32m   Compiling[0m regex v1.10.6
[1m[32m   Compiling[0m pin-project-internal v1.1.5
[1m[32m   Compiling[0m precis-tools v0.1.8
[1m[32m   Compiling[0m futures-util v0.3.30
[1m[32m   Compiling[0m zerocopy v0.7.35
[1m[32m   Compiling[0m sha2 v0.10.8
[1m[32m   Compiling[0m tower-service v0.3.3
[1m[32m   Compiling[0m data-encoding v2.6.0
[1m[32m   Compiling[0m heck v0.5.0
[1m[32m   Compiling[0m tracing v0.1.40
[1m[32m   Compiling[0m httpdate v1.0.3
[1m[32m   Compiling[0m pin-project v1.1.5
[1m[32m   Compiling[0m num-bigint v0.4.6
[1m[32m   Compiling[0m core-foundation v0.9.4
[1m[32m   Compiling[0m ppv-lite86 v0.2.20
[1m[32m   Compiling[0m proc-macro-error-attr v0.4.12
[1m[32m   Compiling[0m ucd-trie v0.1.6
[1m[32m   Compiling[0m rand_chacha v0.3.1
[1m[32m   Compiling[0m rand v0.8.5
[1m[32m   Compiling[0m signature v2.2.0
[1m[32m   Compiling[0m hashbrown v0.14.5
[1m[32m   Compiling[0m rustls-webpki v0.102.8
[1m[32m   Compiling[0m minimal-lexical v0.2.1
[1m[32m   Compiling[0m pest v2.7.12
[1m[32m   Compiling[0m nom v7.1.3
[1m[32m   Compiling[0m syn-mid v0.5.4
[1m[32m   Compiling[0m concurrent-queue v2.5.0
[1m[32m   Compiling[0m synstructure v0.13.1
[1m[32m   Compiling[0m sha1 v0.10.6
[1m[32m   Compiling[0m webpki-roots v0.26.5
[1m[32m   Compiling[0m bytes v1.7.1
[1m[32m   Compiling[0m smallvec v1.13.2
[1m[32m   Compiling[0m url v2.5.2
[1m[32m   Compiling[0m deranged v0.3.11
[1m[32m   Compiling[0m http v1.1.0
[1m[32m   Compiling[0m parking_lot v0.12.3
[1m[32m   Compiling[0m http v0.2.12
[1m[32m   Compiling[0m tokio v1.40.0
[1m[32m   Compiling[0m time v0.3.36
[1m[32m   Compiling[0m ed25519 v2.2.3
[1m[32m   Compiling[0m http-body v1.0.1
[1m[32m   Compiling[0m proc-macro-error v0.4.12
[1m[32m   Compiling[0m proc-macro-hack v0.5.20+deprecated
[1m[32m   Compiling[0m equivalent v1.0.1
[1m[32m   Compiling[0m base16ct v0.2.0
[1m[32m   Compiling[0m base64ct v1.6.0
[1m[32m   Compiling[0m tower-layer v0.3.3
[1m[32m   Compiling[0m indexmap v2.5.0
[1m[32m   Compiling[0m pem-rfc7468 v0.7.0
[1m[32m   Compiling[0m pest_meta v2.7.12
[1m[32m   Compiling[0m ed25519-dalek v2.1.1
[1m[32m   Compiling[0m rusticata-macros v4.1.0
[1m[32m   Compiling[0m asn1-rs-derive v0.5.1
[1m[32m   Compiling[0m precis-core v0.1.10
[1m[32m   Compiling[0m asn1-rs-impl v0.2.0
[1m[32m   Compiling[0m displaydoc v0.2.5
[1m[32m   Compiling[0m security-framework-sys v2.11.1
[1m[32m   Compiling[0m universal-hash v0.5.1
[1m[32m   Compiling[0m iroh-blake3 v1.4.5
[1m[32m   Compiling[0m portable-atomic v1.7.0
[1m[32m   Compiling[0m crc-catalog v2.4.0
[1m[32m   Compiling[0m fastrand v2.1.1
[1m[32m   Compiling[0m serde_json v1.0.128
[1m[32m   Compiling[0m opaque-debug v0.3.1
[1m[32m   Compiling[0m linked-hash-map v0.5.6
[1m[32m   Compiling[0m ipnet v2.10.0
[1m[32m   Compiling[0m system-configuration-sys v0.6.0
[1m[32m   Compiling[0m toml_datetime v0.6.8
[1m[32m   Compiling[0m ryu v1.0.18
[1m[32m   Compiling[0m hyper v1.4.1
[1m[32m   Compiling[0m tower v0.4.13
[1m[32m   Compiling[0m rustversion v1.0.17
[1m[32m   Compiling[0m radium v0.7.0
[1m[32m   Compiling[0m anyhow v1.0.89
[1m[32m   Compiling[0m winnow v0.6.18
[1m[32m   Compiling[0m no-std-net v0.6.0
[1m[32m   Compiling[0m pnet_base v0.34.0
[1m[32m   Compiling[0m erased-serde v0.3.31
[1m[32m   Compiling[0m hyper-util v0.1.8
[1m[32m   Compiling[0m toml_edit v0.22.20
[1m[32m   Compiling[0m tokio-util v0.7.12
[1m[32m   Compiling[0m tokio-rustls v0.26.0
[1m[32m   Compiling[0m asn1-rs v0.6.2
[1m[32m   Compiling[0m poly1305 v0.8.0
[1m[32m   Compiling[0m crc v3.2.1
[1m[32m   Compiling[0m security-framework v2.11.1
[1m[32m   Compiling[0m pest_generator v2.7.12
[1m[32m   Compiling[0m ssh-encoding v0.2.0
[1m[32m   Compiling[0m aead v0.5.2
[1m[32m   Compiling[0m serde_bytes v0.11.15
[1m[32m   Compiling[0m futures-executor v0.3.30
[1m[32m   Compiling[0m precis-profiles v0.1.11
[1m[32m   Compiling[0m salsa20 v0.10.2
[1m[32m   Compiling[0m chacha20 v0.9.1
[1m[32m   Compiling[0m async-trait v0.1.82
[1m[32m   Compiling[0m nanorand v0.7.0
[1m[32m   Compiling[0m arrayvec v0.7.6
[1m[32m   Compiling[0m prometheus-client v0.22.3
[1m[32m   Compiling[0m struct_iterable_internal v0.1.1
[1m[32m   Compiling[0m ref-cast v1.0.23
[1m[32m   Compiling[0m unicode-xid v0.2.5
[1m[32m   Compiling[0m match_cfg v0.1.0
[1m[32m   Compiling[0m redb v2.1.3
[1m[32m   Compiling[0m constant_time_eq v0.3.1
[1m[32m   Compiling[0m arrayref v0.3.9
[1m[32m   Compiling[0m oid-registry v0.7.1
[1m[32m   Compiling[0m paste v1.0.15
[1m[32m   Compiling[0m utf-8 v0.7.6
[1m[32m   Compiling[0m tap v1.0.1
[1m[32m   Compiling[0m tungstenite v0.21.0
[1m[32m   Compiling[0m wyz v0.5.1
[1m[32m   Compiling[0m hostname v0.3.1
[1m[32m   Compiling[0m derive_more-impl v1.0.0
[1m[32m   Compiling[0m struct_iterable_derive v0.1.0
[1m[32m   Compiling[0m genawaiter-proc-macro v0.99.1
[1m[32m   Compiling[0m flume v0.11.0
[1m[32m   Compiling[0m crypto_secretbox v0.1.1
[1m[32m   Compiling[0m futures v0.3.30
[1m[32m   Compiling[0m serde_bencode v0.2.4
[1m[32m   Compiling[0m ssh-cipher v0.2.0
[1m[32m   Compiling[0m pest_derive v2.7.12
[1m[32m   Compiling[0m proc-macro-crate v3.2.0
[1m[32m   Compiling[0m h2 v0.3.26
[1m[32m   Compiling[0m hyper-rustls v0.27.3
[1m[32m   Compiling[0m pnet_macros_support v0.34.0
[1m[32m   Compiling[0m serde_urlencoded v0.7.1
[1m[32m   Compiling[0m futures-lite v2.3.0
[1m[32m   Compiling[0m serdect v0.2.0
[1m[32m   Compiling[0m sec1 v0.7.3
[1m[32m   Compiling[0m http-body v0.4.6
[1m[32m   Compiling[0m http-body-util v0.1.2
[1m[32m   Compiling[0m postcard-derive v0.1.2
[1m[32m   Compiling[0m enum-as-inner v0.6.1
[1m[32m   Compiling[0m pnet_macros v0.34.0
[1m[32m   Compiling[0m async-recursion v1.1.1
[1m[32m   Compiling[0m enumflags2_derive v0.7.10
[1m[32m   Compiling[0m prometheus-client-derive-encode v0.4.2
[1m[32m   Compiling[0m ref-cast-impl v1.0.23
[1m[32m   Compiling[0m rustls-pemfile v2.1.3
[1m[32m   Compiling[0m hmac v0.12.1
[1m[32m   Compiling[0m sync_wrapper v1.0.1
[1m[32m   Compiling[0m dtoa v1.0.9
[1m[32m   Compiling[0m fastrand v1.9.0
[1m[32m   Compiling[0m xml-rs v0.8.22
[1m[32m   Compiling[0m genawaiter-macro v0.99.1
[1m[32m   Compiling[0m funty v2.0.0
[1m[32m   Compiling[0m quick-error v1.2.3
[1m[32m   Compiling[0m litrs v0.4.1
[1m[32m   Compiling[0m rustc-hash v2.0.0
[1m[32m   Compiling[0m sha1_smol v1.0.1
[1m[32m   Compiling[0m self_cell v1.0.4
[1m[32m   Compiling[0m rustix v0.38.37
[1m[32m   Compiling[0m cobs v0.2.3
[1m[32m   Compiling[0m diatomic-waker v0.2.3
[1m[32m   Compiling[0m utf8parse v0.2.2
[1m[32m   Compiling[0m hex v0.4.3
[1m[32m   Compiling[0m lru v0.12.4
[1m[32m   Compiling[0m waker-fn v1.2.0
[1m[32m   Compiling[0m mime v0.3.17
[1m[32m   Compiling[0m futures-lite v1.13.0
[1m[32m   Compiling[0m mainline v2.0.1
[1m[32m   Compiling[0m document-features v0.2.10
[1m[32m   Compiling[0m reqwest v0.12.7
[1m[32m   Compiling[0m anstyle-parse v0.2.5
[1m[32m   Compiling[0m xmltree v0.10.3
[1m[32m   Compiling[0m bitvec v1.0.1
[1m[32m   Compiling[0m postcard v1.0.10
[1m[32m   Compiling[0m futures-buffered v0.2.8
[1m[32m   Compiling[0m struct_iterable v0.1.1
[1m[32m   Compiling[0m resolv-conf v0.7.0
[1m[32m   Compiling[0m genawaiter v0.99.1
[1m[32m   Compiling[0m enumflags2 v0.7.10
[1m[32m   Compiling[0m hickory-proto v0.25.0-alpha.2
[1m[32m   Compiling[0m pnet_packet v0.34.0
[1m[32m   Compiling[0m hyper v0.14.30
[1m[32m   Compiling[0m hmac-sha1 v0.2.2
[1m[32m   Compiling[0m strum_macros v0.26.4
[1m[32m   Compiling[0m derive_more v1.0.0
[1m[32m   Compiling[0m ssh-key v0.6.6
[1m[32m   Compiling[0m crypto_box v0.9.1
[1m[32m   Compiling[0m system-configuration v0.6.1
[1m[32m   Compiling[0m rustls-platform-verifier v0.3.4
[1m[32m   Compiling[0m quoted-string-parser v0.1.0
[1m[32m   Compiling[0m num_enum_derive v0.7.3
[1m[32m   Compiling[0m iroh-quinn-proto v0.11.6
[1m[32m   Compiling[0m tokio-tungstenite v0.21.0
[1m[32m   Compiling[0m der-parser v9.0.0
[1m[32m   Compiling[0m ttl_cache v0.5.1
[1m[32m   Compiling[0m lru-cache v0.1.2
[1m[32m   Compiling[0m yasna v0.5.2
[1m[32m   Compiling[0m ureq v2.10.1
[1m[32m   Compiling[0m attohttpc v0.24.1
[1m[32m   Compiling[0m dashmap v5.5.3
[1m[32m   Compiling[0m inplace-vec-builder v0.1.1
[1m[32m   Compiling[0m serde-error v0.1.2
[1m[32m   Compiling[0m event-listener v4.0.3
[1m[32m   Compiling[0m event-listener v5.3.1
[1m[32m   Compiling[0m iroh-quinn-udp v0.5.4
[1m[32m   Compiling[0m quanta v0.12.3
[1m[32m   Compiling[0m der_derive v0.7.3
[1m[32m   Compiling[0m pem v3.0.4
[1m[32m   Compiling[0m simple-dns v0.6.2
[1m[32m   Compiling[0m errno v0.3.9
[1m[32m   Compiling[0m spinning_top v0.3.0
[1m[32m   Compiling[0m instant v0.1.13
[1m[32m   Compiling[0m binary-merge v0.1.2
[1m[32m   Compiling[0m regex-syntax v0.6.29
[1m[32m   Compiling[0m no-std-compat v0.4.1
[1m[32m   Compiling[0m anstyle-query v1.1.1
[1m[32m   Compiling[0m anstyle v1.0.8
[1m[32m   Compiling[0m redb v1.5.1
[1m[32m   Compiling[0m nonzero_ext v0.3.0
[1m[32m   Compiling[0m colorchoice v1.0.2
[1m[32m   Compiling[0m bounded-integer v0.5.7
[1m[32m   Compiling[0m fallible-iterator v0.3.0
[1m[32m   Compiling[0m z32 v1.1.1
[1m[32m   Compiling[0m dyn-clone v1.0.17
[1m[32m   Compiling[0m is_terminal_polyfill v1.70.1
[1m[32m   Compiling[0m hmac-sha256 v1.1.7
[1m[32m   Compiling[0m erased_set v0.7.0
[1m[32m   Compiling[0m futures-timer v3.0.3
[1m[32m   Compiling[0m hostname-validator v1.1.1
[1m[32m   Compiling[0m md5 v0.7.0
[1m[32m   Compiling[0m stun-rs v0.1.8
[1m[32m   Compiling[0m governor v0.6.3
[1m[32m   Compiling[0m iroh-metrics v0.26.0
[1m[32m   Compiling[0m anstream v0.6.15
[1m[32m   Compiling[0m pkarr v2.2.0
[1m[32m   Compiling[0m regex-automata v0.1.10
[1m[32m   Compiling[0m der v0.7.9
[1m[32m   Compiling[0m range-collections v0.4.5
[1m[32m   Compiling[0m backoff v0.4.0
[1m[32m   Compiling[0m rcgen v0.12.1
[1m[32m   Compiling[0m iroh-quinn v0.11.3
[1m[32m   Compiling[0m event-listener-strategy v0.5.2
[1m[32m   Compiling[0m watchable v1.1.2
[1m[32m   Compiling[0m igd-next v0.14.3
[1m[32m   Compiling[0m hickory-resolver v0.25.0-alpha.2
[1m[32m   Compiling[0m num_enum v0.7.3
[1m[32m   Compiling[0m x509-parser v0.16.0
[1m[32m   Compiling[0m iroh-base v0.26.0
[1m[32m   Compiling[0m tokio-tungstenite-wasm v0.3.1
[1m[32m   Compiling[0m strum v0.26.3
[1m[32m   Compiling[0m surge-ping v0.8.1
[1m[32m   Compiling[0m netdev v0.30.0
[1m[32m   Compiling[0m futures-concurrency v7.6.1
[1m[32m   Compiling[0m iroh-io v0.6.1
[1m[32m   Compiling[0m tokio-stream v0.1.16
[1m[32m   Compiling[0m iana-time-zone v0.1.61
[1m[32m   Compiling[0m positioned-io v0.3.3
[1m[32m   Compiling[0m overload v0.1.1
[1m[32m   Compiling[0m clap_lex v0.7.2
[1m[32m   Compiling[0m strsim v0.11.1
[1m[32m   Compiling[0m unicode-width v0.1.13
[1m[32m   Compiling[0m clap_builder v4.5.17
[1m[32m   Compiling[0m console v0.15.8
[1m[32m   Compiling[0m nu-ansi-term v0.46.0
[1m[32m   Compiling[0m bao-tree v0.13.0
[1m[32m   Compiling[0m chrono v0.4.38
[1m[32m   Compiling[0m async-channel v2.3.1
[1m[32m   Compiling[0m tempfile v3.12.0
[1m[32m   Compiling[0m matchers v0.1.0
[1m[32m   Compiling[0m tracing-futures v0.2.5
[1m[32m   Compiling[0m clap_derive v4.5.13
[1m[32m   Compiling[0m sharded-slab v0.1.7
[1m[32m   Compiling[0m num_cpus v1.16.0
[1m[32m   Compiling[0m tracing-log v0.2.0
[1m[32m   Compiling[0m thread_local v1.1.8
[1m[32m   Compiling[0m iroh-net v0.26.0
[1m[32m   Compiling[0m reflink-copy v0.1.19
[1m[32m   Compiling[0m oneshot v0.1.8
[1m[32m   Compiling[0m number_prefix v0.4.0
[1m[32m   Compiling[0m same-file v1.0.6
[1m[32m   Compiling[0m indicatif v0.17.8
[1m[32m   Compiling[0m walkdir v2.5.0
[1m[32m   Compiling[0m tracing-subscriber v0.3.18
[1m[32m   Compiling[0m base32 v0.5.1
[1m[32m   Compiling[0m clap v4.5.17
[1m[32m   Compiling[0m iroh-blobs v0.26.0
[1m[32m   Compiling[0m sendme v0.17.0 (/private/tmp/nix-build-sendme-0.17.0.drv-0/source)
[1m[32m    Finished[0m `release` profile [optimized] target(s) in 1m 15s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 1 minutes 15 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
++ cargo test -j 10 --profile release --target aarch64-apple-darwin --offline -- --test-threads=10
[1m[33mwarning[0m[1m:[0m `/private/tmp/nix-build-sendme-0.17.0.drv-0/.cargo/config` is deprecated in favor of `config.toml`
[1m[36mnote[0m[1m:[0m if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
[1m[33mwarning[0m[1m:[0m `/private/tmp/nix-build-sendme-0.17.0.drv-0/.cargo/config` is deprecated in favor of `config.toml`
[1m[36mnote[0m[1m:[0m if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
[1m[32m   Compiling[0m ring v0.17.8
[1m[32m   Compiling[0m iroh-blake3 v1.4.5
[1m[32m   Compiling[0m cfg_aliases v0.2.1
[1m[32m   Compiling[0m os_pipe v1.2.1
[1m[32m   Compiling[0m shared_child v1.0.1
[1m[32m   Compiling[0m nix v0.29.0
[1m[32m   Compiling[0m duct v0.13.7
[1m[32m   Compiling[0m iroh-base v0.26.0
[1m[32m   Compiling[0m bao-tree v0.13.0
[1m[32m   Compiling[0m rustls v0.23.13
[1m[32m   Compiling[0m rustls-webpki v0.102.8
[1m[32m   Compiling[0m rcgen v0.12.1
[1m[32m   Compiling[0m tokio-rustls v0.26.0
[1m[32m   Compiling[0m ureq v2.10.1
[1m[32m   Compiling[0m hyper-rustls v0.27.3
[1m[32m   Compiling[0m reqwest v0.12.7
[1m[32m   Compiling[0m pkarr v2.2.0
[1m[32m   Compiling[0m iroh-metrics v0.26.0
[1m[32m   Compiling[0m rustls-platform-verifier v0.3.4
[1m[32m   Compiling[0m iroh-quinn-proto v0.11.6
[1m[32m   Compiling[0m iroh-quinn v0.11.3
[1m[32m   Compiling[0m iroh-net v0.26.0
[1m[32m   Compiling[0m iroh-blobs v0.26.0
[1m[32m   Compiling[0m sendme v0.17.0 (/private/tmp/nix-build-sendme-0.17.0.drv-0/source)
[1m[32m    Finished[0m `release` profile [optimized] target(s) in 35.19s
[1m[32m     Running[0m unittests src/main.rs (target/aarch64-apple-darwin/release/deps/sendme-8cc6729c7a29614d)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

[1m[32m     Running[0m tests/cli.rs (target/aarch64-apple-darwin/release/deps/cli-2607cc9cb7871dbf)

running 2 tests
test send_recv_file ... FAILED
test send_recv_dir ... FAILED

failures:

---- send_recv_file stdout ----
thread 'send_recv_file' panicked at tests/cli.rs:65:53:
called `Result::unwrap()` on an `Err` value: Custom { kind: Other, error: "command [\"/private/tmp/nix-build-sendme-0.17.0.drv-0/source/target/aarch64-apple-darwin/release/sendme\", \"send\", \"/private/tmp/nix-build-sendme-0.17.0.drv-0/.tmp6hIDnt/somefile.bin\"] exited with code 1" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- send_recv_dir stdout ----
thread 'send_recv_dir' panicked at tests/cli.rs:117:53:
called `Result::unwrap()` on an `Err` value: Custom { kind: Other, error: "command [\"/private/tmp/nix-build-sendme-0.17.0.drv-0/source/target/aarch64-apple-darwin/release/sendme\", \"send\", \"/private/tmp/nix-build-sendme-0.17.0.drv-0/.tmptoQ8QF/data\"] exited with code 1" }


failures:
    send_recv_dir
    send_recv_file

test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.50s

[1m[31merror[0m[1m:[0m test failed, to rerun pass `--test cli`
```

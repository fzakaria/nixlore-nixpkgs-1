From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sendme: 0.16.0 -> 0.17.0
Date: Wed, 02 Oct 2024 04:39:30 +0000
Message-ID: <345831.c2387611999@nixpkgs.nixlore.dev>
In-Reply-To: <345831@nixpkgs.nixlore.dev>
References: <345831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345831#issuecomment-2387611999
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, 0.16.0 also failed to build.

Error log
```
nixpkgs on  master [$]
❯ rm result

nixpkgs on  master [$]
❯ ls
ci  CONTRIBUTING.md  COPYING  default.nix  doc  flake.nix  lib  maintainers  nixos  pkgs  README.md  shell.nix

nixpkgs on  master [$]
❯ nix-store --delete /nix/store/nybi7p8jq3lhz59750ribsr1r13qpd75-sendme-0.16.0
finding garbage collector roots...
removing stale link from '/nix/var/nix/gcroots/auto/9a33ql4017cdizqgmvv0b1wjkx6n8ghf' to '/Users/momeemt/develop/nixpkgs/result'
removing stale link from '/nix/var/nix/gcroots/auto/lx8vppswgjjfq57vaqqh6aabap872b1f' to '/Users/momeemt/develop/TwitterFilterTool/.direnv/flake-inputs/g3vfs8132p5sv93kmrmlrpkjdppvy17m-source'
removing stale link from '/nix/var/nix/gcroots/auto/rj89x0jhgm7afzihbxsp79dsy8w3f6zc' to '/Users/momeemt/develop/nixpkgs/result-2'
removing stale link from '/nix/var/nix/gcroots/auto/rxc0a4hq057n02c015s3a63qm00bcizr' to '/Users/momeemt/develop/TwitterFilterTool/.direnv/flake-profile.8437-1-link'
removing stale link from '/nix/var/nix/gcroots/auto/0fvrr965cp7azjjzqy7pylr7ang0f9zi' to '/Users/momeemt/develop/TwitterFilterTool/.direnv/flake-inputs/xs1d2v4r583qc45rzfr3h1llg5wrf2mw-source'
removing stale link from '/nix/var/nix/gcroots/auto/j0a111xqndbxpzav1ksavd9f57h3vqhz' to '/Users/momeemt/develop/nixpkgs/result-bin'
removing stale link from '/nix/var/nix/gcroots/auto/j0k643gvikrrsz386kz8p31vj1af1s38' to '/Users/momeemt/develop/TwitterFilterTool/.direnv/flake-profile.20295-1-link'
removing stale temporary roots file '/nix/var/nix/temproots/24850'
removing stale temporary roots file '/nix/var/nix/temproots/55382'
removing stale temporary roots file '/nix/var/nix/temproots/9774'
deleting '/nix/store/nybi7p8jq3lhz59750ribsr1r13qpd75-sendme-0.16.0'
deleting unused links...
note: currently hard linking saves 0.00 MiB
1 store paths deleted, 20.67 MiB freed

nixpkgs on  master [$]
❯ nix-build -A sendme
this path will be fetched (4.91 MiB download, 20.67 MiB unpacked):
  /nix/store/nybi7p8jq3lhz59750ribsr1r13qpd75-sendme-0.16.0
copying path '/nix/store/nybi7p8jq3lhz59750ribsr1r13qpd75-sendme-0.16.0' from 'https://cache.nixos.org'...
/nix/store/nybi7p8jq3lhz59750ribsr1r13qpd75-sendme-0.16.0

nixpkgs on  master [$]
❯ nix-store --delete /nix/store/nybi7p8jq3lhz59750ribsr1r13qpd75-sendme-0.16.0
finding garbage collector roots...
0 store paths deleted, 0.00 MiB freed
error: Cannot delete path '/nix/store/nybi7p8jq3lhz59750ribsr1r13qpd75-sendme-0.16.0' since it is still alive. To find out why, use: nix-store --query --roots

nixpkgs on  master [$]
❯ nix-store --delete /nix/store/nybi7p8jq3lhz59750ribsr1r13qpd75-sendme-0.16.0
finding garbage collector roots...
0 store paths deleted, 0.00 MiB freed
error: Cannot delete path '/nix/store/nybi7p8jq3lhz59750ribsr1r13qpd75-sendme-0.16.0' since it is still alive. To find out why, use: nix-store --query --roots

nixpkgs on  master [$]
❯ rm result

nixpkgs on  master [$]
❯ nix-store --delete /nix/store/nybi7p8jq3lhz59750ribsr1r13qpd75-sendme-0.16.0
finding garbage collector roots...
removing stale link from '/nix/var/nix/gcroots/auto/9a33ql4017cdizqgmvv0b1wjkx6n8ghf' to '/Users/momeemt/develop/nixpkgs/result'
deleting '/nix/store/nybi7p8jq3lhz59750ribsr1r13qpd75-sendme-0.16.0'
deleting unused links...
note: currently hard linking saves 0.00 MiB
1 store paths deleted, 20.67 MiB freed

nixpkgs on  master [$]
❯ nix build -A sendme --option build-use-substitutes false
error: unrecognised flag '-A'
Try 'nix --help' for more information.

nixpkgs on  master [$]
❯ nix-build -A sendme --no-substitute
these 3 derivations will be built:
  /nix/store/3mkmpd4gr9wq1lf9jq1l7jxhvlxwvy0f-source.drv
  /nix/store/cz5d7v8w7xcwk6qp6956f241j55xg7yx-sendme-0.16.0-vendor.tar.gz.drv
  /nix/store/riqns8if9ighkb4l2nixjjmlrk8ciwzn-sendme-0.16.0.drv
building '/nix/store/3mkmpd4gr9wq1lf9jq1l7jxhvlxwvy0f-source.drv'...

trying https://github.com/n0-computer/sendme/archive/v0.16.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 44457    0 44457    0     0  67066      0 --:--:-- --:--:-- --:--:-- 67066
unpacking source archive /private/tmp/nix-build-source.drv-0/v0.16.0.tar.gz
building '/nix/store/cz5d7v8w7xcwk6qp6956f241j55xg7yx-sendme-0.16.0-vendor.tar.gz.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/hik1j8ahzwwpyvssc6ji3ll0ms4hp0jq-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
    Updating crates.io index
 Downloading crates ...
  Downloaded android_system_properties v0.1.5
  Downloaded adler2 v2.0.0
  Downloaded num-conv v0.1.0
  Downloaded asn1-rs-impl v0.2.0
  Downloaded android-tzdata v0.1.1
  Downloaded opaque-debug v0.3.1
  Downloaded num-iter v0.1.45
  Downloaded num_enum_derive v0.7.3
  Downloaded postcard-derive v0.1.2
  Downloaded byteorder v1.5.0
  Downloaded aead v0.5.2
  Downloaded async-recursion v1.1.1
  Downloaded quoted-string-parser v0.1.0
  Downloaded no-std-net v0.6.0
  Downloaded num_cpus v1.16.0
  Downloaded pnet_base v0.34.0
  Downloaded reflink-copy v0.1.19
  Downloaded ref-cast v1.0.23
  Downloaded errno v0.3.9
  Downloaded block-buffer v0.10.4
  Downloaded quinn-udp v0.5.5
  Downloaded proc-macro-hack v0.5.20+deprecated
  Downloaded autocfg v1.3.0
  Downloaded addr2line v0.24.1
  Downloaded erased_set v0.7.0
  Downloaded proc-macro-error v0.4.12
  Downloaded enumflags2 v0.7.10
  Downloaded data-encoding v2.6.0
  Downloaded embedded-io v0.4.0
  Downloaded diatomic-waker v0.2.3
  Downloaded curve25519-dalek-derive v0.1.1
  Downloaded erased-serde v0.3.31
  Downloaded crypto_secretbox v0.1.1
  Downloaded crc v3.2.1
  Downloaded constant_time_eq v0.3.1
  Downloaded cobs v0.2.3
  Downloaded binary-merge v0.1.2
  Downloaded no-std-compat v0.4.1
  Downloaded document-features v0.2.10
  Downloaded base16ct v0.2.0
  Downloaded redox_syscall v0.5.4
  Downloaded windows-targets v0.52.6
  Downloaded ucd-parse v0.1.13
  Downloaded matchers v0.1.0
  Downloaded url v2.5.2
  Downloaded encode_unicode v0.3.6
  Downloaded memalloc v0.1.0
  Downloaded futures-executor v0.3.30
  Downloaded iroh-io v0.6.1
  Downloaded num_enum v0.7.3
  Downloaded ppv-lite86 v0.2.20
  Downloaded pest_meta v2.7.12
  Downloaded pest_derive v2.7.12
  Downloaded futures-buffered v0.2.8
  Downloaded md5 v0.7.0
  Downloaded tower-layer v0.3.3
  Downloaded struct_iterable_internal v0.1.1
  Downloaded tower-service v0.3.3
  Downloaded rustversion v1.0.17
  Downloaded overload v0.1.1
  Downloaded struct_iterable v0.1.1
  Downloaded quote v1.0.37
  Downloaded strum v0.26.3
  Downloaded struct_iterable_derive v0.1.0
  Downloaded universal-hash v0.5.1
  Downloaded pnet_macros v0.34.0
  Downloaded pnet_packet v0.34.0
  Downloaded pkarr v2.2.0
  Downloaded pin-project-lite v0.2.14
  Downloaded ff v0.13.0
  Downloaded ipnet v2.10.0
  Downloaded futures-lite v1.13.0
  Downloaded tracing v0.1.40
  Downloaded futures-io v0.3.30
  Downloaded windows-strings v0.1.0
  Downloaded oneshot v0.1.8
  Downloaded nanorand v0.7.0
  Downloaded sec1 v0.7.3
  Downloaded scopeguard v1.2.0
  Downloaded same-file v1.0.6
  Downloaded curve25519-dalek v4.1.3
  Downloaded tinyvec_macros v0.1.1
  Downloaded futures-macro v0.3.30
  Downloaded want v0.3.1
  Downloaded waker-fn v1.2.0
  Downloaded pin-project v1.1.5
  Downloaded sha1 v0.10.6
  Downloaded self_cell v1.0.4
  Downloaded wasm-bindgen-futures v0.4.43
  Downloaded semver v1.0.23
  Downloaded wasm-bindgen-backend v0.2.93
  Downloaded try-lock v0.2.5
  Downloaded wasi v0.11.0+wasi-snapshot-preview1
  Downloaded iroh-quinn-udp v0.5.4
  Downloaded wasm-bindgen v0.2.93
  Downloaded tokio-tungstenite-wasm v0.3.1
  Downloaded hmac v0.12.1
  Downloaded tinyvec v1.8.0
  Downloaded hmac-sha256 v1.1.7
  Downloaded ttl_cache v0.5.1
  Downloaded xmltree v0.10.3
  Downloaded mio v1.0.2
  Downloaded fallible-iterator v0.3.0
  Downloaded lazy_static v1.5.0
  Downloaded lock_api v0.4.12
  Downloaded jni-sys v0.3.0
  Downloaded ipconfig v0.3.2
  Downloaded sha1_smol v1.0.1
  Downloaded netlink-packet-route v0.17.1
  Downloaded z32 v1.1.1
  Downloaded jni v0.19.0
  Downloaded hostname-validator v1.1.1
  Downloaded time v0.3.36
  Downloaded inplace-vec-builder v0.1.1
  Downloaded futures-timer v3.0.3
  Downloaded socket2 v0.5.7
  Downloaded xml-rs v0.8.22
  Downloaded syn-mid v0.5.4
  Downloaded signal-hook-registry v1.4.2
  Downloaded serde_urlencoded v0.7.1
  Downloaded serde_derive v1.0.210
  Downloaded http-body v1.0.1
  Downloaded shlex v1.3.0
  Downloaded security-framework v2.11.1
  Downloaded glob v0.3.1
  Downloaded rustls-platform-verifier-android v0.1.1
  Downloaded inout v0.1.3
  Downloaded instant v0.1.13
  Downloaded genawaiter-macro v0.99.1
  Downloaded valuable v0.1.0
  Downloaded http-body-util v0.1.2
  Downloaded x509-parser v0.16.0
  Downloaded genawaiter-proc-macro v0.99.1
  Downloaded tokio-macros v2.4.0
  Downloaded thiserror-impl v1.0.63
  Downloaded futures-task v0.3.30
  Downloaded tokio-rustls v0.26.0
  Downloaded surge-ping v0.8.1
  Downloaded httparse v1.9.4
  Downloaded futures-sink v0.3.30
  Downloaded litrs v0.4.1
  Downloaded getrandom v0.2.15
  Downloaded serde-error v0.1.2
  Downloaded indicatif v0.17.8
  Downloaded http-body v0.4.6
  Downloaded system-configuration v0.6.1
  Downloaded serde v1.0.210
  Downloaded unicode-ident v1.0.13
  Downloaded windows-registry v0.2.0
  Downloaded rsa v0.9.6
  Downloaded mainline v2.0.1
  Downloaded tracing-subscriber v0.3.18
  Downloaded genawaiter v0.99.1
  Downloaded serde_bytes v0.11.15
  Downloaded rustls-pki-types v1.8.0
  Downloaded synstructure v0.13.1
  Downloaded portable-atomic v1.7.0
  Downloaded generic-array v0.14.7
  Downloaded spinning_top v0.3.0
  Downloaded tempfile v3.12.0
  Downloaded fiat-crypto v0.2.9
  Downloaded rustls-platform-verifier v0.3.4
  Downloaded futures-util v0.3.30
  Downloaded winnow v0.6.18
  Downloaded iroh-metrics v0.25.0
  Downloaded syn v2.0.77
  Downloaded hyper v1.4.1
  Downloaded hickory-proto v0.25.0-alpha.2
  Downloaded gimli v0.31.0
  Downloaded quinn-proto v0.11.8
  Downloaded http v0.2.12
  Downloaded http v1.1.0
  Downloaded p384 v0.13.0
  Downloaded windows_x86_64_gnu v0.48.5
  Downloaded zerocopy v0.7.35
  Downloaded windows_x86_64_gnu v0.52.6
  Downloaded regex v1.10.6
  Downloaded windows_i686_msvc v0.52.6
  Downloaded webpki-roots v0.26.5
  Downloaded syn v1.0.109
  Downloaded web-sys v0.3.70
  Downloaded idna v0.5.0
  Downloaded windows_aarch64_msvc v0.48.5
  Downloaded rustls v0.23.13
  Downloaded rustix v0.38.37
  Downloaded tokio v1.40.0
  Downloaded positioned-io v0.3.3
  Downloaded precis-core v0.1.10
  Downloaded windows_aarch64_gnullvm v0.48.5
  Downloaded libc v0.2.158
  Downloaded windows_x86_64_gnullvm v0.52.6
  Downloaded windows_i686_gnullvm v0.52.6
  Downloaded iroh-net v0.25.0
  Downloaded regex-syntax v0.8.4
  Downloaded windows_x86_64_msvc v0.48.5
  Downloaded iroh-blobs v0.25.0
  Downloaded windows_i686_msvc v0.48.5
  Downloaded regex-automata v0.4.7
  Downloaded windows_aarch64_msvc v0.52.6
  Downloaded windows_x86_64_msvc v0.52.6
  Downloaded winapi v0.3.9
  Downloaded windows_i686_gnu v0.52.6
  Downloaded windows_i686_gnu v0.48.5
  Downloaded regex-syntax v0.6.29
  Downloaded precis-profiles v0.1.11
  Downloaded object v0.36.4
  Downloaded nix v0.29.0
  Downloaded nix v0.26.4
  Downloaded iroh-quinn-proto v0.11.6
  Downloaded toml_edit v0.22.20
  Downloaded unicode-normalization v0.1.23
  Downloaded windows_aarch64_gnullvm v0.52.6
  Downloaded iroh-base v0.25.0
  Downloaded rustls-webpki v0.102.8
  Downloaded redb v2.1.3
  Downloaded tracing-attributes v0.1.27
  Downloaded stun-rs v0.1.8
  Downloaded serde_json v1.0.128
  Downloaded unicode-bidi v0.3.15
  Downloaded tungstenite v0.21.0
  Downloaded sharded-slab v0.1.7
  Downloaded redb v1.5.1
  Downloaded memchr v2.7.4
  Downloaded indexmap v2.5.0
  Downloaded tap v1.0.1
  Downloaded tokio-util v0.7.12
  Downloaded miniz_oxide v0.8.0
  Downloaded windows-core v0.58.0
  Downloaded windows-core v0.51.1
  Downloaded ucd-trie v0.1.6
  Downloaded windows-interface v0.58.0
  Downloaded windows-implement v0.58.0
  Downloaded typenum v1.17.0
  Downloaded minimal-lexical v0.2.1
  Downloaded subtle v2.6.1
  Downloaded fastrand v2.1.1
  Downloaded tokio-tungstenite v0.21.0
  Downloaded fastrand v1.9.0
  Downloaded zeroize v1.8.1
  Downloaded spki v0.7.3
  Downloaded rustls-pemfile v2.1.3
  Downloaded unicode-width v0.1.13
  Downloaded linux-raw-sys v0.4.14
  Downloaded thiserror v1.0.63
  Downloaded security-framework-sys v2.11.1
  Downloaded igd-next v0.14.3
  Downloaded windows-core v0.52.0
  Downloaded rustls-native-certs v0.7.3
  Downloaded nom v7.1.3
  Downloaded hostname v0.3.1
  Downloaded serde_bencode v0.2.4
  Downloaded httpdate v1.0.3
  Downloaded wmi v0.13.4
  Downloaded windows_x86_64_gnullvm v0.48.5
  Downloaded reqwest v0.12.7
  Downloaded governor v0.6.3
  Downloaded num-bigint-dig v0.8.4
  Downloaded sync_wrapper v1.0.1
  Downloaded toml_datetime v0.6.8
  Downloaded yasna v0.5.2
  Downloaded winreg v0.50.0
  Downloaded spin v0.9.8
  Downloaded smallvec v1.13.2
  Downloaded simple-dns v0.6.2
  Downloaded utf8parse v0.2.2
  Downloaded system-configuration-sys v0.6.0
  Downloaded windows-sys v0.59.0
  Downloaded libm v0.2.8
  Downloaded wyz v0.5.1
  Downloaded slab v0.4.9
  Downloaded signature v2.2.0
  Downloaded sha2 v0.10.8
  Downloaded p521 v0.13.3
  Downloaded tracing-core v0.1.32
  Downloaded hyper v0.14.30
  Downloaded windows-sys v0.52.0
  Downloaded iana-time-zone-haiku v0.1.2
  Downloaded log v0.4.22
  Downloaded js-sys v0.3.70
  Downloaded rtnetlink v0.13.1
  Downloaded h2 v0.3.26
  Downloaded pest v2.7.12
  Downloaded shared_child v1.0.1
  Downloaded windows-sys v0.48.0
  Downloaded hickory-resolver v0.25.0-alpha.2
  Downloaded rustc-demangle v0.1.24
  Downloaded regex-automata v0.1.10
  Downloaded lru-cache v0.1.2
  Downloaded lru v0.12.4
  Downloaded itoa v1.0.11
  Downloaded schannel v0.1.24
  Downloaded ryu v1.0.18
  Downloaded hmac-sha1 v0.2.2
  Downloaded tracing-log v0.2.0
  Downloaded tracing-futures v0.2.5
  Downloaded rusticata-macros v4.1.0
  Downloaded rustc_version v0.4.1
  Downloaded rustc-hash v2.0.0
  Downloaded hashbrown v0.14.5
  Downloaded time-macros v0.2.18
  Downloaded serdect v0.2.0
  Downloaded linked-hash-map v0.5.6
  Downloaded hex v0.4.3
  Downloaded hermit-abi v0.3.9
  Downloaded heck v0.5.0
  Downloaded group v0.13.0
  Downloaded watchable v1.1.2
  Downloaded wasm-bindgen-macro-support v0.2.93
  Downloaded walkdir v2.5.0
  Downloaded version_check v0.9.5
  Downloaded thread_local v1.1.8
  Downloaded iroh-quinn v0.11.3
  Downloaded iana-time-zone v0.1.61
  Downloaded rcgen v0.12.1
  Downloaded raw-cpuid v11.1.0
  Downloaded untrusted v0.9.0
  Downloaded ssh-key v0.6.6
  Downloaded num-bigint v0.4.6
  Downloaded winapi-i686-pc-windows-gnu v0.4.0
  Downloaded time-core v0.1.2
  Downloaded winapi-x86_64-pc-windows-gnu v0.4.0
  Downloaded rfc6979 v0.4.0
  Downloaded resolv-conf v0.7.0
  Downloaded netdev v0.30.0
  Downloaded is_terminal_polyfill v1.70.1
  Downloaded widestring v1.1.0
  Downloaded tower v0.4.13
  Downloaded salsa20 v0.10.2
  Downloaded quinn v0.11.5
  Downloaded futures-lite v2.3.0
  Downloaded mime v0.3.17
  Downloaded winapi-util v0.1.9
  Downloaded regex-lite v0.1.6
  Downloaded num-traits v0.2.19
  Downloaded windows-result v0.2.0
  Downloaded wasm-bindgen-macro v0.2.93
  Downloaded iroh-blake3 v1.4.5
  Downloaded proc-macro2 v1.0.86
  Downloaded postcard v1.0.10
  Downloaded chrono v0.4.38
  Downloaded bitvec v1.0.1
  Downloaded bao-tree v0.13.0
  Downloaded windows-targets v0.48.5
  Downloaded unicode-xid v0.2.5
  Downloaded strum_macros v0.26.4
  Downloaded strsim v0.11.1
  Downloaded ssh-encoding v0.2.0
  Downloaded range-collections v0.4.5
  Downloaded rand v0.8.5
  Downloaded pkcs8 v0.10.2
  Downloaded pem v3.0.4
  Downloaded ssh-cipher v0.2.0
  Downloaded hyper-util v0.1.8
  Downloaded hyper-rustls v0.27.3
  Downloaded futures-concurrency v7.6.1
  Downloaded futures-channel v0.3.30
  Downloaded futures v0.3.30
  Downloaded ureq v2.10.1
  Downloaded prometheus-client v0.22.3
  Downloaded pest_generator v2.7.12
  Downloaded parking_lot_core v0.9.10
  Downloaded netlink-proto v0.11.3
  Downloaded combine v4.6.7
  Downloaded clap_builder v4.5.17
  Downloaded match_cfg v0.1.0
  Downloaded futures-core v0.3.30
  Downloaded funty v2.0.0
  Downloaded fnv v1.0.7
  Downloaded flume v0.11.0
  Downloaded ref-cast-impl v1.0.23
  Downloaded rand_chacha v0.3.1
  Downloaded radium v0.7.0
  Downloaded quick-error v1.2.3
  Downloaded proc-macro-crate v3.2.0
  Downloaded precis-tools v0.1.8
  Downloaded powerfmt v0.2.0
  Downloaded percent-encoding v2.3.1
  Downloaded parking v2.2.1
  Downloaded p256 v0.13.2
  Downloaded oid-registry v0.7.1
  Downloaded nu-ansi-term v0.46.0
  Downloaded num-integer v0.1.46
  Downloaded bumpalo v3.16.0
  Downloaded aho-corasick v1.1.3
  Downloaded form_urlencoded v1.2.1
  Downloaded proc-macro-error-attr v0.4.12
  Downloaded backtrace v0.3.74
  Downloaded ed25519-dalek v2.1.1
  Downloaded derive_more v1.0.0-beta.7
  Downloaded ring v0.17.8
  Downloaded der v0.7.9
  Downloaded clap v4.5.17
  Downloaded base64 v0.22.1
  Downloaded asn1-rs v0.6.2
  Downloaded zerocopy-derive v0.7.35
  Downloaded prometheus-client-derive-encode v0.4.2
  Downloaded openssl-probe v0.1.5
  Downloaded elliptic-curve v0.13.8
  Downloaded ecdsa v0.16.9
  Downloaded derive_more-impl v1.0.0-beta.7
  Downloaded crypto-bigint v0.5.5
  Downloaded crossbeam-utils v0.8.20
  Downloaded cc v1.1.19
  Downloaded bytes v1.7.1
  Downloaded bitflags v2.6.0
  Downloaded anyhow v1.0.89
  Downloaded event-listener v4.0.3
  Downloaded displaydoc v0.2.5
  Downloaded der_derive v0.7.3
  Downloaded der-parser v9.0.0
  Downloaded console v0.15.8
  Downloaded clap_derive v4.5.13
  Downloaded wasm-bindgen-shared v0.2.93
  Downloaded utf-8 v0.7.6
  Downloaded quanta v0.12.3
  Downloaded primeorder v0.13.6
  Downloaded poly1305 v0.8.0
  Downloaded pin-project-internal v1.1.5
  Downloaded parking_lot v0.12.3
  Downloaded once_cell v1.19.0
  Downloaded number_prefix v0.4.0
  Downloaded duct v0.13.7
  Downloaded core-foundation-sys v0.8.7
  Downloaded attohttpc v0.24.1
  Downloaded async-trait v0.1.82
  Downloaded arrayvec v0.7.6
  Downloaded pkcs1 v0.7.5
  Downloaded pem-rfc7468 v0.7.0
  Downloaded event-listener v5.3.1
  Downloaded const-oid v0.9.6
  Downloaded async-channel v2.3.1
  Downloaded asn1-rs-derive v0.5.1
  Downloaded anstyle-query v1.1.1
  Downloaded anstyle-parse v0.2.5
  Downloaded equivalent v1.0.1
  Downloaded ed25519 v2.2.3
  Downloaded dlopen2 v0.5.0
  Downloaded dashmap v5.5.3
  Downloaded crypto-common v0.1.6
  Downloaded core-foundation v0.9.4
  Downloaded cesu8 v1.1.0
  Downloaded backoff v0.4.0
  Downloaded rand_core v0.6.4
  Downloaded pnet_macros_support v0.34.0
  Downloaded pin-utils v0.1.0
  Downloaded paste v1.0.15
  Downloaded netlink-packet-core v0.7.0
  Downloaded anstream v0.6.15
  Downloaded os_pipe v1.2.1
  Downloaded nonzero_ext v0.3.0
  Downloaded dtoa v1.0.9
  Downloaded deranged v0.3.11
  Downloaded cfg_aliases v0.2.1
  Downloaded base64ct v1.6.0
  Downloaded netlink-sys v0.8.6
  Downloaded enum-as-inner v0.6.1
  Downloaded dyn-clone v1.0.17
  Downloaded cpufeatures v0.2.14
  Downloaded clap_lex v0.7.2
  Downloaded embedded-io v0.6.1
  Downloaded colorchoice v1.0.2
  Downloaded enumflags2_derive v0.7.10
  Downloaded digest v0.10.7
  Downloaded crypto_box v0.9.1
  Downloaded crc-catalog v2.4.0
  Downloaded concurrent-queue v2.5.0
  Downloaded cipher v0.4.4
  Downloaded chacha20 v0.9.1
  Downloaded cfg-if v1.0.0
  Downloaded bounded-integer v0.5.7
  Downloaded base32 v0.5.1
  Downloaded arrayref v0.3.9
  Downloaded anstyle-wincon v3.0.4
  Downloaded anstyle v1.0.8
  Downloaded bitflags v1.3.2
  Downloaded netlink-packet-utils v0.5.2
  Downloaded event-listener-strategy v0.5.2
  Downloaded windows v0.58.0
  Downloaded windows v0.51.1
   Vendoring addr2line v0.24.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/addr2line-0.24.1) to sendme-0.16.0-vendor.tar.gz/addr2line
   Vendoring adler2 v2.0.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/adler2-2.0.0) to sendme-0.16.0-vendor.tar.gz/adler2
   Vendoring aead v0.5.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/aead-0.5.2) to sendme-0.16.0-vendor.tar.gz/aead
   Vendoring aho-corasick v1.1.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/aho-corasick-1.1.3) to sendme-0.16.0-vendor.tar.gz/aho-corasick
   Vendoring android-tzdata v0.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/android-tzdata-0.1.1) to sendme-0.16.0-vendor.tar.gz/android-tzdata
   Vendoring android_system_properties v0.1.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/android_system_properties-0.1.5) to sendme-0.16.0-vendor.tar.gz/android_system_properties
   Vendoring anstream v0.6.15 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/anstream-0.6.15) to sendme-0.16.0-vendor.tar.gz/anstream
   Vendoring anstyle v1.0.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/anstyle-1.0.8) to sendme-0.16.0-vendor.tar.gz/anstyle
   Vendoring anstyle-parse v0.2.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/anstyle-parse-0.2.5) to sendme-0.16.0-vendor.tar.gz/anstyle-parse
   Vendoring anstyle-query v1.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/anstyle-query-1.1.1) to sendme-0.16.0-vendor.tar.gz/anstyle-query
   Vendoring anstyle-wincon v3.0.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/anstyle-wincon-3.0.4) to sendme-0.16.0-vendor.tar.gz/anstyle-wincon
   Vendoring anyhow v1.0.89 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/anyhow-1.0.89) to sendme-0.16.0-vendor.tar.gz/anyhow
   Vendoring arrayref v0.3.9 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/arrayref-0.3.9) to sendme-0.16.0-vendor.tar.gz/arrayref
   Vendoring arrayvec v0.7.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/arrayvec-0.7.6) to sendme-0.16.0-vendor.tar.gz/arrayvec
   Vendoring asn1-rs v0.6.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/asn1-rs-0.6.2) to sendme-0.16.0-vendor.tar.gz/asn1-rs
   Vendoring asn1-rs-derive v0.5.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/asn1-rs-derive-0.5.1) to sendme-0.16.0-vendor.tar.gz/asn1-rs-derive
   Vendoring asn1-rs-impl v0.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/asn1-rs-impl-0.2.0) to sendme-0.16.0-vendor.tar.gz/asn1-rs-impl
   Vendoring async-channel v2.3.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/async-channel-2.3.1) to sendme-0.16.0-vendor.tar.gz/async-channel
   Vendoring async-recursion v1.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/async-recursion-1.1.1) to sendme-0.16.0-vendor.tar.gz/async-recursion
   Vendoring async-trait v0.1.82 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/async-trait-0.1.82) to sendme-0.16.0-vendor.tar.gz/async-trait
   Vendoring attohttpc v0.24.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/attohttpc-0.24.1) to sendme-0.16.0-vendor.tar.gz/attohttpc
   Vendoring autocfg v1.3.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/autocfg-1.3.0) to sendme-0.16.0-vendor.tar.gz/autocfg
   Vendoring backoff v0.4.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/backoff-0.4.0) to sendme-0.16.0-vendor.tar.gz/backoff
   Vendoring backtrace v0.3.74 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/backtrace-0.3.74) to sendme-0.16.0-vendor.tar.gz/backtrace
   Vendoring bao-tree v0.13.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/bao-tree-0.13.0) to sendme-0.16.0-vendor.tar.gz/bao-tree
   Vendoring base16ct v0.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/base16ct-0.2.0) to sendme-0.16.0-vendor.tar.gz/base16ct
   Vendoring base32 v0.5.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/base32-0.5.1) to sendme-0.16.0-vendor.tar.gz/base32
   Vendoring base64 v0.22.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/base64-0.22.1) to sendme-0.16.0-vendor.tar.gz/base64
   Vendoring base64ct v1.6.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/base64ct-1.6.0) to sendme-0.16.0-vendor.tar.gz/base64ct
   Vendoring binary-merge v0.1.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/binary-merge-0.1.2) to sendme-0.16.0-vendor.tar.gz/binary-merge
   Vendoring bitflags v1.3.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/bitflags-1.3.2) to sendme-0.16.0-vendor.tar.gz/bitflags-1.3.2
   Vendoring bitflags v2.6.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/bitflags-2.6.0) to sendme-0.16.0-vendor.tar.gz/bitflags
   Vendoring bitvec v1.0.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/bitvec-1.0.1) to sendme-0.16.0-vendor.tar.gz/bitvec
   Vendoring block-buffer v0.10.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/block-buffer-0.10.4) to sendme-0.16.0-vendor.tar.gz/block-buffer
   Vendoring bounded-integer v0.5.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/bounded-integer-0.5.7) to sendme-0.16.0-vendor.tar.gz/bounded-integer
   Vendoring bumpalo v3.16.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/bumpalo-3.16.0) to sendme-0.16.0-vendor.tar.gz/bumpalo
   Vendoring byteorder v1.5.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/byteorder-1.5.0) to sendme-0.16.0-vendor.tar.gz/byteorder
   Vendoring bytes v1.7.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/bytes-1.7.1) to sendme-0.16.0-vendor.tar.gz/bytes
   Vendoring cc v1.1.19 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/cc-1.1.19) to sendme-0.16.0-vendor.tar.gz/cc
   Vendoring cesu8 v1.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/cesu8-1.1.0) to sendme-0.16.0-vendor.tar.gz/cesu8
   Vendoring cfg-if v1.0.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/cfg-if-1.0.0) to sendme-0.16.0-vendor.tar.gz/cfg-if
   Vendoring cfg_aliases v0.2.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/cfg_aliases-0.2.1) to sendme-0.16.0-vendor.tar.gz/cfg_aliases
   Vendoring chacha20 v0.9.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/chacha20-0.9.1) to sendme-0.16.0-vendor.tar.gz/chacha20
   Vendoring chrono v0.4.38 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/chrono-0.4.38) to sendme-0.16.0-vendor.tar.gz/chrono
   Vendoring cipher v0.4.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/cipher-0.4.4) to sendme-0.16.0-vendor.tar.gz/cipher
   Vendoring clap v4.5.17 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/clap-4.5.17) to sendme-0.16.0-vendor.tar.gz/clap
   Vendoring clap_builder v4.5.17 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/clap_builder-4.5.17) to sendme-0.16.0-vendor.tar.gz/clap_builder
   Vendoring clap_derive v4.5.13 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/clap_derive-4.5.13) to sendme-0.16.0-vendor.tar.gz/clap_derive
   Vendoring clap_lex v0.7.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/clap_lex-0.7.2) to sendme-0.16.0-vendor.tar.gz/clap_lex
   Vendoring cobs v0.2.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/cobs-0.2.3) to sendme-0.16.0-vendor.tar.gz/cobs
   Vendoring colorchoice v1.0.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/colorchoice-1.0.2) to sendme-0.16.0-vendor.tar.gz/colorchoice
   Vendoring combine v4.6.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/combine-4.6.7) to sendme-0.16.0-vendor.tar.gz/combine
   Vendoring concurrent-queue v2.5.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/concurrent-queue-2.5.0) to sendme-0.16.0-vendor.tar.gz/concurrent-queue
   Vendoring console v0.15.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/console-0.15.8) to sendme-0.16.0-vendor.tar.gz/console
   Vendoring const-oid v0.9.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/const-oid-0.9.6) to sendme-0.16.0-vendor.tar.gz/const-oid
   Vendoring constant_time_eq v0.3.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/constant_time_eq-0.3.1) to sendme-0.16.0-vendor.tar.gz/constant_time_eq
   Vendoring core-foundation v0.9.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/core-foundation-0.9.4) to sendme-0.16.0-vendor.tar.gz/core-foundation
   Vendoring core-foundation-sys v0.8.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/core-foundation-sys-0.8.7) to sendme-0.16.0-vendor.tar.gz/core-foundation-sys
   Vendoring cpufeatures v0.2.14 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/cpufeatures-0.2.14) to sendme-0.16.0-vendor.tar.gz/cpufeatures
   Vendoring crc v3.2.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/crc-3.2.1) to sendme-0.16.0-vendor.tar.gz/crc
   Vendoring crc-catalog v2.4.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/crc-catalog-2.4.0) to sendme-0.16.0-vendor.tar.gz/crc-catalog
   Vendoring crossbeam-utils v0.8.20 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/crossbeam-utils-0.8.20) to sendme-0.16.0-vendor.tar.gz/crossbeam-utils
   Vendoring crypto-bigint v0.5.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/crypto-bigint-0.5.5) to sendme-0.16.0-vendor.tar.gz/crypto-bigint
   Vendoring crypto-common v0.1.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/crypto-common-0.1.6) to sendme-0.16.0-vendor.tar.gz/crypto-common
   Vendoring crypto_box v0.9.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/crypto_box-0.9.1) to sendme-0.16.0-vendor.tar.gz/crypto_box
   Vendoring crypto_secretbox v0.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/crypto_secretbox-0.1.1) to sendme-0.16.0-vendor.tar.gz/crypto_secretbox
   Vendoring curve25519-dalek v4.1.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/curve25519-dalek-4.1.3) to sendme-0.16.0-vendor.tar.gz/curve25519-dalek
   Vendoring curve25519-dalek-derive v0.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/curve25519-dalek-derive-0.1.1) to sendme-0.16.0-vendor.tar.gz/curve25519-dalek-derive
   Vendoring dashmap v5.5.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/dashmap-5.5.3) to sendme-0.16.0-vendor.tar.gz/dashmap
   Vendoring data-encoding v2.6.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/data-encoding-2.6.0) to sendme-0.16.0-vendor.tar.gz/data-encoding
   Vendoring der v0.7.9 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/der-0.7.9) to sendme-0.16.0-vendor.tar.gz/der
   Vendoring der-parser v9.0.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/der-parser-9.0.0) to sendme-0.16.0-vendor.tar.gz/der-parser
   Vendoring der_derive v0.7.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/der_derive-0.7.3) to sendme-0.16.0-vendor.tar.gz/der_derive
   Vendoring deranged v0.3.11 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/deranged-0.3.11) to sendme-0.16.0-vendor.tar.gz/deranged
   Vendoring derive_more v1.0.0-beta.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/derive_more-1.0.0-beta.7) to sendme-0.16.0-vendor.tar.gz/derive_more
   Vendoring derive_more-impl v1.0.0-beta.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/derive_more-impl-1.0.0-beta.7) to sendme-0.16.0-vendor.tar.gz/derive_more-impl
   Vendoring diatomic-waker v0.2.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/diatomic-waker-0.2.3) to sendme-0.16.0-vendor.tar.gz/diatomic-waker
   Vendoring digest v0.10.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/digest-0.10.7) to sendme-0.16.0-vendor.tar.gz/digest
   Vendoring displaydoc v0.2.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/displaydoc-0.2.5) to sendme-0.16.0-vendor.tar.gz/displaydoc
   Vendoring dlopen2 v0.5.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/dlopen2-0.5.0) to sendme-0.16.0-vendor.tar.gz/dlopen2
   Vendoring document-features v0.2.10 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/document-features-0.2.10) to sendme-0.16.0-vendor.tar.gz/document-features
   Vendoring dtoa v1.0.9 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/dtoa-1.0.9) to sendme-0.16.0-vendor.tar.gz/dtoa
   Vendoring duct v0.13.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/duct-0.13.7) to sendme-0.16.0-vendor.tar.gz/duct
   Vendoring dyn-clone v1.0.17 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/dyn-clone-1.0.17) to sendme-0.16.0-vendor.tar.gz/dyn-clone
   Vendoring ecdsa v0.16.9 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ecdsa-0.16.9) to sendme-0.16.0-vendor.tar.gz/ecdsa
   Vendoring ed25519 v2.2.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ed25519-2.2.3) to sendme-0.16.0-vendor.tar.gz/ed25519
   Vendoring ed25519-dalek v2.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ed25519-dalek-2.1.1) to sendme-0.16.0-vendor.tar.gz/ed25519-dalek
   Vendoring elliptic-curve v0.13.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/elliptic-curve-0.13.8) to sendme-0.16.0-vendor.tar.gz/elliptic-curve
   Vendoring embedded-io v0.4.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/embedded-io-0.4.0) to sendme-0.16.0-vendor.tar.gz/embedded-io-0.4.0
   Vendoring embedded-io v0.6.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/embedded-io-0.6.1) to sendme-0.16.0-vendor.tar.gz/embedded-io
   Vendoring encode_unicode v0.3.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/encode_unicode-0.3.6) to sendme-0.16.0-vendor.tar.gz/encode_unicode
   Vendoring enum-as-inner v0.6.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/enum-as-inner-0.6.1) to sendme-0.16.0-vendor.tar.gz/enum-as-inner
   Vendoring enumflags2 v0.7.10 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/enumflags2-0.7.10) to sendme-0.16.0-vendor.tar.gz/enumflags2
   Vendoring enumflags2_derive v0.7.10 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/enumflags2_derive-0.7.10) to sendme-0.16.0-vendor.tar.gz/enumflags2_derive
   Vendoring equivalent v1.0.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/equivalent-1.0.1) to sendme-0.16.0-vendor.tar.gz/equivalent
   Vendoring erased-serde v0.3.31 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/erased-serde-0.3.31) to sendme-0.16.0-vendor.tar.gz/erased-serde
   Vendoring erased_set v0.7.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/erased_set-0.7.0) to sendme-0.16.0-vendor.tar.gz/erased_set
   Vendoring errno v0.3.9 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/errno-0.3.9) to sendme-0.16.0-vendor.tar.gz/errno
   Vendoring event-listener v4.0.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/event-listener-4.0.3) to sendme-0.16.0-vendor.tar.gz/event-listener-4.0.3
   Vendoring event-listener v5.3.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/event-listener-5.3.1) to sendme-0.16.0-vendor.tar.gz/event-listener
   Vendoring event-listener-strategy v0.5.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/event-listener-strategy-0.5.2) to sendme-0.16.0-vendor.tar.gz/event-listener-strategy
   Vendoring fallible-iterator v0.3.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/fallible-iterator-0.3.0) to sendme-0.16.0-vendor.tar.gz/fallible-iterator
   Vendoring fastrand v1.9.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/fastrand-1.9.0) to sendme-0.16.0-vendor.tar.gz/fastrand-1.9.0
   Vendoring fastrand v2.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/fastrand-2.1.1) to sendme-0.16.0-vendor.tar.gz/fastrand
   Vendoring ff v0.13.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ff-0.13.0) to sendme-0.16.0-vendor.tar.gz/ff
   Vendoring fiat-crypto v0.2.9 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/fiat-crypto-0.2.9) to sendme-0.16.0-vendor.tar.gz/fiat-crypto
   Vendoring flume v0.11.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/flume-0.11.0) to sendme-0.16.0-vendor.tar.gz/flume
   Vendoring fnv v1.0.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/fnv-1.0.7) to sendme-0.16.0-vendor.tar.gz/fnv
   Vendoring form_urlencoded v1.2.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/form_urlencoded-1.2.1) to sendme-0.16.0-vendor.tar.gz/form_urlencoded
   Vendoring funty v2.0.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/funty-2.0.0) to sendme-0.16.0-vendor.tar.gz/funty
   Vendoring futures v0.3.30 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-0.3.30) to sendme-0.16.0-vendor.tar.gz/futures
   Vendoring futures-buffered v0.2.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-buffered-0.2.8) to sendme-0.16.0-vendor.tar.gz/futures-buffered
   Vendoring futures-channel v0.3.30 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-channel-0.3.30) to sendme-0.16.0-vendor.tar.gz/futures-channel
   Vendoring futures-concurrency v7.6.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-concurrency-7.6.1) to sendme-0.16.0-vendor.tar.gz/futures-concurrency
   Vendoring futures-core v0.3.30 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-core-0.3.30) to sendme-0.16.0-vendor.tar.gz/futures-core
   Vendoring futures-executor v0.3.30 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-executor-0.3.30) to sendme-0.16.0-vendor.tar.gz/futures-executor
   Vendoring futures-io v0.3.30 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-io-0.3.30) to sendme-0.16.0-vendor.tar.gz/futures-io
   Vendoring futures-lite v1.13.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-lite-1.13.0) to sendme-0.16.0-vendor.tar.gz/futures-lite-1.13.0
   Vendoring futures-lite v2.3.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-lite-2.3.0) to sendme-0.16.0-vendor.tar.gz/futures-lite
   Vendoring futures-macro v0.3.30 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-macro-0.3.30) to sendme-0.16.0-vendor.tar.gz/futures-macro
   Vendoring futures-sink v0.3.30 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-sink-0.3.30) to sendme-0.16.0-vendor.tar.gz/futures-sink
   Vendoring futures-task v0.3.30 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-task-0.3.30) to sendme-0.16.0-vendor.tar.gz/futures-task
   Vendoring futures-timer v3.0.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-timer-3.0.3) to sendme-0.16.0-vendor.tar.gz/futures-timer
   Vendoring futures-util v0.3.30 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/futures-util-0.3.30) to sendme-0.16.0-vendor.tar.gz/futures-util
   Vendoring genawaiter v0.99.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/genawaiter-0.99.1) to sendme-0.16.0-vendor.tar.gz/genawaiter
   Vendoring genawaiter-macro v0.99.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/genawaiter-macro-0.99.1) to sendme-0.16.0-vendor.tar.gz/genawaiter-macro
   Vendoring genawaiter-proc-macro v0.99.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/genawaiter-proc-macro-0.99.1) to sendme-0.16.0-vendor.tar.gz/genawaiter-proc-macro
   Vendoring generic-array v0.14.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/generic-array-0.14.7) to sendme-0.16.0-vendor.tar.gz/generic-array
   Vendoring getrandom v0.2.15 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/getrandom-0.2.15) to sendme-0.16.0-vendor.tar.gz/getrandom
   Vendoring gimli v0.31.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/gimli-0.31.0) to sendme-0.16.0-vendor.tar.gz/gimli
   Vendoring glob v0.3.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/glob-0.3.1) to sendme-0.16.0-vendor.tar.gz/glob
   Vendoring governor v0.6.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/governor-0.6.3) to sendme-0.16.0-vendor.tar.gz/governor
   Vendoring group v0.13.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/group-0.13.0) to sendme-0.16.0-vendor.tar.gz/group
   Vendoring h2 v0.3.26 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/h2-0.3.26) to sendme-0.16.0-vendor.tar.gz/h2
   Vendoring hashbrown v0.14.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hashbrown-0.14.5) to sendme-0.16.0-vendor.tar.gz/hashbrown
   Vendoring heck v0.5.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/heck-0.5.0) to sendme-0.16.0-vendor.tar.gz/heck
   Vendoring hermit-abi v0.3.9 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hermit-abi-0.3.9) to sendme-0.16.0-vendor.tar.gz/hermit-abi
   Vendoring hex v0.4.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hex-0.4.3) to sendme-0.16.0-vendor.tar.gz/hex
   Vendoring hickory-proto v0.25.0-alpha.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hickory-proto-0.25.0-alpha.2) to sendme-0.16.0-vendor.tar.gz/hickory-proto
   Vendoring hickory-resolver v0.25.0-alpha.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hickory-resolver-0.25.0-alpha.2) to sendme-0.16.0-vendor.tar.gz/hickory-resolver
   Vendoring hmac v0.12.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hmac-0.12.1) to sendme-0.16.0-vendor.tar.gz/hmac
   Vendoring hmac-sha1 v0.2.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hmac-sha1-0.2.2) to sendme-0.16.0-vendor.tar.gz/hmac-sha1
   Vendoring hmac-sha256 v1.1.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hmac-sha256-1.1.7) to sendme-0.16.0-vendor.tar.gz/hmac-sha256
   Vendoring hostname v0.3.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hostname-0.3.1) to sendme-0.16.0-vendor.tar.gz/hostname
   Vendoring hostname-validator v1.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hostname-validator-1.1.1) to sendme-0.16.0-vendor.tar.gz/hostname-validator
   Vendoring http v0.2.12 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/http-0.2.12) to sendme-0.16.0-vendor.tar.gz/http-0.2.12
   Vendoring http v1.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/http-1.1.0) to sendme-0.16.0-vendor.tar.gz/http
   Vendoring http-body v0.4.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/http-body-0.4.6) to sendme-0.16.0-vendor.tar.gz/http-body-0.4.6
   Vendoring http-body v1.0.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/http-body-1.0.1) to sendme-0.16.0-vendor.tar.gz/http-body
   Vendoring http-body-util v0.1.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/http-body-util-0.1.2) to sendme-0.16.0-vendor.tar.gz/http-body-util
   Vendoring httparse v1.9.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/httparse-1.9.4) to sendme-0.16.0-vendor.tar.gz/httparse
   Vendoring httpdate v1.0.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/httpdate-1.0.3) to sendme-0.16.0-vendor.tar.gz/httpdate
   Vendoring hyper v0.14.30 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hyper-0.14.30) to sendme-0.16.0-vendor.tar.gz/hyper-0.14.30
   Vendoring hyper v1.4.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hyper-1.4.1) to sendme-0.16.0-vendor.tar.gz/hyper
   Vendoring hyper-rustls v0.27.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hyper-rustls-0.27.3) to sendme-0.16.0-vendor.tar.gz/hyper-rustls
   Vendoring hyper-util v0.1.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/hyper-util-0.1.8) to sendme-0.16.0-vendor.tar.gz/hyper-util
   Vendoring iana-time-zone v0.1.61 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/iana-time-zone-0.1.61) to sendme-0.16.0-vendor.tar.gz/iana-time-zone
   Vendoring iana-time-zone-haiku v0.1.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/iana-time-zone-haiku-0.1.2) to sendme-0.16.0-vendor.tar.gz/iana-time-zone-haiku
   Vendoring idna v0.5.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/idna-0.5.0) to sendme-0.16.0-vendor.tar.gz/idna
   Vendoring igd-next v0.14.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/igd-next-0.14.3) to sendme-0.16.0-vendor.tar.gz/igd-next
   Vendoring indexmap v2.5.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/indexmap-2.5.0) to sendme-0.16.0-vendor.tar.gz/indexmap
   Vendoring indicatif v0.17.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/indicatif-0.17.8) to sendme-0.16.0-vendor.tar.gz/indicatif
   Vendoring inout v0.1.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/inout-0.1.3) to sendme-0.16.0-vendor.tar.gz/inout
   Vendoring inplace-vec-builder v0.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/inplace-vec-builder-0.1.1) to sendme-0.16.0-vendor.tar.gz/inplace-vec-builder
   Vendoring instant v0.1.13 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/instant-0.1.13) to sendme-0.16.0-vendor.tar.gz/instant
   Vendoring ipconfig v0.3.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ipconfig-0.3.2) to sendme-0.16.0-vendor.tar.gz/ipconfig
   Vendoring ipnet v2.10.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ipnet-2.10.0) to sendme-0.16.0-vendor.tar.gz/ipnet
   Vendoring iroh-base v0.25.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/iroh-base-0.25.0) to sendme-0.16.0-vendor.tar.gz/iroh-base
   Vendoring iroh-blake3 v1.4.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/iroh-blake3-1.4.5) to sendme-0.16.0-vendor.tar.gz/iroh-blake3
   Vendoring iroh-blobs v0.25.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/iroh-blobs-0.25.0) to sendme-0.16.0-vendor.tar.gz/iroh-blobs
   Vendoring iroh-io v0.6.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/iroh-io-0.6.1) to sendme-0.16.0-vendor.tar.gz/iroh-io
   Vendoring iroh-metrics v0.25.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/iroh-metrics-0.25.0) to sendme-0.16.0-vendor.tar.gz/iroh-metrics
   Vendoring iroh-net v0.25.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/iroh-net-0.25.0) to sendme-0.16.0-vendor.tar.gz/iroh-net
   Vendoring iroh-quinn v0.11.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/iroh-quinn-0.11.3) to sendme-0.16.0-vendor.tar.gz/iroh-quinn
   Vendoring iroh-quinn-proto v0.11.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/iroh-quinn-proto-0.11.6) to sendme-0.16.0-vendor.tar.gz/iroh-quinn-proto
   Vendoring iroh-quinn-udp v0.5.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/iroh-quinn-udp-0.5.4) to sendme-0.16.0-vendor.tar.gz/iroh-quinn-udp
   Vendoring is_terminal_polyfill v1.70.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/is_terminal_polyfill-1.70.1) to sendme-0.16.0-vendor.tar.gz/is_terminal_polyfill
   Vendoring itoa v1.0.11 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/itoa-1.0.11) to sendme-0.16.0-vendor.tar.gz/itoa
   Vendoring jni v0.19.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/jni-0.19.0) to sendme-0.16.0-vendor.tar.gz/jni
   Vendoring jni-sys v0.3.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/jni-sys-0.3.0) to sendme-0.16.0-vendor.tar.gz/jni-sys
   Vendoring js-sys v0.3.70 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/js-sys-0.3.70) to sendme-0.16.0-vendor.tar.gz/js-sys
   Vendoring lazy_static v1.5.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/lazy_static-1.5.0) to sendme-0.16.0-vendor.tar.gz/lazy_static
   Vendoring libc v0.2.158 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/libc-0.2.158) to sendme-0.16.0-vendor.tar.gz/libc
   Vendoring libm v0.2.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/libm-0.2.8) to sendme-0.16.0-vendor.tar.gz/libm
   Vendoring linked-hash-map v0.5.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/linked-hash-map-0.5.6) to sendme-0.16.0-vendor.tar.gz/linked-hash-map
   Vendoring linux-raw-sys v0.4.14 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/linux-raw-sys-0.4.14) to sendme-0.16.0-vendor.tar.gz/linux-raw-sys
   Vendoring litrs v0.4.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/litrs-0.4.1) to sendme-0.16.0-vendor.tar.gz/litrs
   Vendoring lock_api v0.4.12 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/lock_api-0.4.12) to sendme-0.16.0-vendor.tar.gz/lock_api
   Vendoring log v0.4.22 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/log-0.4.22) to sendme-0.16.0-vendor.tar.gz/log
   Vendoring lru v0.12.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/lru-0.12.4) to sendme-0.16.0-vendor.tar.gz/lru
   Vendoring lru-cache v0.1.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/lru-cache-0.1.2) to sendme-0.16.0-vendor.tar.gz/lru-cache
   Vendoring mainline v2.0.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/mainline-2.0.1) to sendme-0.16.0-vendor.tar.gz/mainline
   Vendoring match_cfg v0.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/match_cfg-0.1.0) to sendme-0.16.0-vendor.tar.gz/match_cfg
   Vendoring matchers v0.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/matchers-0.1.0) to sendme-0.16.0-vendor.tar.gz/matchers
   Vendoring md5 v0.7.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/md5-0.7.0) to sendme-0.16.0-vendor.tar.gz/md5
   Vendoring memalloc v0.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/memalloc-0.1.0) to sendme-0.16.0-vendor.tar.gz/memalloc
   Vendoring memchr v2.7.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/memchr-2.7.4) to sendme-0.16.0-vendor.tar.gz/memchr
   Vendoring mime v0.3.17 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/mime-0.3.17) to sendme-0.16.0-vendor.tar.gz/mime
   Vendoring minimal-lexical v0.2.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/minimal-lexical-0.2.1) to sendme-0.16.0-vendor.tar.gz/minimal-lexical
   Vendoring miniz_oxide v0.8.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/miniz_oxide-0.8.0) to sendme-0.16.0-vendor.tar.gz/miniz_oxide
   Vendoring mio v1.0.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/mio-1.0.2) to sendme-0.16.0-vendor.tar.gz/mio
   Vendoring nanorand v0.7.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/nanorand-0.7.0) to sendme-0.16.0-vendor.tar.gz/nanorand
   Vendoring netdev v0.30.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/netdev-0.30.0) to sendme-0.16.0-vendor.tar.gz/netdev
   Vendoring netlink-packet-core v0.7.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/netlink-packet-core-0.7.0) to sendme-0.16.0-vendor.tar.gz/netlink-packet-core
   Vendoring netlink-packet-route v0.17.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/netlink-packet-route-0.17.1) to sendme-0.16.0-vendor.tar.gz/netlink-packet-route
   Vendoring netlink-packet-utils v0.5.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/netlink-packet-utils-0.5.2) to sendme-0.16.0-vendor.tar.gz/netlink-packet-utils
   Vendoring netlink-proto v0.11.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/netlink-proto-0.11.3) to sendme-0.16.0-vendor.tar.gz/netlink-proto
   Vendoring netlink-sys v0.8.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/netlink-sys-0.8.6) to sendme-0.16.0-vendor.tar.gz/netlink-sys
   Vendoring nix v0.26.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/nix-0.26.4) to sendme-0.16.0-vendor.tar.gz/nix-0.26.4
   Vendoring nix v0.29.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/nix-0.29.0) to sendme-0.16.0-vendor.tar.gz/nix
   Vendoring no-std-compat v0.4.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/no-std-compat-0.4.1) to sendme-0.16.0-vendor.tar.gz/no-std-compat
   Vendoring no-std-net v0.6.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/no-std-net-0.6.0) to sendme-0.16.0-vendor.tar.gz/no-std-net
   Vendoring nom v7.1.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/nom-7.1.3) to sendme-0.16.0-vendor.tar.gz/nom
   Vendoring nonzero_ext v0.3.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/nonzero_ext-0.3.0) to sendme-0.16.0-vendor.tar.gz/nonzero_ext
   Vendoring nu-ansi-term v0.46.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/nu-ansi-term-0.46.0) to sendme-0.16.0-vendor.tar.gz/nu-ansi-term
   Vendoring num-bigint v0.4.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/num-bigint-0.4.6) to sendme-0.16.0-vendor.tar.gz/num-bigint
   Vendoring num-bigint-dig v0.8.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/num-bigint-dig-0.8.4) to sendme-0.16.0-vendor.tar.gz/num-bigint-dig
   Vendoring num-conv v0.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/num-conv-0.1.0) to sendme-0.16.0-vendor.tar.gz/num-conv
   Vendoring num-integer v0.1.46 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/num-integer-0.1.46) to sendme-0.16.0-vendor.tar.gz/num-integer
   Vendoring num-iter v0.1.45 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/num-iter-0.1.45) to sendme-0.16.0-vendor.tar.gz/num-iter
   Vendoring num-traits v0.2.19 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/num-traits-0.2.19) to sendme-0.16.0-vendor.tar.gz/num-traits
   Vendoring num_cpus v1.16.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/num_cpus-1.16.0) to sendme-0.16.0-vendor.tar.gz/num_cpus
   Vendoring num_enum v0.7.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/num_enum-0.7.3) to sendme-0.16.0-vendor.tar.gz/num_enum
   Vendoring num_enum_derive v0.7.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/num_enum_derive-0.7.3) to sendme-0.16.0-vendor.tar.gz/num_enum_derive
   Vendoring number_prefix v0.4.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/number_prefix-0.4.0) to sendme-0.16.0-vendor.tar.gz/number_prefix
   Vendoring object v0.36.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/object-0.36.4) to sendme-0.16.0-vendor.tar.gz/object
   Vendoring oid-registry v0.7.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/oid-registry-0.7.1) to sendme-0.16.0-vendor.tar.gz/oid-registry
   Vendoring once_cell v1.19.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/once_cell-1.19.0) to sendme-0.16.0-vendor.tar.gz/once_cell
   Vendoring oneshot v0.1.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/oneshot-0.1.8) to sendme-0.16.0-vendor.tar.gz/oneshot
   Vendoring opaque-debug v0.3.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/opaque-debug-0.3.1) to sendme-0.16.0-vendor.tar.gz/opaque-debug
   Vendoring openssl-probe v0.1.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/openssl-probe-0.1.5) to sendme-0.16.0-vendor.tar.gz/openssl-probe
   Vendoring os_pipe v1.2.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/os_pipe-1.2.1) to sendme-0.16.0-vendor.tar.gz/os_pipe
   Vendoring overload v0.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/overload-0.1.1) to sendme-0.16.0-vendor.tar.gz/overload
   Vendoring p256 v0.13.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/p256-0.13.2) to sendme-0.16.0-vendor.tar.gz/p256
   Vendoring p384 v0.13.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/p384-0.13.0) to sendme-0.16.0-vendor.tar.gz/p384
   Vendoring p521 v0.13.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/p521-0.13.3) to sendme-0.16.0-vendor.tar.gz/p521
   Vendoring parking v2.2.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/parking-2.2.1) to sendme-0.16.0-vendor.tar.gz/parking
   Vendoring parking_lot v0.12.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/parking_lot-0.12.3) to sendme-0.16.0-vendor.tar.gz/parking_lot
   Vendoring parking_lot_core v0.9.10 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/parking_lot_core-0.9.10) to sendme-0.16.0-vendor.tar.gz/parking_lot_core
   Vendoring paste v1.0.15 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/paste-1.0.15) to sendme-0.16.0-vendor.tar.gz/paste
   Vendoring pem v3.0.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pem-3.0.4) to sendme-0.16.0-vendor.tar.gz/pem
   Vendoring pem-rfc7468 v0.7.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pem-rfc7468-0.7.0) to sendme-0.16.0-vendor.tar.gz/pem-rfc7468
   Vendoring percent-encoding v2.3.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/percent-encoding-2.3.1) to sendme-0.16.0-vendor.tar.gz/percent-encoding
   Vendoring pest v2.7.12 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pest-2.7.12) to sendme-0.16.0-vendor.tar.gz/pest
   Vendoring pest_derive v2.7.12 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pest_derive-2.7.12) to sendme-0.16.0-vendor.tar.gz/pest_derive
   Vendoring pest_generator v2.7.12 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pest_generator-2.7.12) to sendme-0.16.0-vendor.tar.gz/pest_generator
   Vendoring pest_meta v2.7.12 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pest_meta-2.7.12) to sendme-0.16.0-vendor.tar.gz/pest_meta
   Vendoring pin-project v1.1.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pin-project-1.1.5) to sendme-0.16.0-vendor.tar.gz/pin-project
   Vendoring pin-project-internal v1.1.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pin-project-internal-1.1.5) to sendme-0.16.0-vendor.tar.gz/pin-project-internal
   Vendoring pin-project-lite v0.2.14 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pin-project-lite-0.2.14) to sendme-0.16.0-vendor.tar.gz/pin-project-lite
   Vendoring pin-utils v0.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pin-utils-0.1.0) to sendme-0.16.0-vendor.tar.gz/pin-utils
   Vendoring pkarr v2.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pkarr-2.2.0) to sendme-0.16.0-vendor.tar.gz/pkarr
   Vendoring pkcs1 v0.7.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pkcs1-0.7.5) to sendme-0.16.0-vendor.tar.gz/pkcs1
   Vendoring pkcs8 v0.10.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pkcs8-0.10.2) to sendme-0.16.0-vendor.tar.gz/pkcs8
   Vendoring pnet_base v0.34.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pnet_base-0.34.0) to sendme-0.16.0-vendor.tar.gz/pnet_base
   Vendoring pnet_macros v0.34.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pnet_macros-0.34.0) to sendme-0.16.0-vendor.tar.gz/pnet_macros
   Vendoring pnet_macros_support v0.34.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pnet_macros_support-0.34.0) to sendme-0.16.0-vendor.tar.gz/pnet_macros_support
   Vendoring pnet_packet v0.34.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/pnet_packet-0.34.0) to sendme-0.16.0-vendor.tar.gz/pnet_packet
   Vendoring poly1305 v0.8.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/poly1305-0.8.0) to sendme-0.16.0-vendor.tar.gz/poly1305
   Vendoring portable-atomic v1.7.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/portable-atomic-1.7.0) to sendme-0.16.0-vendor.tar.gz/portable-atomic
   Vendoring positioned-io v0.3.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/positioned-io-0.3.3) to sendme-0.16.0-vendor.tar.gz/positioned-io
   Vendoring postcard v1.0.10 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/postcard-1.0.10) to sendme-0.16.0-vendor.tar.gz/postcard
   Vendoring postcard-derive v0.1.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/postcard-derive-0.1.2) to sendme-0.16.0-vendor.tar.gz/postcard-derive
   Vendoring powerfmt v0.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/powerfmt-0.2.0) to sendme-0.16.0-vendor.tar.gz/powerfmt
   Vendoring ppv-lite86 v0.2.20 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ppv-lite86-0.2.20) to sendme-0.16.0-vendor.tar.gz/ppv-lite86
   Vendoring precis-core v0.1.10 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/precis-core-0.1.10) to sendme-0.16.0-vendor.tar.gz/precis-core
   Vendoring precis-profiles v0.1.11 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/precis-profiles-0.1.11) to sendme-0.16.0-vendor.tar.gz/precis-profiles
   Vendoring precis-tools v0.1.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/precis-tools-0.1.8) to sendme-0.16.0-vendor.tar.gz/precis-tools
   Vendoring primeorder v0.13.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/primeorder-0.13.6) to sendme-0.16.0-vendor.tar.gz/primeorder
   Vendoring proc-macro-crate v3.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/proc-macro-crate-3.2.0) to sendme-0.16.0-vendor.tar.gz/proc-macro-crate
   Vendoring proc-macro-error v0.4.12 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/proc-macro-error-0.4.12) to sendme-0.16.0-vendor.tar.gz/proc-macro-error
   Vendoring proc-macro-error-attr v0.4.12 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/proc-macro-error-attr-0.4.12) to sendme-0.16.0-vendor.tar.gz/proc-macro-error-attr
   Vendoring proc-macro-hack v0.5.20+deprecated (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/proc-macro-hack-0.5.20+deprecated) to sendme-0.16.0-vendor.tar.gz/proc-macro-hack
   Vendoring proc-macro2 v1.0.86 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/proc-macro2-1.0.86) to sendme-0.16.0-vendor.tar.gz/proc-macro2
   Vendoring prometheus-client v0.22.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/prometheus-client-0.22.3) to sendme-0.16.0-vendor.tar.gz/prometheus-client
   Vendoring prometheus-client-derive-encode v0.4.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/prometheus-client-derive-encode-0.4.2) to sendme-0.16.0-vendor.tar.gz/prometheus-client-derive-encode
   Vendoring quanta v0.12.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/quanta-0.12.3) to sendme-0.16.0-vendor.tar.gz/quanta
   Vendoring quick-error v1.2.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/quick-error-1.2.3) to sendme-0.16.0-vendor.tar.gz/quick-error
   Vendoring quinn v0.11.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/quinn-0.11.5) to sendme-0.16.0-vendor.tar.gz/quinn
   Vendoring quinn-proto v0.11.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/quinn-proto-0.11.8) to sendme-0.16.0-vendor.tar.gz/quinn-proto
   Vendoring quinn-udp v0.5.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/quinn-udp-0.5.5) to sendme-0.16.0-vendor.tar.gz/quinn-udp
   Vendoring quote v1.0.37 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/quote-1.0.37) to sendme-0.16.0-vendor.tar.gz/quote
   Vendoring quoted-string-parser v0.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/quoted-string-parser-0.1.0) to sendme-0.16.0-vendor.tar.gz/quoted-string-parser
   Vendoring radium v0.7.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/radium-0.7.0) to sendme-0.16.0-vendor.tar.gz/radium
   Vendoring rand v0.8.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rand-0.8.5) to sendme-0.16.0-vendor.tar.gz/rand
   Vendoring rand_chacha v0.3.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rand_chacha-0.3.1) to sendme-0.16.0-vendor.tar.gz/rand_chacha
   Vendoring rand_core v0.6.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rand_core-0.6.4) to sendme-0.16.0-vendor.tar.gz/rand_core
   Vendoring range-collections v0.4.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/range-collections-0.4.5) to sendme-0.16.0-vendor.tar.gz/range-collections
   Vendoring raw-cpuid v11.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/raw-cpuid-11.1.0) to sendme-0.16.0-vendor.tar.gz/raw-cpuid
   Vendoring rcgen v0.12.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rcgen-0.12.1) to sendme-0.16.0-vendor.tar.gz/rcgen
   Vendoring redb v1.5.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/redb-1.5.1) to sendme-0.16.0-vendor.tar.gz/redb-1.5.1
   Vendoring redb v2.1.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/redb-2.1.3) to sendme-0.16.0-vendor.tar.gz/redb
   Vendoring redox_syscall v0.5.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/redox_syscall-0.5.4) to sendme-0.16.0-vendor.tar.gz/redox_syscall
   Vendoring ref-cast v1.0.23 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ref-cast-1.0.23) to sendme-0.16.0-vendor.tar.gz/ref-cast
   Vendoring ref-cast-impl v1.0.23 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ref-cast-impl-1.0.23) to sendme-0.16.0-vendor.tar.gz/ref-cast-impl
   Vendoring reflink-copy v0.1.19 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/reflink-copy-0.1.19) to sendme-0.16.0-vendor.tar.gz/reflink-copy
   Vendoring regex v1.10.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/regex-1.10.6) to sendme-0.16.0-vendor.tar.gz/regex
   Vendoring regex-automata v0.1.10 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/regex-automata-0.1.10) to sendme-0.16.0-vendor.tar.gz/regex-automata-0.1.10
   Vendoring regex-automata v0.4.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/regex-automata-0.4.7) to sendme-0.16.0-vendor.tar.gz/regex-automata
   Vendoring regex-lite v0.1.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/regex-lite-0.1.6) to sendme-0.16.0-vendor.tar.gz/regex-lite
   Vendoring regex-syntax v0.6.29 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/regex-syntax-0.6.29) to sendme-0.16.0-vendor.tar.gz/regex-syntax-0.6.29
   Vendoring regex-syntax v0.8.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/regex-syntax-0.8.4) to sendme-0.16.0-vendor.tar.gz/regex-syntax
   Vendoring reqwest v0.12.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/reqwest-0.12.7) to sendme-0.16.0-vendor.tar.gz/reqwest
   Vendoring resolv-conf v0.7.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/resolv-conf-0.7.0) to sendme-0.16.0-vendor.tar.gz/resolv-conf
   Vendoring rfc6979 v0.4.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rfc6979-0.4.0) to sendme-0.16.0-vendor.tar.gz/rfc6979
   Vendoring ring v0.17.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ring-0.17.8) to sendme-0.16.0-vendor.tar.gz/ring
   Vendoring rsa v0.9.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rsa-0.9.6) to sendme-0.16.0-vendor.tar.gz/rsa
   Vendoring rtnetlink v0.13.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rtnetlink-0.13.1) to sendme-0.16.0-vendor.tar.gz/rtnetlink
   Vendoring rustc-demangle v0.1.24 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rustc-demangle-0.1.24) to sendme-0.16.0-vendor.tar.gz/rustc-demangle
   Vendoring rustc-hash v2.0.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rustc-hash-2.0.0) to sendme-0.16.0-vendor.tar.gz/rustc-hash
   Vendoring rustc_version v0.4.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rustc_version-0.4.1) to sendme-0.16.0-vendor.tar.gz/rustc_version
   Vendoring rusticata-macros v4.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rusticata-macros-4.1.0) to sendme-0.16.0-vendor.tar.gz/rusticata-macros
   Vendoring rustix v0.38.37 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rustix-0.38.37) to sendme-0.16.0-vendor.tar.gz/rustix
   Vendoring rustls v0.23.13 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rustls-0.23.13) to sendme-0.16.0-vendor.tar.gz/rustls
   Vendoring rustls-native-certs v0.7.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rustls-native-certs-0.7.3) to sendme-0.16.0-vendor.tar.gz/rustls-native-certs
   Vendoring rustls-pemfile v2.1.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rustls-pemfile-2.1.3) to sendme-0.16.0-vendor.tar.gz/rustls-pemfile
   Vendoring rustls-pki-types v1.8.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rustls-pki-types-1.8.0) to sendme-0.16.0-vendor.tar.gz/rustls-pki-types
   Vendoring rustls-platform-verifier v0.3.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rustls-platform-verifier-0.3.4) to sendme-0.16.0-vendor.tar.gz/rustls-platform-verifier
   Vendoring rustls-platform-verifier-android v0.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rustls-platform-verifier-android-0.1.1) to sendme-0.16.0-vendor.tar.gz/rustls-platform-verifier-android
   Vendoring rustls-webpki v0.102.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rustls-webpki-0.102.8) to sendme-0.16.0-vendor.tar.gz/rustls-webpki
   Vendoring rustversion v1.0.17 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/rustversion-1.0.17) to sendme-0.16.0-vendor.tar.gz/rustversion
   Vendoring ryu v1.0.18 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ryu-1.0.18) to sendme-0.16.0-vendor.tar.gz/ryu
   Vendoring salsa20 v0.10.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/salsa20-0.10.2) to sendme-0.16.0-vendor.tar.gz/salsa20
   Vendoring same-file v1.0.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/same-file-1.0.6) to sendme-0.16.0-vendor.tar.gz/same-file
   Vendoring schannel v0.1.24 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/schannel-0.1.24) to sendme-0.16.0-vendor.tar.gz/schannel
   Vendoring scopeguard v1.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/scopeguard-1.2.0) to sendme-0.16.0-vendor.tar.gz/scopeguard
   Vendoring sec1 v0.7.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/sec1-0.7.3) to sendme-0.16.0-vendor.tar.gz/sec1
   Vendoring security-framework v2.11.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/security-framework-2.11.1) to sendme-0.16.0-vendor.tar.gz/security-framework
   Vendoring security-framework-sys v2.11.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/security-framework-sys-2.11.1) to sendme-0.16.0-vendor.tar.gz/security-framework-sys
   Vendoring self_cell v1.0.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/self_cell-1.0.4) to sendme-0.16.0-vendor.tar.gz/self_cell
   Vendoring semver v1.0.23 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/semver-1.0.23) to sendme-0.16.0-vendor.tar.gz/semver
   Vendoring serde v1.0.210 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/serde-1.0.210) to sendme-0.16.0-vendor.tar.gz/serde
   Vendoring serde-error v0.1.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/serde-error-0.1.2) to sendme-0.16.0-vendor.tar.gz/serde-error
   Vendoring serde_bencode v0.2.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/serde_bencode-0.2.4) to sendme-0.16.0-vendor.tar.gz/serde_bencode
   Vendoring serde_bytes v0.11.15 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/serde_bytes-0.11.15) to sendme-0.16.0-vendor.tar.gz/serde_bytes
   Vendoring serde_derive v1.0.210 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/serde_derive-1.0.210) to sendme-0.16.0-vendor.tar.gz/serde_derive
   Vendoring serde_json v1.0.128 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/serde_json-1.0.128) to sendme-0.16.0-vendor.tar.gz/serde_json
   Vendoring serde_urlencoded v0.7.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/serde_urlencoded-0.7.1) to sendme-0.16.0-vendor.tar.gz/serde_urlencoded
   Vendoring serdect v0.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/serdect-0.2.0) to sendme-0.16.0-vendor.tar.gz/serdect
   Vendoring sha1 v0.10.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/sha1-0.10.6) to sendme-0.16.0-vendor.tar.gz/sha1
   Vendoring sha1_smol v1.0.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/sha1_smol-1.0.1) to sendme-0.16.0-vendor.tar.gz/sha1_smol
   Vendoring sha2 v0.10.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/sha2-0.10.8) to sendme-0.16.0-vendor.tar.gz/sha2
   Vendoring sharded-slab v0.1.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/sharded-slab-0.1.7) to sendme-0.16.0-vendor.tar.gz/sharded-slab
   Vendoring shared_child v1.0.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/shared_child-1.0.1) to sendme-0.16.0-vendor.tar.gz/shared_child
   Vendoring shlex v1.3.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/shlex-1.3.0) to sendme-0.16.0-vendor.tar.gz/shlex
   Vendoring signal-hook-registry v1.4.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/signal-hook-registry-1.4.2) to sendme-0.16.0-vendor.tar.gz/signal-hook-registry
   Vendoring signature v2.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/signature-2.2.0) to sendme-0.16.0-vendor.tar.gz/signature
   Vendoring simple-dns v0.6.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/simple-dns-0.6.2) to sendme-0.16.0-vendor.tar.gz/simple-dns
   Vendoring slab v0.4.9 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/slab-0.4.9) to sendme-0.16.0-vendor.tar.gz/slab
   Vendoring smallvec v1.13.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/smallvec-1.13.2) to sendme-0.16.0-vendor.tar.gz/smallvec
   Vendoring socket2 v0.5.7 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/socket2-0.5.7) to sendme-0.16.0-vendor.tar.gz/socket2
   Vendoring spin v0.9.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/spin-0.9.8) to sendme-0.16.0-vendor.tar.gz/spin
   Vendoring spinning_top v0.3.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/spinning_top-0.3.0) to sendme-0.16.0-vendor.tar.gz/spinning_top
   Vendoring spki v0.7.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/spki-0.7.3) to sendme-0.16.0-vendor.tar.gz/spki
   Vendoring ssh-cipher v0.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ssh-cipher-0.2.0) to sendme-0.16.0-vendor.tar.gz/ssh-cipher
   Vendoring ssh-encoding v0.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ssh-encoding-0.2.0) to sendme-0.16.0-vendor.tar.gz/ssh-encoding
   Vendoring ssh-key v0.6.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ssh-key-0.6.6) to sendme-0.16.0-vendor.tar.gz/ssh-key
   Vendoring strsim v0.11.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/strsim-0.11.1) to sendme-0.16.0-vendor.tar.gz/strsim
   Vendoring struct_iterable v0.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/struct_iterable-0.1.1) to sendme-0.16.0-vendor.tar.gz/struct_iterable
   Vendoring struct_iterable_derive v0.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/struct_iterable_derive-0.1.0) to sendme-0.16.0-vendor.tar.gz/struct_iterable_derive
   Vendoring struct_iterable_internal v0.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/struct_iterable_internal-0.1.1) to sendme-0.16.0-vendor.tar.gz/struct_iterable_internal
   Vendoring strum v0.26.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/strum-0.26.3) to sendme-0.16.0-vendor.tar.gz/strum
   Vendoring strum_macros v0.26.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/strum_macros-0.26.4) to sendme-0.16.0-vendor.tar.gz/strum_macros
   Vendoring stun-rs v0.1.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/stun-rs-0.1.8) to sendme-0.16.0-vendor.tar.gz/stun-rs
   Vendoring subtle v2.6.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/subtle-2.6.1) to sendme-0.16.0-vendor.tar.gz/subtle
   Vendoring surge-ping v0.8.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/surge-ping-0.8.1) to sendme-0.16.0-vendor.tar.gz/surge-ping
   Vendoring syn v1.0.109 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/syn-1.0.109) to sendme-0.16.0-vendor.tar.gz/syn-1.0.109
   Vendoring syn v2.0.77 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/syn-2.0.77) to sendme-0.16.0-vendor.tar.gz/syn
   Vendoring syn-mid v0.5.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/syn-mid-0.5.4) to sendme-0.16.0-vendor.tar.gz/syn-mid
   Vendoring sync_wrapper v1.0.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/sync_wrapper-1.0.1) to sendme-0.16.0-vendor.tar.gz/sync_wrapper
   Vendoring synstructure v0.13.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/synstructure-0.13.1) to sendme-0.16.0-vendor.tar.gz/synstructure
   Vendoring system-configuration v0.6.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/system-configuration-0.6.1) to sendme-0.16.0-vendor.tar.gz/system-configuration
   Vendoring system-configuration-sys v0.6.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/system-configuration-sys-0.6.0) to sendme-0.16.0-vendor.tar.gz/system-configuration-sys
   Vendoring tap v1.0.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tap-1.0.1) to sendme-0.16.0-vendor.tar.gz/tap
   Vendoring tempfile v3.12.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tempfile-3.12.0) to sendme-0.16.0-vendor.tar.gz/tempfile
   Vendoring thiserror v1.0.63 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/thiserror-1.0.63) to sendme-0.16.0-vendor.tar.gz/thiserror
   Vendoring thiserror-impl v1.0.63 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/thiserror-impl-1.0.63) to sendme-0.16.0-vendor.tar.gz/thiserror-impl
   Vendoring thread_local v1.1.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/thread_local-1.1.8) to sendme-0.16.0-vendor.tar.gz/thread_local
   Vendoring time v0.3.36 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/time-0.3.36) to sendme-0.16.0-vendor.tar.gz/time
   Vendoring time-core v0.1.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/time-core-0.1.2) to sendme-0.16.0-vendor.tar.gz/time-core
   Vendoring time-macros v0.2.18 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/time-macros-0.2.18) to sendme-0.16.0-vendor.tar.gz/time-macros
   Vendoring tinyvec v1.8.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tinyvec-1.8.0) to sendme-0.16.0-vendor.tar.gz/tinyvec
   Vendoring tinyvec_macros v0.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tinyvec_macros-0.1.1) to sendme-0.16.0-vendor.tar.gz/tinyvec_macros
   Vendoring tokio v1.40.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tokio-1.40.0) to sendme-0.16.0-vendor.tar.gz/tokio
   Vendoring tokio-macros v2.4.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tokio-macros-2.4.0) to sendme-0.16.0-vendor.tar.gz/tokio-macros
   Vendoring tokio-rustls v0.26.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tokio-rustls-0.26.0) to sendme-0.16.0-vendor.tar.gz/tokio-rustls
   Vendoring tokio-tungstenite v0.21.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tokio-tungstenite-0.21.0) to sendme-0.16.0-vendor.tar.gz/tokio-tungstenite
   Vendoring tokio-tungstenite-wasm v0.3.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tokio-tungstenite-wasm-0.3.1) to sendme-0.16.0-vendor.tar.gz/tokio-tungstenite-wasm
   Vendoring tokio-util v0.7.12 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tokio-util-0.7.12) to sendme-0.16.0-vendor.tar.gz/tokio-util
   Vendoring toml_datetime v0.6.8 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/toml_datetime-0.6.8) to sendme-0.16.0-vendor.tar.gz/toml_datetime
   Vendoring toml_edit v0.22.20 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/toml_edit-0.22.20) to sendme-0.16.0-vendor.tar.gz/toml_edit
   Vendoring tower v0.4.13 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tower-0.4.13) to sendme-0.16.0-vendor.tar.gz/tower
   Vendoring tower-layer v0.3.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tower-layer-0.3.3) to sendme-0.16.0-vendor.tar.gz/tower-layer
   Vendoring tower-service v0.3.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tower-service-0.3.3) to sendme-0.16.0-vendor.tar.gz/tower-service
   Vendoring tracing v0.1.40 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tracing-0.1.40) to sendme-0.16.0-vendor.tar.gz/tracing
   Vendoring tracing-attributes v0.1.27 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tracing-attributes-0.1.27) to sendme-0.16.0-vendor.tar.gz/tracing-attributes
   Vendoring tracing-core v0.1.32 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tracing-core-0.1.32) to sendme-0.16.0-vendor.tar.gz/tracing-core
   Vendoring tracing-futures v0.2.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tracing-futures-0.2.5) to sendme-0.16.0-vendor.tar.gz/tracing-futures
   Vendoring tracing-log v0.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tracing-log-0.2.0) to sendme-0.16.0-vendor.tar.gz/tracing-log
   Vendoring tracing-subscriber v0.3.18 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tracing-subscriber-0.3.18) to sendme-0.16.0-vendor.tar.gz/tracing-subscriber
   Vendoring try-lock v0.2.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/try-lock-0.2.5) to sendme-0.16.0-vendor.tar.gz/try-lock
   Vendoring ttl_cache v0.5.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ttl_cache-0.5.1) to sendme-0.16.0-vendor.tar.gz/ttl_cache
   Vendoring tungstenite v0.21.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/tungstenite-0.21.0) to sendme-0.16.0-vendor.tar.gz/tungstenite
   Vendoring typenum v1.17.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/typenum-1.17.0) to sendme-0.16.0-vendor.tar.gz/typenum
   Vendoring ucd-parse v0.1.13 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ucd-parse-0.1.13) to sendme-0.16.0-vendor.tar.gz/ucd-parse
   Vendoring ucd-trie v0.1.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ucd-trie-0.1.6) to sendme-0.16.0-vendor.tar.gz/ucd-trie
   Vendoring unicode-bidi v0.3.15 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/unicode-bidi-0.3.15) to sendme-0.16.0-vendor.tar.gz/unicode-bidi
   Vendoring unicode-ident v1.0.13 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/unicode-ident-1.0.13) to sendme-0.16.0-vendor.tar.gz/unicode-ident
   Vendoring unicode-normalization v0.1.23 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/unicode-normalization-0.1.23) to sendme-0.16.0-vendor.tar.gz/unicode-normalization
   Vendoring unicode-width v0.1.13 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/unicode-width-0.1.13) to sendme-0.16.0-vendor.tar.gz/unicode-width
   Vendoring unicode-xid v0.2.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/unicode-xid-0.2.5) to sendme-0.16.0-vendor.tar.gz/unicode-xid
   Vendoring universal-hash v0.5.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/universal-hash-0.5.1) to sendme-0.16.0-vendor.tar.gz/universal-hash
   Vendoring untrusted v0.9.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/untrusted-0.9.0) to sendme-0.16.0-vendor.tar.gz/untrusted
   Vendoring ureq v2.10.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/ureq-2.10.1) to sendme-0.16.0-vendor.tar.gz/ureq
   Vendoring url v2.5.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/url-2.5.2) to sendme-0.16.0-vendor.tar.gz/url
   Vendoring utf-8 v0.7.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/utf-8-0.7.6) to sendme-0.16.0-vendor.tar.gz/utf-8
   Vendoring utf8parse v0.2.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/utf8parse-0.2.2) to sendme-0.16.0-vendor.tar.gz/utf8parse
   Vendoring valuable v0.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/valuable-0.1.0) to sendme-0.16.0-vendor.tar.gz/valuable
   Vendoring version_check v0.9.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/version_check-0.9.5) to sendme-0.16.0-vendor.tar.gz/version_check
   Vendoring waker-fn v1.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/waker-fn-1.2.0) to sendme-0.16.0-vendor.tar.gz/waker-fn
   Vendoring walkdir v2.5.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/walkdir-2.5.0) to sendme-0.16.0-vendor.tar.gz/walkdir
   Vendoring want v0.3.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/want-0.3.1) to sendme-0.16.0-vendor.tar.gz/want
   Vendoring wasi v0.11.0+wasi-snapshot-preview1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/wasi-0.11.0+wasi-snapshot-preview1) to sendme-0.16.0-vendor.tar.gz/wasi
   Vendoring wasm-bindgen v0.2.93 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/wasm-bindgen-0.2.93) to sendme-0.16.0-vendor.tar.gz/wasm-bindgen
   Vendoring wasm-bindgen-backend v0.2.93 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/wasm-bindgen-backend-0.2.93) to sendme-0.16.0-vendor.tar.gz/wasm-bindgen-backend
   Vendoring wasm-bindgen-futures v0.4.43 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/wasm-bindgen-futures-0.4.43) to sendme-0.16.0-vendor.tar.gz/wasm-bindgen-futures
   Vendoring wasm-bindgen-macro v0.2.93 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/wasm-bindgen-macro-0.2.93) to sendme-0.16.0-vendor.tar.gz/wasm-bindgen-macro
   Vendoring wasm-bindgen-macro-support v0.2.93 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/wasm-bindgen-macro-support-0.2.93) to sendme-0.16.0-vendor.tar.gz/wasm-bindgen-macro-support
   Vendoring wasm-bindgen-shared v0.2.93 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/wasm-bindgen-shared-0.2.93) to sendme-0.16.0-vendor.tar.gz/wasm-bindgen-shared
   Vendoring watchable v1.1.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/watchable-1.1.2) to sendme-0.16.0-vendor.tar.gz/watchable
   Vendoring web-sys v0.3.70 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/web-sys-0.3.70) to sendme-0.16.0-vendor.tar.gz/web-sys
   Vendoring webpki-roots v0.26.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/webpki-roots-0.26.5) to sendme-0.16.0-vendor.tar.gz/webpki-roots
   Vendoring widestring v1.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/widestring-1.1.0) to sendme-0.16.0-vendor.tar.gz/widestring
   Vendoring winapi v0.3.9 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/winapi-0.3.9) to sendme-0.16.0-vendor.tar.gz/winapi
   Vendoring winapi-i686-pc-windows-gnu v0.4.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/winapi-i686-pc-windows-gnu-0.4.0) to sendme-0.16.0-vendor.tar.gz/winapi-i686-pc-windows-gnu
   Vendoring winapi-util v0.1.9 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/winapi-util-0.1.9) to sendme-0.16.0-vendor.tar.gz/winapi-util
   Vendoring winapi-x86_64-pc-windows-gnu v0.4.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/winapi-x86_64-pc-windows-gnu-0.4.0) to sendme-0.16.0-vendor.tar.gz/winapi-x86_64-pc-windows-gnu
   Vendoring windows v0.51.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-0.51.1) to sendme-0.16.0-vendor.tar.gz/windows-0.51.1
   Vendoring windows v0.58.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-0.58.0) to sendme-0.16.0-vendor.tar.gz/windows
   Vendoring windows-core v0.51.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-core-0.51.1) to sendme-0.16.0-vendor.tar.gz/windows-core-0.51.1
   Vendoring windows-core v0.52.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-core-0.52.0) to sendme-0.16.0-vendor.tar.gz/windows-core-0.52.0
   Vendoring windows-core v0.58.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-core-0.58.0) to sendme-0.16.0-vendor.tar.gz/windows-core
   Vendoring windows-implement v0.58.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-implement-0.58.0) to sendme-0.16.0-vendor.tar.gz/windows-implement
   Vendoring windows-interface v0.58.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-interface-0.58.0) to sendme-0.16.0-vendor.tar.gz/windows-interface
   Vendoring windows-registry v0.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-registry-0.2.0) to sendme-0.16.0-vendor.tar.gz/windows-registry
   Vendoring windows-result v0.2.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-result-0.2.0) to sendme-0.16.0-vendor.tar.gz/windows-result
   Vendoring windows-strings v0.1.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-strings-0.1.0) to sendme-0.16.0-vendor.tar.gz/windows-strings
   Vendoring windows-sys v0.48.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-sys-0.48.0) to sendme-0.16.0-vendor.tar.gz/windows-sys-0.48.0
   Vendoring windows-sys v0.52.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-sys-0.52.0) to sendme-0.16.0-vendor.tar.gz/windows-sys-0.52.0
   Vendoring windows-sys v0.59.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-sys-0.59.0) to sendme-0.16.0-vendor.tar.gz/windows-sys
   Vendoring windows-targets v0.48.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-targets-0.48.5) to sendme-0.16.0-vendor.tar.gz/windows-targets-0.48.5
   Vendoring windows-targets v0.52.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows-targets-0.52.6) to sendme-0.16.0-vendor.tar.gz/windows-targets
   Vendoring windows_aarch64_gnullvm v0.48.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_aarch64_gnullvm-0.48.5) to sendme-0.16.0-vendor.tar.gz/windows_aarch64_gnullvm-0.48.5
   Vendoring windows_aarch64_gnullvm v0.52.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_aarch64_gnullvm-0.52.6) to sendme-0.16.0-vendor.tar.gz/windows_aarch64_gnullvm
   Vendoring windows_aarch64_msvc v0.48.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_aarch64_msvc-0.48.5) to sendme-0.16.0-vendor.tar.gz/windows_aarch64_msvc-0.48.5
   Vendoring windows_aarch64_msvc v0.52.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_aarch64_msvc-0.52.6) to sendme-0.16.0-vendor.tar.gz/windows_aarch64_msvc
   Vendoring windows_i686_gnu v0.48.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_i686_gnu-0.48.5) to sendme-0.16.0-vendor.tar.gz/windows_i686_gnu-0.48.5
   Vendoring windows_i686_gnu v0.52.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_i686_gnu-0.52.6) to sendme-0.16.0-vendor.tar.gz/windows_i686_gnu
   Vendoring windows_i686_gnullvm v0.52.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_i686_gnullvm-0.52.6) to sendme-0.16.0-vendor.tar.gz/windows_i686_gnullvm
   Vendoring windows_i686_msvc v0.48.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_i686_msvc-0.48.5) to sendme-0.16.0-vendor.tar.gz/windows_i686_msvc-0.48.5
   Vendoring windows_i686_msvc v0.52.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_i686_msvc-0.52.6) to sendme-0.16.0-vendor.tar.gz/windows_i686_msvc
   Vendoring windows_x86_64_gnu v0.48.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_x86_64_gnu-0.48.5) to sendme-0.16.0-vendor.tar.gz/windows_x86_64_gnu-0.48.5
   Vendoring windows_x86_64_gnu v0.52.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_x86_64_gnu-0.52.6) to sendme-0.16.0-vendor.tar.gz/windows_x86_64_gnu
   Vendoring windows_x86_64_gnullvm v0.48.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_x86_64_gnullvm-0.48.5) to sendme-0.16.0-vendor.tar.gz/windows_x86_64_gnullvm-0.48.5
   Vendoring windows_x86_64_gnullvm v0.52.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_x86_64_gnullvm-0.52.6) to sendme-0.16.0-vendor.tar.gz/windows_x86_64_gnullvm
   Vendoring windows_x86_64_msvc v0.48.5 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_x86_64_msvc-0.48.5) to sendme-0.16.0-vendor.tar.gz/windows_x86_64_msvc-0.48.5
   Vendoring windows_x86_64_msvc v0.52.6 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/windows_x86_64_msvc-0.52.6) to sendme-0.16.0-vendor.tar.gz/windows_x86_64_msvc
   Vendoring winnow v0.6.18 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/winnow-0.6.18) to sendme-0.16.0-vendor.tar.gz/winnow
   Vendoring winreg v0.50.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/winreg-0.50.0) to sendme-0.16.0-vendor.tar.gz/winreg
   Vendoring wmi v0.13.4 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/wmi-0.13.4) to sendme-0.16.0-vendor.tar.gz/wmi
   Vendoring wyz v0.5.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/wyz-0.5.1) to sendme-0.16.0-vendor.tar.gz/wyz
   Vendoring x509-parser v0.16.0 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/x509-parser-0.16.0) to sendme-0.16.0-vendor.tar.gz/x509-parser
   Vendoring xml-rs v0.8.22 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/xml-rs-0.8.22) to sendme-0.16.0-vendor.tar.gz/xml-rs
   Vendoring xmltree v0.10.3 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/xmltree-0.10.3) to sendme-0.16.0-vendor.tar.gz/xmltree
   Vendoring yasna v0.5.2 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/yasna-0.5.2) to sendme-0.16.0-vendor.tar.gz/yasna
   Vendoring z32 v1.1.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/z32-1.1.1) to sendme-0.16.0-vendor.tar.gz/z32
   Vendoring zerocopy v0.7.35 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/zerocopy-0.7.35) to sendme-0.16.0-vendor.tar.gz/zerocopy
   Vendoring zerocopy-derive v0.7.35 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/zerocopy-derive-0.7.35) to sendme-0.16.0-vendor.tar.gz/zerocopy-derive
   Vendoring zeroize v1.8.1 (/private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/source/cargo-home.YIc/registry/src/index.crates.io-6f17d22bba15001f/zeroize-1.8.1) to sendme-0.16.0-vendor.tar.gz/zeroize
To use vendored sources, add this to your .cargo/config.toml for this project:

Running phase: installPhase
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-sendme-0.16.0-vendor.tar.gz.drv-0/ in /nix/store/1ji8f0ybg030w9flvbfcvy4ssbsl6zqk-sendme-0.16.0-vendor.tar.gz...
patching script interpreter paths in /nix/store/1ji8f0ybg030w9flvbfcvy4ssbsl6zqk-sendme-0.16.0-vendor.tar.gz
building '/nix/store/riqns8if9ighkb4l2nixjjmlrk8ciwzn-sendme-0.16.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/hik1j8ahzwwpyvssc6ji3ll0ms4hp0jq-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/1ji8f0ybg030w9flvbfcvy4ssbsl6zqk-sendme-0.16.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-sendme-0.16.0.drv-0/source/Cargo.lock and /private/tmp/nix-build-sendme-0.16.0.drv-0/sendme-0.16.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
++ env CC_AARCH64_APPLE_DARWIN=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/cc CXX_AARCH64_APPLE_DARWIN=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/c++ CARGO_TARGET_AARCH64_APPLE_DARWIN_LINKER=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/cc CC_AARCH64_APPLE_DARWIN=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/cc CXX_AARCH64_APPLE_DARWIN=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/c++ CARGO_TARGET_AARCH64_APPLE_DARWIN_LINKER=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/cc CARGO_BUILD_TARGET=aarch64-apple-darwin HOST_CC=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/cc HOST_CXX=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/c++ cargo build -j 10 --target aarch64-apple-darwin --offline --profile release
warning: `/private/tmp/nix-build-sendme-0.16.0.drv-0/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
warning: `/private/tmp/nix-build-sendme-0.16.0.drv-0/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
   Compiling proc-macro2 v1.0.86
   Compiling unicode-ident v1.0.13
   Compiling libc v0.2.158
   Compiling cfg-if v1.0.0
   Compiling serde v1.0.210
   Compiling autocfg v1.3.0
   Compiling pin-project-lite v0.2.14
   Compiling version_check v0.9.5
   Compiling zeroize v1.8.1
   Compiling scopeguard v1.2.0
   Compiling futures-core v0.3.30
   Compiling memchr v2.7.4
   Compiling typenum v1.17.0
   Compiling subtle v2.6.1
   Compiling once_cell v1.19.0
   Compiling itoa v1.0.11
   Compiling parking_lot_core v0.9.10
   Compiling generic-array v0.14.7
   Compiling lock_api v0.4.12
   Compiling log v0.4.22
   Compiling thiserror v1.0.63
   Compiling slab v0.4.9
   Compiling futures-io v0.3.30
   Compiling futures-sink v0.3.30
   Compiling shlex v1.3.0
   Compiling cc v1.1.19
   Compiling tinyvec_macros v0.1.1
   Compiling tinyvec v1.8.0
   Compiling quote v1.0.37
   Compiling futures-channel v0.3.30
   Compiling syn v2.0.77
   Compiling futures-task v0.3.30
   Compiling pin-utils v0.1.0
   Compiling tracing-core v0.1.32
   Compiling byteorder v1.5.0
   Compiling getrandom v0.2.15
   Compiling rand_core v0.6.4
   Compiling socket2 v0.5.7
   Compiling mio v1.0.2
   Compiling signal-hook-registry v1.4.2
   Compiling unicode-normalization v0.1.23
   Compiling fnv v1.0.7
   Compiling spin v0.9.8
   Compiling ring v0.17.8
   Compiling percent-encoding v2.3.1
   Compiling cpufeatures v0.2.14
   Compiling unicode-bidi v0.3.15
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling aho-corasick v1.1.3
   Compiling num-traits v0.2.19
   Compiling form_urlencoded v1.2.1
   Compiling digest v0.10.7
   Compiling regex-syntax v0.8.4
   Compiling rustls-pki-types v1.8.0
   Compiling untrusted v0.9.0
   Compiling semver v1.0.23
   Compiling httparse v1.9.4
   Compiling syn v1.0.109
   Compiling idna v0.5.0
   Compiling core-foundation-sys v0.8.7
   Compiling num-conv v0.1.0
   Compiling time-core v0.1.2
   Compiling rustls v0.23.13
   Compiling powerfmt v0.2.0
   Compiling time-macros v0.2.18
   Compiling regex-automata v0.4.7
   Compiling parking v2.2.1
   Compiling bitflags v2.6.0
   Compiling crossbeam-utils v0.8.20
   Compiling rustc_version v0.4.1
   Compiling regex-lite v0.1.6
   Compiling inout v0.1.3
   Compiling base64 v0.22.1
   Compiling lazy_static v1.5.0
   Compiling try-lock v0.2.5
   Compiling curve25519-dalek v4.1.3
   Compiling want v0.3.1
   Compiling ucd-parse v0.1.13
   Compiling cipher v0.4.4
   Compiling num-integer v0.1.46
   Compiling serde_derive v1.0.210
   Compiling thiserror-impl v1.0.63
   Compiling futures-macro v0.3.30
   Compiling tokio-macros v2.4.0
   Compiling zerocopy-derive v0.7.35
   Compiling tracing-attributes v0.1.27
   Compiling regex v1.10.6
   Compiling pin-project-internal v1.1.5
   Compiling futures-util v0.3.30
   Compiling precis-tools v0.1.8
   Compiling zerocopy v0.7.35
   Compiling sha2 v0.10.8
   Compiling heck v0.5.0
   Compiling data-encoding v2.6.0
   Compiling tracing v0.1.40
   Compiling httpdate v1.0.3
   Compiling tower-service v0.3.3
   Compiling ppv-lite86 v0.2.20
   Compiling num-bigint v0.4.6
   Compiling pin-project v1.1.5
   Compiling rand_chacha v0.3.1
   Compiling core-foundation v0.9.4
   Compiling rand v0.8.5
   Compiling proc-macro-error-attr v0.4.12
   Compiling ucd-trie v0.1.6
   Compiling hashbrown v0.14.5
   Compiling signature v2.2.0
   Compiling minimal-lexical v0.2.1
   Compiling nom v7.1.3
   Compiling pest v2.7.12
   Compiling concurrent-queue v2.5.0
   Compiling rustls-webpki v0.102.8
   Compiling syn-mid v0.5.4
   Compiling synstructure v0.13.1
   Compiling webpki-roots v0.26.5
   Compiling sha1 v0.10.6
   Compiling proc-macro-error v0.4.12
   Compiling equivalent v1.0.1
   Compiling base64ct v1.6.0
   Compiling bytes v1.7.1
   Compiling smallvec v1.13.2
   Compiling url v2.5.2
   Compiling deranged v0.3.11
   Compiling http v1.1.0
   Compiling http v0.2.12
   Compiling parking_lot v0.12.3
   Compiling ed25519 v2.2.3
   Compiling tokio v1.40.0
   Compiling tower-layer v0.3.3
   Compiling time v0.3.36
   Compiling base16ct v0.2.0
   Compiling http-body v1.0.1
   Compiling proc-macro-hack v0.5.20+deprecated
   Compiling indexmap v2.5.0
   Compiling ed25519-dalek v2.1.1
   Compiling asn1-rs-derive v0.5.1
   Compiling pem-rfc7468 v0.7.0
   Compiling rusticata-macros v4.1.0
   Compiling pest_meta v2.7.12
   Compiling precis-core v0.1.10
   Compiling asn1-rs-impl v0.2.0
   Compiling displaydoc v0.2.5
   Compiling security-framework-sys v2.11.1
   Compiling universal-hash v0.5.1
   Compiling iroh-blake3 v1.4.5
   Compiling portable-atomic v1.7.0
   Compiling serde_json v1.0.128
   Compiling linked-hash-map v0.5.6
   Compiling fastrand v2.1.1
   Compiling toml_datetime v0.6.8
   Compiling crc-catalog v2.4.0
   Compiling no-std-net v0.6.0
   Compiling ryu v1.0.18
   Compiling radium v0.7.0
   Compiling ipnet v2.10.0
   Compiling rustversion v1.0.17
   Compiling system-configuration-sys v0.6.0
   Compiling winnow v0.6.18
   Compiling anyhow v1.0.89
   Compiling opaque-debug v0.3.1
   Compiling poly1305 v0.8.0
   Compiling erased-serde v0.3.31
   Compiling tower v0.4.13
   Compiling hyper v1.4.1
   Compiling tokio-util v0.7.12
   Compiling tokio-rustls v0.26.0
   Compiling toml_edit v0.22.20
   Compiling asn1-rs v0.6.2
   Compiling hyper-util v0.1.8
   Compiling pnet_base v0.34.0
   Compiling crc v3.2.1
   Compiling security-framework v2.11.1
   Compiling pest_generator v2.7.12
   Compiling ssh-encoding v0.2.0
   Compiling aead v0.5.2
   Compiling serde_bytes v0.11.15
   Compiling futures-executor v0.3.30
   Compiling precis-profiles v0.1.11
   Compiling async-trait v0.1.82
   Compiling chacha20 v0.9.1
   Compiling salsa20 v0.10.2
   Compiling nanorand v0.7.0
   Compiling match_cfg v0.1.0
   Compiling redb v2.1.3
   Compiling utf-8 v0.7.6
   Compiling prometheus-client v0.22.3
   Compiling struct_iterable_internal v0.1.1
   Compiling tap v1.0.1
   Compiling arrayvec v0.7.6
   Compiling arrayref v0.3.9
   Compiling unicode-xid v0.2.5
   Compiling paste v1.0.15
   Compiling ref-cast v1.0.23
   Compiling constant_time_eq v0.3.1
   Compiling oid-registry v0.7.1
   Compiling derive_more-impl v1.0.0-beta.7
   Compiling wyz v0.5.1
   Compiling struct_iterable_derive v0.1.0
   Compiling tungstenite v0.21.0
   Compiling flume v0.11.0
   Compiling hostname v0.3.1
   Compiling crypto_secretbox v0.1.1
   Compiling genawaiter-proc-macro v0.99.1
   Compiling serde_bencode v0.2.4
   Compiling futures v0.3.30
   Compiling pest_derive v2.7.12
   Compiling ssh-cipher v0.2.0
   Compiling h2 v0.3.26
   Compiling hyper-rustls v0.27.3
   Compiling proc-macro-crate v3.2.0
   Compiling pnet_macros_support v0.34.0
   Compiling serde_urlencoded v0.7.1
   Compiling futures-lite v2.3.0
   Compiling http-body-util v0.1.2
   Compiling sec1 v0.7.3
   Compiling serdect v0.2.0
   Compiling http-body v0.4.6
   Compiling postcard-derive v0.1.2
   Compiling enum-as-inner v0.6.1
   Compiling pnet_macros v0.34.0
   Compiling ref-cast-impl v1.0.23
   Compiling prometheus-client-derive-encode v0.4.2
   Compiling async-recursion v1.1.1
   Compiling enumflags2_derive v0.7.10
   Compiling rustls-pemfile v2.1.3
   Compiling hmac v0.12.1
   Compiling sync_wrapper v1.0.1
   Compiling lru v0.12.4
   Compiling rustix v0.38.37
   Compiling waker-fn v1.2.0
   Compiling fastrand v1.9.0
   Compiling dtoa v1.0.9
   Compiling rustc-hash v2.0.0
   Compiling diatomic-waker v0.2.3
   Compiling hex v0.4.3
   Compiling sha1_smol v1.0.1
   Compiling genawaiter-macro v0.99.1
   Compiling litrs v0.4.1
   Compiling self_cell v1.0.4
   Compiling quick-error v1.2.3
   Compiling utf8parse v0.2.2
   Compiling funty v2.0.0
   Compiling cobs v0.2.3
   Compiling mime v0.3.17
   Compiling xml-rs v0.8.22
   Compiling struct_iterable v0.1.1
   Compiling reqwest v0.12.7
   Compiling document-features v0.2.10
   Compiling enumflags2 v0.7.10
   Compiling bitvec v1.0.1
   Compiling postcard v1.0.10
   Compiling xmltree v0.10.3
   Compiling anstyle-parse v0.2.5
   Compiling resolv-conf v0.7.0
   Compiling mainline v2.0.1
   Compiling genawaiter v0.99.1
   Compiling pnet_packet v0.34.0
   Compiling hickory-proto v0.25.0-alpha.2
   Compiling futures-lite v1.13.0
   Compiling futures-buffered v0.2.8
   Compiling hyper v0.14.30
   Compiling hmac-sha1 v0.2.2
   Compiling strum_macros v0.26.4
   Compiling crypto_box v0.9.1
   Compiling ssh-key v0.6.6
   Compiling derive_more v1.0.0-beta.7
   Compiling system-configuration v0.6.1
   Compiling rustls-platform-verifier v0.3.4
   Compiling num_enum_derive v0.7.3
   Compiling quoted-string-parser v0.1.0
   Compiling iroh-quinn-proto v0.11.6
   Compiling tokio-tungstenite v0.21.0
   Compiling der-parser v9.0.0
   Compiling lru-cache v0.1.2
   Compiling ttl_cache v0.5.1
   Compiling yasna v0.5.2
   Compiling ureq v2.10.1
   Compiling attohttpc v0.24.1
   Compiling dashmap v5.5.3
   Compiling inplace-vec-builder v0.1.1
   Compiling serde-error v0.1.2
   Compiling event-listener v5.3.1
   Compiling event-listener v4.0.3
   Compiling iroh-quinn-udp v0.5.4
   Compiling quanta v0.12.3
   Compiling der_derive v0.7.3
   Compiling pem v3.0.4
   Compiling simple-dns v0.6.2
   Compiling spinning_top v0.3.0
   Compiling errno v0.3.9
   Compiling instant v0.1.13
   Compiling erased_set v0.7.0
   Compiling hmac-sha256 v1.1.7
   Compiling is_terminal_polyfill v1.70.1
   Compiling nonzero_ext v0.3.0
   Compiling no-std-compat v0.4.1
   Compiling fallible-iterator v0.3.0
   Compiling anstyle-query v1.1.1
   Compiling colorchoice v1.0.2
   Compiling bounded-integer v0.5.7
   Compiling hostname-validator v1.1.1
   Compiling binary-merge v0.1.2
   Compiling anstyle v1.0.8
   Compiling futures-timer v3.0.3
   Compiling regex-syntax v0.6.29
   Compiling redb v1.5.1
   Compiling z32 v1.1.1
   Compiling md5 v0.7.0
   Compiling dyn-clone v1.0.17
   Compiling pkarr v2.2.0
   Compiling stun-rs v0.1.8
   Compiling regex-automata v0.1.10
   Compiling governor v0.6.3
   Compiling anstream v0.6.15
   Compiling range-collections v0.4.5
   Compiling der v0.7.9
   Compiling iroh-metrics v0.25.0
   Compiling backoff v0.4.0
   Compiling rcgen v0.12.1
   Compiling iroh-quinn v0.11.3
   Compiling watchable v1.1.2
   Compiling event-listener-strategy v0.5.2
   Compiling igd-next v0.14.3
   Compiling hickory-resolver v0.25.0-alpha.2
   Compiling x509-parser v0.16.0
   Compiling tokio-tungstenite-wasm v0.3.1
   Compiling iroh-base v0.25.0
   Compiling num_enum v0.7.3
   Compiling strum v0.26.3
   Compiling netdev v0.30.0
   Compiling surge-ping v0.8.1
   Compiling futures-concurrency v7.6.1
   Compiling iroh-io v0.6.1
   Compiling iana-time-zone v0.1.61
   Compiling positioned-io v0.3.3
   Compiling overload v0.1.1
   Compiling clap_lex v0.7.2
   Compiling strsim v0.11.1
   Compiling unicode-width v0.1.13
   Compiling clap_builder v4.5.17
   Compiling console v0.15.8
   Compiling bao-tree v0.13.0
   Compiling nu-ansi-term v0.46.0
   Compiling chrono v0.4.38
   Compiling async-channel v2.3.1
   Compiling tempfile v3.12.0
   Compiling matchers v0.1.0
   Compiling tracing-futures v0.2.5
   Compiling sharded-slab v0.1.7
   Compiling clap_derive v4.5.13
   Compiling tracing-log v0.2.0
   Compiling iroh-net v0.25.0
   Compiling num_cpus v1.16.0
   Compiling thread_local v1.1.8
   Compiling reflink-copy v0.1.19
   Compiling same-file v1.0.6
   Compiling oneshot v0.1.8
   Compiling number_prefix v0.4.0
   Compiling indicatif v0.17.8
   Compiling walkdir v2.5.0
   Compiling tracing-subscriber v0.3.18
   Compiling base32 v0.5.1
   Compiling clap v4.5.17
   Compiling iroh-blobs v0.25.0
   Compiling sendme v0.16.0 (/private/tmp/nix-build-sendme-0.16.0.drv-0/source)
    Finished `release` profile [optimized] target(s) in 1m 07s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 1 minutes 7 seconds
Running phase: checkPhase
Executing cargoCheckHook
++ cargo test -j 10 --profile release --target aarch64-apple-darwin --offline -- --test-threads=10
warning: `/private/tmp/nix-build-sendme-0.16.0.drv-0/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
warning: `/private/tmp/nix-build-sendme-0.16.0.drv-0/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
   Compiling ring v0.17.8
   Compiling iroh-blake3 v1.4.5
   Compiling cfg_aliases v0.2.1
   Compiling shared_child v1.0.1
   Compiling os_pipe v1.2.1
   Compiling nix v0.29.0
   Compiling duct v0.13.7
   Compiling iroh-base v0.25.0
   Compiling bao-tree v0.13.0
   Compiling rustls v0.23.13
   Compiling rustls-webpki v0.102.8
   Compiling rcgen v0.12.1
   Compiling tokio-rustls v0.26.0
   Compiling ureq v2.10.1
   Compiling hyper-rustls v0.27.3
   Compiling reqwest v0.12.7
   Compiling pkarr v2.2.0
   Compiling iroh-metrics v0.25.0
   Compiling rustls-platform-verifier v0.3.4
   Compiling iroh-quinn-proto v0.11.6
   Compiling iroh-quinn v0.11.3
   Compiling iroh-net v0.25.0
   Compiling iroh-blobs v0.25.0
   Compiling sendme v0.16.0 (/private/tmp/nix-build-sendme-0.16.0.drv-0/source)
    Finished `release` profile [optimized] target(s) in 33.29s
     Running unittests src/main.rs (target/aarch64-apple-darwin/release/deps/sendme-9fb6f24c861df110)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running tests/cli.rs (target/aarch64-apple-darwin/release/deps/cli-dfe307b3018b99ff)

running 2 tests
test send_recv_file ... FAILED
test send_recv_dir ... FAILED

failures:

---- send_recv_file stdout ----
thread 'send_recv_file' panicked at tests/cli.rs:65:53:
called `Result::unwrap()` on an `Err` value: Custom { kind: Other, error: "command [\"/private/tmp/nix-build-sendme-0.16.0.drv-0/source/target/aarch64-apple-darwin/release/sendme\", \"send\", \"/private/tmp/nix-build-sendme-0.16.0.drv-0/.tmppznx4f/somefile.bin\"] exited with code 1" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- send_recv_dir stdout ----
thread 'send_recv_dir' panicked at tests/cli.rs:117:53:
called `Result::unwrap()` on an `Err` value: Custom { kind: Other, error: "command [\"/private/tmp/nix-build-sendme-0.16.0.drv-0/source/target/aarch64-apple-darwin/release/sendme\", \"send\", \"/private/tmp/nix-build-sendme-0.16.0.drv-0/.tmpAFfZns/data\"] exited with code 1" }


failures:
    send_recv_dir
    send_recv_file

test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.48s

error: test failed, to rerun pass `--test cli`
error: builder for '/nix/store/riqns8if9ighkb4l2nixjjmlrk8ciwzn-sendme-0.16.0.drv' failed with exit code 101;
       last 10 log lines:
       > called `Result::unwrap()` on an `Err` value: Custom { kind: Other, error: "command [\"/private/tmp/nix-build-sendme-0.16.0.drv-0/source/target/aarch64-apple-darwin/release/sendme\", \"send\", \"/private/tmp/nix-build-sendme-0.16.0.drv-0/.tmpAFfZns/data\"] exited with code 1" }
       >
       >
       > failures:
       >     send_recv_dir
       >     send_recv_file
       >
       > test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.48s
       >
       > error: test failed, to rerun pass `--test cli`
       For full logs, run 'nix-store -l /nix/store/riqns8if9ighkb4l2nixjjmlrk8ciwzn-sendme-0.16.0.drv'.
```

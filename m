From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.27.1 -> 1.28.2
Date: Sun, 18 May 2025 17:26:22 +0000
Message-ID: <397177.c2889109469@nixpkgs.nixlore.dev>
In-Reply-To: <397177@nixpkgs.nixlore.dev>
References: <397177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397177#issuecomment-2889109469
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did use --option cores 2 in nix-review but got the following test failures:

```
https://cache.nixos.org/dzi0jbb39c63x7m2hjfspsff9pgn5plf.narinfo
https://cache.nixos.org/5fx4chj4szn7sk14qfcd715nmcy4slq5.narinfo
https://cache.nixos.org/nar/06n83s4wzjqrs394hh1fcg6smya3sr29g827wybdisz91k5wg05k.nar.xz
https://cache.nixos.org/nar/1i06sgrhkgjppwma0bkkfs0iyg8riqrfrhj0a61klfmhfwjd7k26.nar.xz
https://cache.nixos.org/pn2am20347wf3d3a0wxi8jkpwi55ccq9.narinfo
https://nix-community.cachix.org/pn2am20347wf3d3a0wxi8jkpwi55ccq9.narinfo
https://tum-dse.cachix.org/pn2am20347wf3d3a0wxi8jkpwi55ccq9.narinfo
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/sxklrk65ay59d6hrsjsim1qvqp4mqdjp-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/n9aijxhnq1nxfg4l9xq1fghkxqpxf1ia-0001-dynamically-patchelf-binaries.patch
patching file src/dist/component/package.rs
Hunk #1 succeeded at 113 with fuzz 2.
Hunk #2 succeeded at 136 with fuzz 2.
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/rustup-1.28.2-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing cargoBuildHook
cargoBuildHook flags: -j 64 --target x86_64-unknown-linux-gnu --offline --profile release --features=no-self-update
[1m[32m   Compiling[0m proc-macro2 v1.0.95
[1m[32m   Compiling[0m unicode-ident v1.0.18
[1m[32m   Compiling[0m libc v0.2.172
[1m[32m   Compiling[0m shlex v1.3.0
[1m[32m   Compiling[0m pkg-config v0.3.32
[1m[32m   Compiling[0m cfg-if v1.0.0
[1m[32m   Compiling[0m pin-project-lite v0.2.16
[1m[32m   Compiling[0m bytes v1.10.1
[1m[32m   Compiling[0m once_cell v1.21.3
[1m[32m   Compiling[0m memchr v2.7.4
[1m[32m   Compiling[0m vcpkg v0.2.15
[1m[32m   Compiling[0m bitflags v2.9.0
[1m[32m   Compiling[0m autocfg v1.4.0
[1m[32m   Compiling[0m futures-core v0.3.31
[1m[32m   Compiling[0m stable_deref_trait v1.2.0
[1m[32m   Compiling[0m itoa v1.0.15
[1m[32m   Compiling[0m fs_extra v1.3.0
[1m[32m   Compiling[0m dunce v1.0.5
[1m[32m   Compiling[0m log v0.4.27
[1m[32m   Compiling[0m futures-sink v0.3.31
[1m[32m   Compiling[0m smallvec v1.15.0
[1m[32m   Compiling[0m icu_locid_transform_data v1.5.1
[1m[32m   Compiling[0m serde v1.0.219
[1m[32m   Compiling[0m writeable v0.5.5
[1m[32m   Compiling[0m litemap v0.7.5
[1m[32m   Compiling[0m hashbrown v0.15.2
[1m[32m   Compiling[0m zerocopy v0.8.25
[1m[32m   Compiling[0m aws-lc-rs v1.13.0
[1m[32m   Compiling[0m equivalent v1.0.2
[1m[32m   Compiling[0m rustix v1.0.5
[1m[32m   Compiling[0m fnv v1.0.7
[1m[32m   Compiling[0m icu_properties_data v1.5.1
[1m[32m   Compiling[0m futures-io v0.3.31
[1m[32m   Compiling[0m pin-utils v0.1.0
[1m[32m   Compiling[0m rustls-pki-types v1.11.0
[1m[32m   Compiling[0m futures-task v0.3.31
[1m[32m   Compiling[0m linux-raw-sys v0.9.4
[1m[32m   Compiling[0m icu_normalizer_data v1.5.1
[1m[32m   Compiling[0m version_check v0.9.5
[1m[32m   Compiling[0m openssl-probe v0.1.6
[1m[32m   Compiling[0m crossbeam-utils v0.8.21
[1m[32m   Compiling[0m httparse v1.10.1
[1m[32m   Compiling[0m zeroize v1.8.1
[1m[32m   Compiling[0m typenum v1.18.0
[1m[32m   Compiling[0m getrandom v0.3.2
[1m[32m   Compiling[0m rustls v0.23.26
[1m[32m   Compiling[0m try-lock v0.2.5
[1m[32m   Compiling[0m utf16_iter v1.0.5
[1m[32m   Compiling[0m atomic-waker v1.1.2
[1m[32m   Compiling[0m untrusted v0.9.0
[1m[32m   Compiling[0m utf8_iter v1.0.4
[1m[32m   Compiling[0m write16 v1.0.0
[1m[32m   Compiling[0m foreign-types-shared v0.1.1
[1m[32m   Compiling[0m openssl v0.10.72
[1m[32m   Compiling[0m native-tls v0.2.14
[1m[32m   Compiling[0m subtle v2.6.1
[1m[32m   Compiling[0m regex-syntax v0.8.5
[1m[32m   Compiling[0m utf8parse v0.2.2
[1m[32m   Compiling[0m percent-encoding v2.3.1
[1m[32m   Compiling[0m either v1.15.0
[1m[32m   Compiling[0m tower-service v0.3.3
[1m[32m   Compiling[0m cfg_aliases v0.2.1
[1m[32m   Compiling[0m thiserror v1.0.69
[1m[32m   Compiling[0m time-core v0.1.4
[1m[32m   Compiling[0m is_terminal_polyfill v1.70.1
[1m[32m   Compiling[0m foreign-types v0.3.2
[1m[32m   Compiling[0m anstyle-query v1.1.2
[1m[32m   Compiling[0m rayon-core v1.12.1
[1m[32m   Compiling[0m colorchoice v1.0.3
[1m[32m   Compiling[0m want v0.3.1
[1m[32m   Compiling[0m futures-channel v0.3.31
[1m[32m   Compiling[0m ryu v1.0.20
[1m[32m   Compiling[0m anstyle v1.0.10
[1m[32m   Compiling[0m adler2 v2.0.0
[1m[32m   Compiling[0m zlib-rs v0.5.0
[1m[32m   Compiling[0m num-conv v0.1.0
[1m[32m   Compiling[0m powerfmt v0.2.0
[1m[32m   Compiling[0m crc32fast v1.4.2
[1m[32m   Compiling[0m heck v0.5.0
[1m[32m   Compiling[0m regex-syntax v0.6.29
[1m[32m   Compiling[0m tracing-core v0.1.33
[1m[32m   Compiling[0m nix v0.29.0
[1m[32m   Compiling[0m anstyle-parse v0.2.6
[1m[32m   Compiling[0m zstd-safe v7.2.4
[1m[32m   Compiling[0m serde_json v1.0.140
[1m[32m   Compiling[0m clap_lex v0.7.4
[1m[32m   Compiling[0m strsim v0.11.1
[1m[32m   Compiling[0m sync_wrapper v1.0.2
[1m[32m   Compiling[0m form_urlencoded v1.2.1
[1m[32m   Compiling[0m cvt v0.1.2
[1m[32m   Compiling[0m toml_write v0.1.0
[1m[32m   Compiling[0m thiserror v2.0.12
[1m[32m   Compiling[0m anyhow v1.0.98
[1m[32m   Compiling[0m platforms v3.5.0
[1m[32m   Compiling[0m miniz_oxide v0.8.8
[1m[32m   Compiling[0m curl v0.4.47
[1m[32m   Compiling[0m lazy_static v1.5.0
[1m[32m   Compiling[0m tower-layer v0.3.3
[1m[32m   Compiling[0m overload v0.1.1
[1m[32m   Compiling[0m winnow v0.7.7
[1m[32m   Compiling[0m semver v1.0.26
[1m[32m   Compiling[0m pulldown-cmark v0.13.0
[1m[32m   Compiling[0m deranged v0.4.0
[1m[32m   Compiling[0m thread_local v1.1.8
[1m[32m   Compiling[0m time-macros v0.2.22
[1m[32m   Compiling[0m cfg-if v0.1.10
[1m[32m   Compiling[0m ipnet v2.11.0
[1m[32m   Compiling[0m sharded-slab v0.1.7
[1m[32m   Compiling[0m nu-ansi-term v0.46.0
[1m[32m   Compiling[0m normpath v1.3.0
[1m[32m   Compiling[0m generic-array v0.14.7
[1m[32m   Compiling[0m anstream v0.6.18
[1m[32m   Compiling[0m mime v0.3.17
[1m[32m   Compiling[0m fastrand v2.3.0
[1m[32m   Compiling[0m base64 v0.22.1
[1m[32m   Compiling[0m unicase v2.8.1
[1m[32m   Compiling[0m cpufeatures v0.2.17
[1m[32m   Compiling[0m itertools v0.14.0
[1m[32m   Compiling[0m termcolor v1.4.1
[1m[32m   Compiling[0m home v0.5.11
[1m[32m   Compiling[0m same-file v1.0.6
[1m[32m   Compiling[0m slab v0.4.9
[1m[32m   Compiling[0m num-traits v0.2.19
[1m[32m   Compiling[0m rustup v1.28.2 (/build/source)
[1m[32m   Compiling[0m rustls-native-certs v0.8.1
[1m[32m   Compiling[0m rustls-pemfile v2.2.0
[1m[32m   Compiling[0m aho-corasick v1.1.3
[1m[32m   Compiling[0m tracing-log v0.2.0
[1m[32m   Compiling[0m http v1.3.1
[1m[32m   Compiling[0m indexmap v2.9.0
[1m[32m   Compiling[0m quote v1.0.40
[1m[32m   Compiling[0m crossbeam-epoch v0.9.18
[1m[32m   Compiling[0m futures-util v0.3.31
[1m[32m   Compiling[0m syn v2.0.101
[1m[32m   Compiling[0m crossbeam-deque v0.8.6
[1m[32m   Compiling[0m jobserver v0.1.33
[1m[32m   Compiling[0m cc v1.2.20
[1m[32m   Compiling[0m http-body v1.0.1
[1m[32m   Compiling[0m time v0.3.41
[1m[32m   Compiling[0m chrono v0.4.40
[1m[32m   Compiling[0m http-body-util v0.1.3
[1m[32m   Compiling[0m crypto-common v0.1.6
[1m[32m   Compiling[0m block-buffer v0.10.4
[1m[32m   Compiling[0m rayon v1.10.0
[1m[32m   Compiling[0m digest v0.10.7
[1m[32m   Compiling[0m sha2 v0.10.8
[1m[32m   Compiling[0m regex-automata v0.1.10
[1m[32m   Compiling[0m socket2 v0.5.9
[1m[32m   Compiling[0m mio v1.0.3
[1m[32m   Compiling[0m getrandom v0.2.16
[1m[32m   Compiling[0m filetime v0.2.25
[1m[32m   Compiling[0m num_cpus v1.16.0
[1m[32m   Compiling[0m wait-timeout v0.2.1
[1m[32m   Compiling[0m regex-automata v0.4.9
[1m[32m   Compiling[0m cmake v0.1.54
[1m[32m   Compiling[0m rand_core v0.6.4
[1m[32m   Compiling[0m rand_core v0.9.3
[1m[32m   Compiling[0m ppv-lite86 v0.2.21
[1m[32m   Compiling[0m threadpool v1.8.1
[1m[32m   Compiling[0m openssl-sys v0.9.107
[1m[32m   Compiling[0m libz-sys v1.1.22
[1m[32m   Compiling[0m zstd-sys v2.0.15+zstd.1.5.7
[1m[32m   Compiling[0m curl-sys v0.4.80+curl-8.12.1
[1m[32m   Compiling[0m lzma-sys v0.1.20
[1m[32m   Compiling[0m sys-info v0.9.1
[1m[32m   Compiling[0m aws-lc-sys v0.28.2
[1m[32m   Compiling[0m rand_chacha v0.3.1
[1m[32m   Compiling[0m rand_chacha v0.9.0
[1m[32m   Compiling[0m matchers v0.1.0
[1m[32m   Compiling[0m terminal_size v0.4.2
[1m[32m   Compiling[0m xattr v1.5.0
[1m[32m   Compiling[0m tempfile v3.19.1
[1m[32m   Compiling[0m rand v0.9.1
[1m[32m   Compiling[0m rand v0.8.5
[1m[32m   Compiling[0m clap_builder v4.5.37
[1m[32m   Compiling[0m tar v0.4.44
[1m[32m   Compiling[0m libz-rs-sys v0.5.0
[1m[32m   Compiling[0m fs_at v0.2.1
[1m[32m   Compiling[0m flate2 v1.1.1
[1m[32m   Compiling[0m retry v2.1.0
[1m[32m   Compiling[0m xz2 v0.1.7
[1m[32m   Compiling[0m remove_dir_all v1.0.0
[1m[32m   Compiling[0m synstructure v0.13.1
[1m[32m   Compiling[0m regex v1.11.1
[1m[32m   Compiling[0m bstr v1.12.0
[1m[32m   Compiling[0m zerofrom-derive v0.1.6
[1m[32m   Compiling[0m tokio-macros v2.5.0
[1m[32m   Compiling[0m yoke-derive v0.7.5
[1m[32m   Compiling[0m zerovec-derive v0.10.3
[1m[32m   Compiling[0m displaydoc v0.2.5
[1m[32m   Compiling[0m icu_provider_macros v1.5.0
[1m[32m   Compiling[0m serde_derive v1.0.219
[1m[32m   Compiling[0m tracing-attributes v0.1.28
[1m[32m   Compiling[0m openssl-macros v0.1.1
[1m[32m   Compiling[0m thiserror-impl v1.0.69
[1m[32m   Compiling[0m clap_derive v4.5.32
[1m[32m   Compiling[0m pin-project-internal v1.1.10
[1m[32m   Compiling[0m git-testament-derive v0.2.1
[1m[32m   Compiling[0m thiserror-impl v2.0.12
[1m[32m   Compiling[0m enum-map-derive v0.17.0
[1m[32m   Compiling[0m opener v0.7.2
[1m[32m   Compiling[0m enum-map v2.7.3
[1m[32m   Compiling[0m git-testament v0.2.6
[1m[32m   Compiling[0m tokio v1.44.2
[1m[32m   Compiling[0m pin-project v1.1.10
[1m[32m   Compiling[0m effective-limits v0.5.5
[1m[32m   Compiling[0m zerofrom v0.1.6
[1m[32m   Compiling[0m tracing v0.1.41
[1m[32m   Compiling[0m yoke v0.7.5
[1m[32m   Compiling[0m tracing-subscriber v0.3.19
[1m[32m   Compiling[0m clap v4.5.37
[1m[32m   Compiling[0m zerovec v0.10.4
[1m[32m   Compiling[0m clap_complete v4.5.47
[1m[32m   Compiling[0m tinystr v0.7.6
[1m[32m   Compiling[0m icu_collections v1.5.0
[1m[32m   Compiling[0m icu_locid v1.5.0
[1m[32m   Compiling[0m icu_provider v1.5.0
[1m[32m   Compiling[0m icu_locid_transform v1.5.0
[1m[32m   Compiling[0m icu_properties v1.5.1
[1m[32m   Compiling[0m tokio-util v0.7.15
[1m[32m   Compiling[0m tokio-native-tls v0.3.1
[1m[32m   Compiling[0m tokio-socks v0.5.2
[1m[32m   Compiling[0m async-compression v0.4.23
[1m[32m   Compiling[0m tower v0.5.2
[1m[32m   Compiling[0m tokio-retry v0.3.0
[1m[32m   Compiling[0m tokio-stream v0.1.17
[1m[32m   Compiling[0m serde_spanned v0.6.8
[1m[32m   Compiling[0m toml_datetime v0.6.9
[1m[32m   Compiling[0m serde_urlencoded v0.7.1
[1m[32m   Compiling[0m toml_edit v0.22.25
[1m[32m   Compiling[0m h2 v0.4.9
[1m[32m   Compiling[0m rs_tracing v1.1.0
[1m[32m   Compiling[0m icu_normalizer v1.5.0
[1m[32m   Compiling[0m zstd v0.13.3
[1m[32m   Compiling[0m idna_adapter v1.2.0
[1m[32m   Compiling[0m idna v1.0.3
[1m[32m   Compiling[0m url v2.5.4
[1m[32m   Compiling[0m toml v0.8.21
[1m[32m   Compiling[0m env_proxy v0.4.1
[1m[32m   Compiling[0m hyper v1.6.0
[1m[32m   Compiling[0m hyper-util v0.1.11
[1m[32m   Compiling[0m hyper-tls v0.6.0
[1m[32m   Compiling[0m rustls-webpki v0.103.1
[1m[32m   Compiling[0m tokio-rustls v0.26.2
[1m[32m   Compiling[0m hyper-rustls v0.27.5
[1m[32m   Compiling[0m reqwest v0.12.15
[1m[32m   Compiling[0m rustls-platform-verifier v0.5.2
[1m[32m    Finished[0m `release` profile [optimized] target(s) in 2m 37s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 2 minutes 38 seconds
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
Executing cargoCheckHook
cargoCheckHook flags: -j 64 --profile release --features=test --target x86_64-unknown-linux-gnu --offline -- --skip=suite::cli_exact::check_updates_none --skip=suite::cli_exact::check_updates_some --skip=suite::cli_exact::check_updates_with_update --skip=suite::cli_ui::rustup_init_ui_doc_text_tests
[1m[32m   Compiling[0m httpdate v1.0.3
[1m[32m   Compiling[0m num-traits v0.2.19
[1m[32m   Compiling[0m walkdir v2.5.0
[1m[32m   Compiling[0m rustup v1.28.2 (/build/source)
[1m[32m   Compiling[0m content_inspector v0.2.4
[1m[32m   Compiling[0m quick-error v1.2.3
[1m[32m   Compiling[0m dunce v1.0.5
[1m[32m   Compiling[0m normalize-line-endings v0.3.0
[1m[32m   Compiling[0m bit-vec v0.8.0
[1m[32m   Compiling[0m humantime v2.2.0
[1m[32m   Compiling[0m similar v2.7.0
[1m[32m   Compiling[0m shlex v1.3.0
[1m[32m   Compiling[0m unarray v0.1.4
[1m[32m   Compiling[0m glob v0.3.2
[1m[32m   Compiling[0m platforms v3.5.0
[1m[32m   Compiling[0m snapbox-macros v0.3.10
[1m[32m   Compiling[0m os_pipe v1.2.1
[1m[32m   Compiling[0m automod v1.0.15
[1m[32m   Compiling[0m rand_xorshift v0.3.0
[1m[32m   Compiling[0m toml_edit v0.22.25
[1m[32m   Compiling[0m rusty-fork v0.3.0
[1m[32m   Compiling[0m hyper v1.6.0
[1m[32m   Compiling[0m humantime-serde v1.1.1
[1m[32m   Compiling[0m bit-set v0.8.0
[1m[32m   Compiling[0m snapbox v0.6.21
[1m[32m   Compiling[0m chrono v0.4.40
[1m[32m   Compiling[0m proptest v1.6.0
[1m[32m   Compiling[0m hyper-util v0.1.11
[1m[32m   Compiling[0m toml v0.8.21
[1m[32m   Compiling[0m trycmd v0.15.9
[1m[32m   Compiling[0m hyper-tls v0.6.0
[1m[32m   Compiling[0m hyper-rustls v0.27.5
[1m[32m   Compiling[0m reqwest v0.12.15
[1m[32m    Finished[0m `release` profile [optimized] target(s) in 2m 46s
[1m[32m     Running[0m unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/rustup-e9cd5afb408918ff)

running 120 tests
test cli::download_tracker::tests::download_tracker_format_dhms_test ... ok
test config::tests::parse_legacy_toolchain_file ... ok
test config::tests::parse_empty_toolchain_file ... ok
test config::tests::parse_whitespace_toolchain_file ... ok
test config::tests::parse_toml_syntax_error ... ok
test config::tests::parse_empty_toml_toolchain_file ... ok
test config::tests::parse_toml_toolchain_file_only_channel ... ok
test config::tests::parse_toml_toolchain_file_no_channel ... ok
test config::tests::parse_toml_toolchain_file_empty_components ... ok
test config::tests::parse_toml_toolchain_file_only_path ... ok
test config::tests::parse_toml_toolchain_file_empty_targets ... ok
test config::tests::parse_toml_toolchain_file ... ok
test dist::component::components::tests::decode_component_part ... ok
test dist::component::components::tests::encode_component_part ... ok
test dist::component::tests::intermediate_dir_rollback ... ignored
test dist::manifestation::tests::add_extensions_for_same_manifest_does_not_reinstall_other_components ... ignored
test dist::manifestation::tests::add_extensions_for_same_manifest_when_extension_already_installed ... ignored
test dist::manifest::tests::manifest_can_contain_unknown_targets ... ok
test dist::manifest::tests::parse_smoke_test ... ok
test dist::manifest::tests::validate_components_have_corresponding_packages ... ok
test dist::manifestation::tests::remove_extensions_for_same_manifest_does_not_reinstall_other_components ... ignored
test dist::manifest::tests::renames ... ok
test dist::manifest::tests::parse_round_trip ... ok
test diskio::test::test_complete_file_immediate ... ok
test dist::component::tests::modify_file_that_not_exists_then_rollback ... ok
test dist::component::tests::modify_file_that_not_exists ... ok
test dist::component::tests::remove_file_that_not_exists ... ok
test dist::component::tests::add_file ... ok
test dist::component::tests::write_file ... ok
test dist::component::tests::write_file_that_exists ... ok
test dist::component::tests::add_file_that_exists ... ok
test dist::component::tests::modify_file_that_exists ... ok
test dist::component::tests::remove_file ... ok
test dist::component::tests::copy_file_then_rollback ... ok
test dist::component::tests::remove_file_then_rollback ... ok
test dist::tests::partial_version_from_str ... ok
test dist::component::tests::modify_file_that_exists_then_rollback ... ok
test dist::component::tests::copy_file_that_exists ... ok
test dist::component::tests::modify_twice_then_rollback ... ok
test dist::tests::test_tracking_channels ... ok
test dist::tests::test_parsed_toolchain_desc_parse ... ok
test dist::tests::compatible_host_triples ... ok
test dist::triple::test::test_partial_target_triple_new ... ok
test env_var::tests::append_unique_path ... ok
test env_var::tests::prepend_unique_path ... ok
test process::terminalsource::tests::term_color_choice ... ok
test settings::tests::deserialize_basic ... ok
test settings::tests::deserialize_default ... ok
test settings::tests::serialize_basic ... ok
test settings::tests::serialize_default ... ok
test tests::test_is_proxyable_tools ... ok
test dist::component::tests::remove_dir_that_not_exists ... ok
test dist::component::tests::remove_dir_then_rollback ... ok
test toolchain::names::tests::test_toolchain_sort ... ok
test utils::tests::test_ensure_file_removed ... ok
test utils::tests::test_remove_file ... ok
test utils::units::tests::unit_formatter_test ... ok
test toolchain::names::tests::test_parse_custom ... ok
test diskio::test::test_incremental_file_threaded ... ok
test diskio::test::test_incremental_file_immediate ... ok
test diskio::test::test_complete_file_threaded ... ok
test dist::component::tests::copy_dir_that_exists ... ok
test dist::component::tests::write_file_then_rollback ... ok
test dist::component::tests::copy_dir ... ok
test dist::component::tests::add_file_then_rollback ... ok
test dist::component::tests::rollback_failure_keeps_going ... ok
test toolchain::names::tests::test_parse_partial_desc ... ok
test cli::self_update::tests::default_toolchain_is_stable ... ok
test dist::component::tests::copy_file ... ok
test dist::component::tests::remove_dir ... ok
test toolchain::names::tests::test_parse_resolvable_name ... ok
test download::tests::reqwest::read_basic_proxy_params ... ok
test dist::component::tests::copy_dir_then_rollback ... ok
test download::tests::curl::partially_downloaded_file_gets_resumed_from_byte_offset ... ok
test dist::component::tests::multiple_op_transaction_then_rollback ... ok
test dist::tests::partial_version_from_str_to_str ... ok
test download::tests::reqwest::resume_partial_from_file_url ... ok
test download::tests::reqwest::socks_proxy_request ... FAILED
test download::tests::curl::callback_gets_all_data_as_if_the_download_happened_all_at_once ... FAILED
test download::tests::reqwest::callback_gets_all_data_as_if_the_download_happened_all_at_once ... FAILED
test dist::component::tests::multiple_op_transaction ... ok
test cli::self_update::tests::install_bins_creates_cargo_home ... ok
test dist::manifestation::tests::mock_dist_server_smoke_test ... ok
test dist::manifestation::tests::remove_extensions_for_initial_install - should panic ... ok
test dist::manifestation::tests::bad_component_hash ... ok
test dist::manifestation::tests::unable_to_download_component ... ok
test dist::manifestation::tests::add_extension_not_in_manifest - should panic ... ok
test dist::manifestation::tests::add_extension_that_is_required_component - should panic ... ok
test dist::manifestation::tests::add_and_remove_same_component ... ok
test dist::manifestation::tests::initial_install_gziponly ... ok
test dist::manifestation::tests::uninstall_removes_config_file ... ok
test dist::manifestation::tests::handle_corrupt_partial_downloads ... ok
test dist::manifestation::tests::remove_extension_not_installed - should panic ... ok
test dist::manifestation::tests::remove_extension_that_is_required_component - should panic ... ok
test dist::manifestation::tests::remove_extension_not_in_manifest - should panic ... ok
test dist::manifestation::tests::checks_files_hashes_before_reuse ... ok
test dist::manifestation::tests::update_makes_no_changes_for_identical_manifest ... ok
test dist::manifestation::tests::unavailable_components_with_same_target ... ok
test dist::manifestation::tests::test_uninstall ... ok
test dist::manifestation::tests::initial_install_xz ... ok
test dist::manifestation::tests::initial_install_zst ... ok
test dist::manifestation::tests::removed_component ... ok
test dist::manifestation::tests::add_extensions_does_not_remove_other_components ... ok
test dist::manifestation::tests::unavailable_component ... ok
test dist::manifestation::tests::remove_extensions_does_not_remove_other_components ... ok
test dist::manifestation::tests::reuse_downloaded_file ... ok
test dist::manifestation::tests::unavailable_component_from_profile ... ok
test dist::manifestation::tests::add_extensions_for_initial_install ... ok
test dist::manifestation::tests::unavailable_components_is_target ... ok
test dist::manifestation::tests::remove_extensions_for_same_manifest ... ok
test dist::manifestation::tests::add_and_remove ... ok
test dist::manifestation::tests::add_extensions_for_same_manifest ... ok
test dist::manifestation::tests::remove_extension_not_in_manifest_but_is_already_installed ... ok
test dist::manifestation::tests::upgrade ... ok
test dist::manifestation::tests::rename_component_new ... ok
test dist::manifestation::tests::rename_component ... ok
test dist::manifestation::tests::add_and_remove_for_upgrade ... ok
test dist::manifestation::tests::add_extensions_for_upgrade ... ok
test dist::manifestation::tests::remove_extensions_for_upgrade ... ok
test dist::manifestation::tests::update_preserves_extensions ... ok

failures:

---- download::tests::reqwest::socks_proxy_request stdout ----

thread 'download::tests::reqwest::socks_proxy_request' panicked at src/download/tests.rs:187:13:
assertion `left == right` failed
  left: 2
 right: 1
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- download::tests::curl::callback_gets_all_data_as_if_the_download_happened_all_at_once stdout ----

thread 'download::tests::curl::callback_gets_all_data_as_if_the_download_happened_all_at_once' panicked at src/download/tests.rs:85:14:
Test download failed: error during download

Caused by:
    [97] proxy handshake error (connection to proxy closed)

---- download::tests::reqwest::callback_gets_all_data_as_if_the_download_happened_all_at_once stdout ----

thread 'download::tests::reqwest::callback_gets_all_data_as_if_the_download_happened_all_at_once' panicked at src/download/tests.rs:252:14:
Test download failed: error downloading file

Caused by:
    0: error sending request for url (http://127.0.0.1:44665/)
    1: client error (Connect)
    2: socks connect error: unexpected end of file


failures:
    download::tests::curl::callback_gets_all_data_as_if_the_download_happened_all_at_once
    download::tests::reqwest::callback_gets_all_data_as_if_the_download_happened_all_at_once
    download::tests::reqwest::socks_proxy_request

test result: FAILED. 113 passed; 3 failed; 4 ignored; 0 measured; 0 filtered out; finished in 4.14s

[1m[31merror[0m[1m:[0m test failed, to rerun pass `--lib`
```

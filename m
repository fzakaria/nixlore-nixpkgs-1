From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.5.0 -> 0.7.0
Date: Tue, 24 Jun 2025 17:59:48 +0000
Message-ID: <415771.c3001407878@nixpkgs.nixlore.dev>
In-Reply-To: <415771@nixpkgs.nixlore.dev>
References: <415771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415771#issuecomment-3001407878
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I failed to build mistral-rs on my aarch64-darwin machine. It depends on metal; should it limit the platforms to Linux only for building?
> 
> ```
> Using versionCheckHook
> Running phase: unpackPhase
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking source archive /nix/store/blakh9p077zk47lzhdkngx2gx1cnavj0-source
> source root is source
> Executing cargoSetupPostUnpackHook
> Finished cargoSetupPostUnpackHook
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "patchPhase" }
> applying patch /nix/store/vg9w1rqfj6dhj8c08zk0040fkahpl41b-no-native-cpu.patch
> patching file .cargo/config.toml
> Executing cargoSetupPostPatchHook
> Validating consistency between /private/tmp/nix-build-mistral-rs-0.6.0.drv-0/source/Cargo.lock and /private/tmp/nix-build-mistral-rs-0.6.0.drv-0/mistral-rs-0.6.0-vendor/Cargo.lock
> Finished cargoSetupPostPatchHook
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
> Running phase: configurePhase
> @nix { "action": "setPhase", "phase": "configurePhase" }
> Running phase: buildPhase
> @nix { "action": "setPhase", "phase": "buildPhase" }
> Executing cargoBuildHook
> cargoBuildHook flags: -j 10 --target aarch64-apple-darwin --offline --profile release --features=metal
> �[1m�[32m   Compiling�[0m proc-macro2 v1.0.95
> �[1m�[32m   Compiling�[0m unicode-ident v1.0.18
> �[1m�[32m   Compiling�[0m libc v0.2.172
> �[1m�[32m   Compiling�[0m cfg-if v1.0.0
> �[1m�[32m   Compiling�[0m autocfg v1.4.0
> �[1m�[32m   Compiling�[0m serde v1.0.219
> �[1m�[32m   Compiling�[0m log v0.4.27
> �[1m�[32m   Compiling�[0m memchr v2.7.4
> �[1m�[32m   Compiling�[0m smallvec v1.15.0
> �[1m�[32m   Compiling�[0m itoa v1.0.15
> �[1m�[32m   Compiling�[0m once_cell v1.21.3
> �[1m�[32m   Compiling�[0m allocator-api2 v0.2.21
> �[1m�[32m   Compiling�[0m bitflags v2.9.1
> �[1m�[32m   Compiling�[0m equivalent v1.0.2
> �[1m�[32m   Compiling�[0m foldhash v0.1.5
> �[1m�[32m   Compiling�[0m pin-project-lite v0.2.16
> �[1m�[32m   Compiling�[0m parking_lot_core v0.9.11
> �[1m�[32m   Compiling�[0m getrandom v0.3.3
> �[1m�[32m   Compiling�[0m lock_api v0.4.13
> �[1m�[32m   Compiling�[0m hashbrown v0.15.3
> �[1m�[32m   Compiling�[0m libm v0.2.15
> �[1m�[32m   Compiling�[0m num-traits v0.2.19
> �[1m�[32m   Compiling�[0m scopeguard v1.2.0
> �[1m�[32m   Compiling�[0m version_check v0.9.5
> �[1m�[32m   Compiling�[0m zerocopy v0.8.25
> �[1m�[32m   Compiling�[0m bytes v1.10.1
> �[1m�[32m   Compiling�[0m ryu v1.0.20
> �[1m�[32m   Compiling�[0m core-foundation-sys v0.8.7
> �[1m�[32m   Compiling�[0m bitflags v1.3.2
> �[1m�[32m   Compiling�[0m futures-core v0.3.31
> �[1m�[32m   Compiling�[0m serde_json v1.0.140
> �[1m�[32m   Compiling�[0m tracing-core v0.1.33
> �[1m�[32m   Compiling�[0m fnv v1.0.7
> �[1m�[32m   Compiling�[0m stable_deref_trait v1.2.0
> �[1m�[32m   Compiling�[0m slab v0.4.9
> �[1m�[32m   Compiling�[0m futures-sink v0.3.31
> �[1m�[32m   Compiling�[0m http v1.3.1
> �[1m�[32m   Compiling�[0m signal-hook-registry v1.4.5
> �[1m�[32m   Compiling�[0m quote v1.0.40
> �[1m�[32m   Compiling�[0m mio v1.0.4
> �[1m�[32m   Compiling�[0m socket2 v0.5.10
> �[1m�[32m   Compiling�[0m parking_lot v0.12.4
> �[1m�[32m   Compiling�[0m crossbeam-utils v0.8.21
> �[1m�[32m   Compiling�[0m typenum v1.18.0
> �[1m�[32m   Compiling�[0m syn v2.0.101
> �[1m�[32m   Compiling�[0m siphasher v1.0.1
> �[1m�[32m   Compiling�[0m rand_core v0.6.4
> �[1m�[32m   Compiling�[0m shlex v1.3.0
> �[1m�[32m   Compiling�[0m rand v0.8.5
> �[1m�[32m   Compiling�[0m phf_shared v0.11.3
> �[1m�[32m   Compiling�[0m rand_core v0.9.3
> �[1m�[32m   Compiling�[0m cc v1.2.26
> �[1m�[32m   Compiling�[0m core-foundation v0.9.4
> �[1m�[32m   Compiling�[0m futures-channel v0.3.31
> �[1m�[32m   Compiling�[0m generic-array v0.14.7
> �[1m�[32m   Compiling�[0m futures-task v0.3.31
> �[1m�[32m   Compiling�[0m futures-io v0.3.31
> �[1m�[32m   Compiling�[0m pin-utils v0.1.0
> �[1m�[32m   Compiling�[0m rayon-core v1.12.1
> �[1m�[32m   Compiling�[0m heck v0.5.0
> �[1m�[32m   Compiling�[0m byteorder v1.5.0
> �[1m�[32m   Compiling�[0m phf_generator v0.11.3
> �[1m�[32m   Compiling�[0m icu_properties_data v2.0.1
> �[1m�[32m   Compiling�[0m crossbeam-epoch v0.9.18
> �[1m�[32m   Compiling�[0m icu_normalizer_data v2.0.0
> �[1m�[32m   Compiling�[0m httparse v1.10.1
> �[1m�[32m   Compiling�[0m phf_codegen v0.11.3
> �[1m�[32m   Compiling�[0m crossbeam-deque v0.8.6
> �[1m�[32m   Compiling�[0m http-body v1.0.1
> �[1m�[32m   Compiling�[0m percent-encoding v2.3.1
> �[1m�[32m   Compiling�[0m thiserror v1.0.69
> �[1m�[32m   Compiling�[0m getrandom v0.2.16
> �[1m�[32m   Compiling�[0m encoding_rs v0.8.35
> �[1m�[32m   Compiling�[0m tower-service v0.3.3
> �[1m�[32m   Compiling�[0m paste v1.0.15
> �[1m�[32m   Compiling�[0m lazy_static v1.5.0
> �[1m�[32m   Compiling�[0m target-lexicon v0.13.2
> �[1m�[32m   Compiling�[0m ppv-lite86 v0.2.21
> �[1m�[32m   Compiling�[0m rustix v1.0.7
> �[1m�[32m   Compiling�[0m rand_chacha v0.9.0
> �[1m�[32m   Compiling�[0m httpdate v1.0.3
> �[1m�[32m   Compiling�[0m rand v0.9.1
> �[1m�[32m   Compiling�[0m system-configuration-sys v0.6.0
> �[1m�[32m   Compiling�[0m aho-corasick v1.1.3
> �[1m�[32m   Compiling�[0m rand_distr v0.5.1
> �[1m�[32m   Compiling�[0m errno v0.3.12
> �[1m�[32m   Compiling�[0m atomic-waker v1.1.2
> �[1m�[32m   Compiling�[0m mime v0.3.17
> �[1m�[32m   Compiling�[0m thiserror v2.0.12
> �[1m�[32m   Compiling�[0m try-lock v0.2.5
> �[1m�[32m   Compiling�[0m regex-syntax v0.8.5
> �[1m�[32m   Compiling�[0m want v0.3.1
> �[1m�[32m   Compiling�[0m pyo3-build-config v0.25.0
> �[1m�[32m   Compiling�[0m synstructure v0.13.2
> �[1m�[32m   Compiling�[0m http-body-util v0.1.3
> �[1m�[32m   Compiling�[0m anyhow v1.0.98
> �[1m�[32m   Compiling�[0m arrayvec v0.7.6
> �[1m�[32m   Compiling�[0m base64 v0.22.1
> �[1m�[32m   Compiling�[0m ident_case v1.0.1
> �[1m�[32m   Compiling�[0m utf-8 v0.7.6
> �[1m�[32m   Compiling�[0m tower-layer v0.3.3
> �[1m�[32m   Compiling�[0m system-configuration v0.6.1
> �[1m�[32m   Compiling�[0m ring v0.17.14
> �[1m�[32m   Compiling�[0m sync_wrapper v1.0.2
> �[1m�[32m   Compiling�[0m zeroize v1.8.1
> �[1m�[32m   Compiling�[0m litemap v0.8.0
> �[1m�[32m   Compiling�[0m reborrow v0.5.5
> �[1m�[32m   Compiling�[0m ipnet v2.11.0
> �[1m�[32m   Compiling�[0m writeable v0.6.1
> �[1m�[32m   Compiling�[0m rustls-pki-types v1.12.0
> �[1m�[32m   Compiling�[0m regex-automata v0.4.9
> �[1m�[32m   Compiling�[0m indexmap v2.9.0
> �[1m�[32m   Compiling�[0m block-buffer v0.10.4
> �[1m�[32m   Compiling�[0m crypto-common v0.1.6
> �[1m�[32m   Compiling�[0m serde_derive v1.0.219
> �[1m�[32m   Compiling�[0m zerofrom-derive v0.1.6
> �[1m�[32m   Compiling�[0m bytemuck_derive v1.9.3
> �[1m�[32m   Compiling�[0m yoke-derive v0.8.0
> �[1m�[32m   Compiling�[0m displaydoc v0.2.5
> �[1m�[32m   Compiling�[0m zerovec-derive v0.11.1
> �[1m�[32m   Compiling�[0m tokio-macros v2.5.0
> �[1m�[32m   Compiling�[0m tracing-attributes v0.1.28
> �[1m�[32m   Compiling�[0m tokio v1.45.1
> �[1m�[32m   Compiling�[0m futures-macro v0.3.31
> �[1m�[32m   Compiling�[0m bytemuck v1.23.0
> �[1m�[32m   Compiling�[0m thiserror-impl v1.0.69
> �[1m�[32m   Compiling�[0m zerofrom v0.1.6
> �[1m�[32m   Compiling�[0m thiserror-impl v2.0.12
> �[1m�[32m   Compiling�[0m futures-util v0.3.31
> �[1m�[32m   Compiling�[0m tracing v0.1.41
> �[1m�[32m   Compiling�[0m num-complex v0.4.6
> �[1m�[32m   Compiling�[0m yoke v0.8.0
> �[1m�[32m   Compiling�[0m half v2.6.0
> �[1m�[32m   Compiling�[0m regex v1.11.1
> �[1m�[32m   Compiling�[0m phf_macros v0.11.3
> �[1m�[32m   Compiling�[0m enum-as-inner v0.6.1
> �[1m�[32m   Compiling�[0m zerovec v0.11.2
> �[1m�[32m   Compiling�[0m zerotrie v0.2.2
> �[1m�[32m   Compiling�[0m form_urlencoded v1.2.1
> �[1m�[32m   Compiling�[0m rustversion v1.0.21
> �[1m�[32m   Compiling�[0m unicase v2.8.1
> �[1m�[32m   Compiling�[0m phf v0.11.3
> �[1m�[32m   Compiling�[0m sysctl v0.5.5
> �[1m�[32m   Compiling�[0m mime_guess v2.0.5
> �[1m�[32m   Compiling�[0m pulp v0.18.22
> �[1m�[32m   Compiling�[0m dyn-stack v0.10.0
> �[1m�[32m   Compiling�[0m digest v0.10.7
> �[1m�[32m   Compiling�[0m cpufeatures v0.2.17
> �[1m�[32m   Compiling�[0m tinystr v0.8.1
> �[1m�[32m   Compiling�[0m potential_utf v0.1.2
> �[1m�[32m   Compiling�[0m icu_locale_core v2.0.0
> �[1m�[32m   Compiling�[0m icu_collections v2.0.0
> �[1m�[32m   Compiling�[0m raw-cpuid v10.7.0
> �[1m�[32m   Compiling�[0m crc32fast v1.4.2
> �[1m�[32m   Compiling�[0m simd-adler32 v0.3.7
> �[1m�[32m   Compiling�[0m tokio-util v0.7.15
> �[1m�[32m   Compiling�[0m seq-macro v0.3.6
> �[1m�[32m   Compiling�[0m untrusted v0.9.0
> �[1m�[32m   Compiling�[0m icu_provider v2.0.0
> �[1m�[32m   Compiling�[0m tower v0.5.2
> �[1m�[32m   Compiling�[0m either v1.15.0
> �[1m�[32m   Compiling�[0m symphonia-core v0.5.4
> �[1m�[32m   Compiling�[0m rayon v1.10.0
> �[1m�[32m   Compiling�[0m string_cache_codegen v0.5.4
> �[1m�[32m   Compiling�[0m strsim v0.11.1
> �[1m�[32m   Compiling�[0m new_debug_unreachable v1.0.6
> �[1m�[32m   Compiling�[0m rustls v0.23.27
> �[1m�[32m   Compiling�[0m darling_core v0.20.11
> �[1m�[32m   Compiling�[0m h2 v0.4.10
> �[1m�[32m   Compiling�[0m icu_normalizer v2.0.0
> �[1m�[32m   Compiling�[0m serde_urlencoded v0.7.1
> �[1m�[32m   Compiling�[0m rustls-webpki v0.103.3
> �[1m�[32m   Compiling�[0m icu_properties v2.0.1
> �[1m�[32m   Compiling�[0m objc_exception v0.1.2
> �[1m�[32m   Compiling�[0m gemm-common v0.17.1
> �[1m�[32m   Compiling�[0m num-integer v0.1.46
> �[1m�[32m   Compiling�[0m security-framework-sys v2.14.0
> �[1m�[32m   Compiling�[0m subtle v2.6.1
> �[1m�[32m   Compiling�[0m winnow v0.7.10
> �[1m�[32m   Compiling�[0m toml_datetime v0.6.9
> �[1m�[32m   Compiling�[0m adler2 v2.0.0
> �[1m�[32m   Compiling�[0m fastrand v2.3.0
> �[1m�[32m   Compiling�[0m native-tls v0.2.14
> �[1m�[32m   Compiling�[0m tempfile v3.20.0
> �[1m�[32m   Compiling�[0m miniz_oxide v0.8.8
> �[1m�[32m   Compiling�[0m darling_macro v0.20.11
> �[1m�[32m   Compiling�[0m security-framework v2.11.1
> �[1m�[32m   Compiling�[0m idna_adapter v1.2.1
> �[1m�[32m   Compiling�[0m symphonia-metadata v0.5.4
> �[1m�[32m   Compiling�[0m webpki-roots v1.0.0
> �[1m�[32m   Compiling�[0m toml_edit v0.22.26
> �[1m�[32m   Compiling�[0m utf8_iter v1.0.4
> �[1m�[32m   Compiling�[0m hyper v1.6.0
> �[1m�[32m   Compiling�[0m http-range-header v0.4.2
> �[1m�[32m   Compiling�[0m precomputed-hash v0.1.1
> �[1m�[32m   Compiling�[0m idna v1.0.3
> �[1m�[32m   Compiling�[0m rand_chacha v0.3.1
> �[1m�[32m   Compiling�[0m proc-macro-crate v3.3.0
> �[1m�[32m   Compiling�[0m hyper-util v0.1.14
> �[1m�[32m   Compiling�[0m darling v0.20.11
> �[1m�[32m   Compiling�[0m sha1 v0.10.6
> �[1m�[32m   Compiling�[0m foreign-types-macros v0.2.3
> �[1m�[32m   Compiling�[0m malloc_buf v0.0.6
> �[1m�[32m   Compiling�[0m data-encoding v2.9.0
> �[1m�[32m   Compiling�[0m mac v0.1.1
> �[1m�[32m   Compiling�[0m foreign-types-shared v0.3.1
> �[1m�[32m   Compiling�[0m futf v0.1.5
> �[1m�[32m   Compiling�[0m foreign-types v0.5.0
> �[1m�[32m   Compiling�[0m objc v0.2.7
> �[1m�[32m   Compiling�[0m tokio-rustls v0.26.2
> �[1m�[32m   Compiling�[0m num_enum_derive v0.7.3
> �[1m�[32m   Compiling�[0m tokio-native-tls v0.3.1
> �[1m�[32m   Compiling�[0m url v2.5.4
> �[1m�[32m   Compiling�[0m string_cache v0.8.9
> �[1m�[32m   Compiling�[0m flate2 v1.1.1
> �[1m�[32m   Compiling�[0m gemm-f32 v0.17.1
> �[1m�[32m   Compiling�[0m core-graphics-types v0.1.3
> �[1m�[32m   Compiling�[0m iri-string v0.7.8
> �[1m�[32m   Compiling�[0m option-ext v0.2.0
> �[1m�[32m   Compiling�[0m block v0.1.6
> �[1m�[32m   Compiling�[0m zip v1.1.4
> �[1m�[32m   Compiling�[0m unicode-width v0.2.0
> �[1m�[32m   Compiling�[0m metal v0.27.0
> �[1m�[32m   Compiling�[0m num_enum v0.7.3
> �[1m�[32m   Compiling�[0m hyper-rustls v0.27.7
> �[1m�[32m   Compiling�[0m gemm-f16 v0.17.1
> �[1m�[32m   Compiling�[0m hyper-tls v0.6.0
> �[1m�[32m   Compiling�[0m tendril v0.4.3
> �[1m�[32m   Compiling�[0m symphonia-utils-xiph v0.5.4
> �[1m�[32m   Compiling�[0m gemm-c64 v0.17.1
> �[1m�[32m   Compiling�[0m gemm-c32 v0.17.1
> �[1m�[32m   Compiling�[0m gemm-f64 v0.17.1
> �[1m�[32m   Compiling�[0m tower-http v0.6.6
> �[1m�[32m   Compiling�[0m parse-zoneinfo v0.3.1
> �[1m�[32m   Compiling�[0m yoke-derive v0.7.5
> �[1m�[32m   Compiling�[0m async-trait v0.1.88
> �[1m�[32m   Compiling�[0m num_cpus v1.17.0
> �[1m�[32m   Compiling�[0m syn v1.0.109
> �[1m�[32m   Compiling�[0m chrono-tz-build v0.4.1
> �[1m�[32m   Compiling�[0m reqwest v0.12.19
> �[1m�[32m   Compiling�[0m gemm v0.17.1
> �[1m�[32m   Compiling�[0m safetensors v0.4.5
> �[1m�[32m   Compiling�[0m web_atoms v0.1.2
> �[1m�[32m   Compiling�[0m futures-executor v0.3.31
> �[1m�[32m   Compiling�[0m yoke v0.7.5
> �[1m�[32m   Compiling�[0m float8 v0.2.1
> �[1m�[32m   Compiling�[0m candle-metal-kernels v0.8.0 (https://github.com/EricLBuehler/candle.git?rev=e8209f3#e8209f39)
> �[1m�[32m   Compiling�[0m pyo3-ffi v0.25.0
> �[1m�[32m   Compiling�[0m pyo3-macros-backend v0.25.0
> �[1m�[32m   Compiling�[0m memmap2 v0.9.5
> �[1m�[32m   Compiling�[0m ahash v0.8.12
> �[1m�[32m   Compiling�[0m signal-hook v0.3.18
> �[1m�[32m   Compiling�[0m portable-atomic v1.11.0
> �[1m�[32m   Compiling�[0m utf8parse v0.2.2
> �[1m�[32m   Compiling�[0m unicode-segmentation v1.12.0
> �[1m�[32m   Compiling�[0m candle-core v0.8.0 (https://github.com/EricLBuehler/candle.git?rev=e8209f3#e8209f39)
> �[1m�[32m   Compiling�[0m futures v0.3.31
> �[1m�[32m   Compiling�[0m chrono-tz v0.10.3
> �[1m�[32m   Compiling�[0m derive_builder_core v0.20.2
> �[1m�[32m   Compiling�[0m num-bigint v0.4.6
> �[1m�[32m   Compiling�[0m markup5ever v0.14.1
> �[1m�[32m   Compiling�[0m match_token v0.1.0
> �[1m�[32m   Compiling�[0m iana-time-zone v0.1.63
> �[1m�[32m   Compiling�[0m rustfft v6.3.0
> �[1m�[32m   Compiling�[0m memoffset v0.9.1
> �[1m�[32m   Compiling�[0m bigdecimal v0.4.8
> �[1m�[32m   Compiling�[0m rust_decimal v1.37.1
> �[1m�[32m   Compiling�[0m weezl v0.1.10
> �[1m�[32m   Compiling�[0m esaxx-rs v0.1.10
> �[1m�[32m   Compiling�[0m dtoa v1.0.10
> �[1m�[32m   Compiling�[0m strsim v0.10.0
> �[1m�[32m   Compiling�[0m eyre v0.6.12
> �[1m�[32m   Compiling�[0m strength_reduce v0.2.4
> �[1m�[32m   Compiling�[0m bit-vec v0.8.0
> �[1m�[32m   Compiling�[0m minimal-lexical v0.2.1
> �[1m�[32m   Compiling�[0m bit-set v0.8.0
> �[1m�[32m   Compiling�[0m transpose v0.2.3
> �[1m�[32m   Compiling�[0m nom v7.1.3
> �[1m�[32m   Compiling�[0m dtoa-short v0.3.5
> �[1m�[32m   Compiling�[0m derive_builder_macro v0.20.2
> �[1m�[32m   Compiling�[0m darling_core v0.11.0
> �[1m�[32m   Compiling�[0m chrono v0.4.41
> �[1m�[32m   Compiling�[0m anstyle-parse v0.2.7
> �[1m�[32m   Compiling�[0m stop-words v0.8.1
> �[1m�[32m   Compiling�[0m console v0.15.11
> �[1m�[32m   Compiling�[0m dirs-sys v0.4.1
> �[1m�[32m   Compiling�[0m webpki-roots v0.26.11
> �[1m�[32m   Compiling�[0m primal-check v0.3.4
> �[1m�[32m   Compiling�[0m strum_macros v0.27.1
> �[1m�[32m   Compiling�[0m itertools v0.11.0
> �[1m�[32m   Compiling�[0m uuid v1.17.0
> �[1m�[32m   Compiling�[0m vob v3.0.4
> �[1m�[32m   Compiling�[0m fdeflate v0.3.7
> �[1m�[32m   Compiling�[0m zune-inflate v0.2.54
> �[1m�[32m   Compiling�[0m utoipa-gen v5.3.1
> �[1m�[32m   Compiling�[0m pyo3 v0.25.0
> �[1m�[32m   Compiling�[0m cssparser-macros v0.6.1
> �[1m�[32m   Compiling�[0m monostate-impl v0.1.14
> �[1m�[32m   Compiling�[0m selectors v0.26.0
> �[1m�[32m   Compiling�[0m socks v0.3.4
> �[1m�[32m   Compiling�[0m fxhash v0.2.1
> �[1m�[32m   Compiling�[0m mio v0.8.11
> �[1m�[32m   Compiling�[0m anstyle-query v1.1.3
> �[1m�[32m   Compiling�[0m bit_field v0.10.2
> �[1m�[32m   Compiling�[0m color_quant v1.1.0
> �[1m�[32m   Compiling�[0m colorchoice v1.0.4
> �[1m�[32m   Compiling�[0m quick-error v2.0.1
> �[1m�[32m   Compiling�[0m is_terminal_polyfill v1.70.1
> �[1m�[32m   Compiling�[0m anstyle v1.0.11
> �[1m�[32m   Compiling�[0m lebe v0.5.2
> �[1m�[32m   Compiling�[0m indenter v0.3.3
> �[1m�[32m   Compiling�[0m base64 v0.13.1
> �[1m�[32m   Compiling�[0m byteorder-lite v0.1.0
> �[1m�[32m   Compiling�[0m extended v0.1.0
> �[1m�[32m   Compiling�[0m regex-syntax v0.6.29
> �[1m�[32m   Compiling�[0m jpeg-decoder v0.3.1
> �[1m�[32m   Compiling�[0m zune-core v0.4.12
> �[1m�[32m   Compiling�[0m macro_rules_attribute-proc_macro v0.2.0
> �[1m�[32m   Compiling�[0m number_prefix v0.4.0
> �[1m�[32m   Compiling�[0m indicatif v0.17.11
> �[1m�[32m   Compiling�[0m zune-jpeg v0.4.16
> �[1m�[32m   Compiling�[0m strum v0.27.1
> �[1m�[32m   Compiling�[0m macro_rules_attribute v0.2.0
> �[1m�[32m   Compiling�[0m tiff v0.9.1
> �[1m�[32m   Compiling�[0m image-webp v0.2.1
> �[1m�[32m   Compiling�[0m spm_precompiled v0.1.4
> �[1m�[32m   Compiling�[0m pyo3-macros v0.25.0
> �[1m�[32m   Compiling�[0m regex-automata v0.1.10
> �[1m�[32m   Compiling�[0m symphonia-format-riff v0.5.4
> �[1m�[32m   Compiling�[0m anstream v0.6.19
> �[1m�[32m   Compiling�[0m exr v1.73.0
> �[1m�[32m   Compiling�[0m signal-hook-mio v0.2.4
> �[1m�[32m   Compiling�[0m gif v0.13.1
> �[1m�[32m   Compiling�[0m rayon-cond v0.3.0
> �[1m�[32m   Compiling�[0m cssparser v0.34.0
> �[1m�[32m   Compiling�[0m ureq v2.12.1
> �[1m�[32m   Compiling�[0m monostate v0.1.14
> �[1m�[32m   Compiling�[0m png v0.17.16
> �[1m�[32m   Compiling�[0m dirs v5.0.1
> �[1m�[32m   Compiling�[0m darling_macro v0.11.0
> �[1m�[32m   Compiling�[0m hashbrown v0.14.5
> �[1m�[32m   Compiling�[0m mistralrs-paged-attn v0.6.0 (/private/tmp/nix-build-mistral-rs-0.6.0.drv-0/source/mistralrs-paged-attn)
> �[1m�[32m   Compiling�[0m utoipa v5.3.1
> �[1m�[32m   Compiling�[0m markup5ever v0.16.1
> �[1m�[32m   Compiling�[0m derive_builder v0.20.2
> �[1m�[32m   Compiling�[0m fancy-regex v0.14.0
> �[1m�[32m   Compiling�[0m num-rational v0.4.2
> �[1m�[32m   Compiling�[0m symphonia-format-ogg v0.5.4
> �[1m�[32m   Compiling�[0m symphonia-format-isomp4 v0.5.4
> �[1m�[32m   Compiling�[0m symphonia-bundle-flac v0.5.4
> �[1m�[32m   Compiling�[0m symphonia-codec-vorbis v0.5.4
> �[1m�[32m   Compiling�[0m dirs-sys v0.5.0
> �[1m�[32m   Compiling�[0m tungstenite v0.24.0
> �[1m�[32m   Compiling�[0m cached_proc_macro v0.24.0
> �[1m�[32m   Compiling�[0m toktrie v0.7.29
> �[1m�[32m   Compiling�[0m symphonia-bundle-mp3 v0.5.4
> �[1m�[32m   Compiling�[0m symphonia-codec-pcm v0.5.4
> �[1m�[32m   Compiling�[0m itertools v0.13.0
> �[1m�[32m   Compiling�[0m serde_spanned v0.6.8
> �[1m�[32m   Compiling�[0m packedvec v1.2.5
> �[1m�[32m   Compiling�[0m qoi v0.4.1
> �[1m�[32m   Compiling�[0m derive_more v0.99.20
> �[1m�[32m   Compiling�[0m terminal_size v0.4.2
> �[1m�[32m   Compiling�[0m serde_derive_internals v0.29.1
> �[1m�[32m   Compiling�[0m ordered-float v5.0.0
> �[1m�[32m   Compiling�[0m servo_arc v0.4.0
> �[1m�[32m   Compiling�[0m csv-core v0.1.12
> �[1m�[32m   Compiling�[0m unicode-normalization-alignments v0.1.12
> �[1m�[32m   Compiling�[0m schemars v0.8.22
> �[1m�[32m   Compiling�[0m llguidance v0.7.29
> �[1m�[32m   Compiling�[0m unicode-width v0.1.14
> �[1m�[32m   Compiling�[0m cached_proc_macro_types v0.1.1
> �[1m�[32m   Compiling�[0m cfg_aliases v0.2.1
> �[1m�[32m   Compiling�[0m toml_write v0.1.1
> �[1m�[32m   Compiling�[0m overload v0.1.1
> �[1m�[32m   Compiling�[0m unindent v0.2.4
> �[1m�[32m   Compiling�[0m clap_lex v0.7.4
> �[1m�[32m   Compiling�[0m indoc v2.0.6
> �[1m�[32m   Compiling�[0m web-time v1.1.0
> �[1m�[32m   Compiling�[0m unicode_categories v0.1.1
> �[1m�[32m   Compiling�[0m mistralrs-quant v0.6.0 (/private/tmp/nix-build-mistral-rs-0.6.0.drv-0/source/mistralrs-quant)
> �[1m�[32m   Compiling�[0m clap_builder v4.5.39
> �[1m�[32m   Compiling�[0m cached v0.55.1
> �[1m�[32m   Compiling�[0m tokenizers v0.21.1
> �[1m�[32m   Compiling�[0m Inflector v0.11.4
> �[1m�[32m   Compiling�[0m nu-ansi-term v0.46.0
> �[1m�[32m   Compiling�[0m getopts v0.2.21
> �[1m�[32m   Compiling�[0m schemars_derive v0.8.22
> �[1m�[32m   Compiling�[0m csv v1.3.1
> �[1m�[32m   Compiling�[0m image v0.25.6
> �[1m�[31merror�[0m�[1m:�[0m failed to run custom build command for `mistralrs-quant v0.6.0 (/private/tmp/nix-build-mistral-rs-0.6.0.drv-0/source/mistralrs-quant)`
> 
> Caused by:
>   process didn't exit successfully: `/private/tmp/nix-build-mistral-rs-0.6.0.drv-0/source/target/release/build/mistralrs-quant-fb892795f13e5cd5/build-script-build` (exit status: 101)
>   --- stdout
>   cargo::rerun-if-changed=src/metal_kernels/bitwise.metal
>   cargo::rerun-if-changed=src/metal_kernels/blockwise_fp8.metal
>   cargo::rerun-if-changed=src/metal_kernels/bnb_dequantize.metal
>   cargo::rerun-if-changed=src/metal_kernels/hqq_dequantize.metal
>   cargo::rerun-if-changed=src/metal_kernels/quantized.metal
>   cargo::rerun-if-changed=src/metal_kernels/scan.metal
>   cargo::rerun-if-changed=src/metal_kernels/sort.metal
>   cargo::rerun-if-changed=src/metal_kernels/copy.metal
>   cargo::rerun-if-changed=src/metal_kernels/utils.metal
>   cargo::rerun-if-changed=src/metal_kernels/bf16.metal
>   cargo::rerun-if-changed=src/metal_kernels/scan_impl.metal
>   cargo::rerun-if-changed=src/metal_kernels/sort_impl.metal
>   cargo::rerun-if-changed=src/metal_kernels/copy_impl.metal
>   cargo::rerun-if-changed=build.rs
> 
>   --- stderr
>   error: tool 'metal' not found
>   error: tool 'metal' not found
> 
>   thread 'main' panicked at mistralrs-quant/build.rs:237:25:
>   Compiling metal -> air failed. Exit with status: exit status: 1
>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> �[1m�[33mwarning�[0m�[1m:�[0m build failed, waiting for other jobs to finish...
> ```

In the absence of a(n easy) way of disabling the pre-compiling of shaders, I disabled `metalSupport` by default and marked it as broken.

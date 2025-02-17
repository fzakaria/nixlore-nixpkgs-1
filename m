From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsonschema-cli: init at 0.29.0
Date: Mon, 17 Feb 2025 22:46:03 +0000
Message-ID: <382774.rc1958832844@nixpkgs.nixlore.dev>
In-Reply-To: <382774.rc1958260955@nixpkgs.nixlore.dev>
References: <382774@nixpkgs.nixlore.dev> <382774.rc1958260955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382774#discussion_r1958832844
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  passthru = {
> +    tests = {

Sorry if I misunderstood. I expect this package definition includes and runs the upstream snapshot tests.
```
�[1m�[32m     Running�[0m tests/cli.rs (target/x86_64-unknown-linux-gnu/release/deps/cli-6bf5d206366139da)

running 6 tests
test test_no_instances ... ok
test test_invalid_schema ... ok
test test_invalid_instance ... ok
test test_multiple_instances ... ok
test test_version ... ok
test test_valid_instance ... ok

test result: ok. 6 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s
```
From the nixpkgs-review log.
```
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7v55q4djq8l6sxdpjgqj7qkrwpvb8mb4-jsonschema-cli-0.29.0.tar.gz
source root is jsonschema-cli-0.29.0.tar.gz
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/jsonschema-cli-0.29.0.tar.gz/Cargo.lock and /build/jsonschema-cli-0.29.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release
[1m[32m   Compiling[0m proc-macro2 v1.0.93
[1m[32m   Compiling[0m unicode-ident v1.0.16
[1m[32m   Compiling[0m autocfg v1.4.0
[1m[32m   Compiling[0m libc v0.2.169
[1m[32m   Compiling[0m stable_deref_trait v1.2.0
[1m[32m   Compiling[0m memchr v2.7.4
[1m[32m   Compiling[0m smallvec v1.13.2
[1m[32m   Compiling[0m num-traits v0.2.19
[1m[32m   Compiling[0m quote v1.0.38
[1m[32m   Compiling[0m syn v2.0.98
[1m[32m   Compiling[0m serde v1.0.217
[1m[32m   Compiling[0m writeable v0.5.5
[1m[32m   Compiling[0m itoa v1.0.14
[1m[32m   Compiling[0m litemap v0.7.4
[1m[32m   Compiling[0m slab v0.4.9
[1m[32m   Compiling[0m pin-project-lite v0.2.16
[1m[32m   Compiling[0m futures-core v0.3.31
[1m[32m   Compiling[0m icu_locid_transform_data v1.5.0
[1m[32m   Compiling[0m futures-sink v0.3.31
[1m[32m   Compiling[0m futures-io v0.3.31
[1m[32m   Compiling[0m icu_properties_data v1.5.0
[1m[32m   Compiling[0m pin-utils v0.1.0
[1m[32m   Compiling[0m futures-task v0.3.31
[1m[32m   Compiling[0m fnv v1.0.7
[1m[32m   Compiling[0m bytes v1.10.0
[1m[32m   Compiling[0m once_cell v1.20.3
[1m[32m   Compiling[0m futures-util v0.3.31
[1m[32m   Compiling[0m http v1.2.0
[1m[32m   Compiling[0m num-integer v0.1.46
[1m[32m   Compiling[0m socket2 v0.5.8
[1m[32m   Compiling[0m mio v1.0.3
[1m[32m   Compiling[0m synstructure v0.13.1
[1m[32m   Compiling[0m cfg-if v1.0.0
[1m[32m   Compiling[0m icu_normalizer_data v1.5.0
[1m[32m   Compiling[0m utf8_iter v1.0.4
[1m[32m   Compiling[0m write16 v1.0.0
[1m[32m   Compiling[0m percent-encoding v2.3.1
[1m[32m   Compiling[0m httparse v1.10.0
[1m[32m   Compiling[0m utf16_iter v1.0.5
[1m[32m   Compiling[0m tokio v1.43.0
[1m[32m   Compiling[0m http-body v1.0.1
[1m[32m   Compiling[0m lock_api v0.4.12
[1m[32m   Compiling[0m ryu v1.0.19
[1m[32m   Compiling[0m serde_json v1.0.138
[1m[32m   Compiling[0m try-lock v0.2.5
[1m[32m   Compiling[0m ref-cast v1.0.23
[1m[32m   Compiling[0m version_check v0.9.5
[1m[32m   Compiling[0m parking_lot_core v0.9.10
[1m[32m   Compiling[0m ahash v0.8.11
[1m[32m   Compiling[0m want v0.3.1
[1m[32m   Compiling[0m form_urlencoded v1.2.1
[1m[32m   Compiling[0m num-bigint v0.4.6
[1m[32m   Compiling[0m tracing-core v0.1.33
[1m[32m   Compiling[0m zerofrom-derive v0.1.5
[1m[32m   Compiling[0m yoke-derive v0.7.5
[1m[32m   Compiling[0m zerofrom v0.1.5
[1m[32m   Compiling[0m zerovec-derive v0.10.3
[1m[32m   Compiling[0m yoke v0.7.5
[1m[32m   Compiling[0m displaydoc v0.2.5
[1m[32m   Compiling[0m zerovec v0.10.4
[1m[32m   Compiling[0m serde_derive v1.0.217
[1m[32m   Compiling[0m tinystr v0.7.6
[1m[32m   Compiling[0m icu_locid v1.5.0
[1m[32m   Compiling[0m icu_provider_macros v1.5.0
[1m[32m   Compiling[0m icu_provider v1.5.0
[1m[32m   Compiling[0m icu_locid_transform v1.5.0
[1m[32m   Compiling[0m icu_collections v1.5.0
[1m[32m   Compiling[0m icu_properties v1.5.1
[1m[32m   Compiling[0m ref-cast-impl v1.0.23
[1m[32m   Compiling[0m futures-channel v0.3.31
[1m[32m   Compiling[0m tower-service v0.3.3
[1m[32m   Compiling[0m utf8parse v0.2.2
[1m[32m   Compiling[0m scopeguard v1.2.0
[1m[32m   Compiling[0m hyper v1.6.0
[1m[32m   Compiling[0m anstyle-parse v0.2.6
[1m[32m   Compiling[0m num-rational v0.4.2
[1m[32m   Compiling[0m icu_normalizer v1.5.0
[1m[32m   Compiling[0m idna_adapter v1.2.0
[1m[32m   Compiling[0m idna v1.0.3
[1m[32m   Compiling[0m tracing v0.1.41
[1m[32m   Compiling[0m getrandom v0.2.15
[1m[32m   Compiling[0m num-iter v0.1.45
[1m[32m   Compiling[0m num-complex v0.4.6
[1m[32m   Compiling[0m sync_wrapper v1.0.2
[1m[32m   Compiling[0m aho-corasick v1.1.3
[1m[32m   Compiling[0m zerocopy v0.7.35
[1m[32m   Compiling[0m regex-syntax v0.8.5
[1m[32m   Compiling[0m borrow-or-share v0.2.2
[1m[32m   Compiling[0m anstyle v1.0.10
[1m[32m   Compiling[0m bit-vec v0.8.0
[1m[32m   Compiling[0m anstyle-query v1.1.2
[1m[32m   Compiling[0m tower-layer v0.3.3
[1m[32m   Compiling[0m colorchoice v1.0.3
[1m[32m   Compiling[0m is_terminal_polyfill v1.70.1
[1m[32m   Compiling[0m anstream v0.6.18
[1m[32m   Compiling[0m tower v0.5.2
[1m[32m   Compiling[0m bit-set v0.8.0
[1m[32m   Compiling[0m fluent-uri v0.3.2
[1m[32m   Compiling[0m num v0.4.3
[1m[32m   Compiling[0m parking_lot v0.12.3
[1m[32m   Compiling[0m regex-automata v0.4.9
[1m[32m   Compiling[0m hyper-util v0.1.10
[1m[32m   Compiling[0m url v2.5.4
[1m[32m   Compiling[0m serde_urlencoded v0.7.1
[1m[32m   Compiling[0m http-body-util v0.1.2
[1m[32m   Compiling[0m ipnet v2.11.0
[1m[32m   Compiling[0m heck v0.5.0
[1m[32m   Compiling[0m vsimd v0.8.0
[1m[32m   Compiling[0m outref v0.5.2
[1m[32m   Compiling[0m lazy_static v1.5.0
[1m[32m   Compiling[0m log v0.4.25
[1m[32m   Compiling[0m uuid v1.13.1
[1m[32m   Compiling[0m strsim v0.11.1
[1m[32m   Compiling[0m clap_lex v0.7.4
[1m[32m   Compiling[0m base64 v0.22.1
[1m[32m   Compiling[0m mime v0.3.17
[1m[32m   Compiling[0m reqwest v0.12.12
[1m[32m   Compiling[0m clap_builder v4.5.27
[1m[32m   Compiling[0m uuid-simd v0.8.0
[1m[32m   Compiling[0m fraction v0.15.3
[1m[32m   Compiling[0m clap_derive v4.5.28
[1m[32m   Compiling[0m fancy-regex v0.14.0
[1m[32m   Compiling[0m referencing v0.29.0
[1m[32m   Compiling[0m email_address v0.2.9
[1m[32m   Compiling[0m num-cmp v0.1.0
[1m[32m   Compiling[0m bytecount v0.6.8
[1m[32m   Compiling[0m jsonschema v0.29.0
[1m[32m   Compiling[0m clap v4.5.28
[1m[32m   Compiling[0m jsonschema-cli v0.29.0 (/build/jsonschema-cli-0.29.0.tar.gz)
[1m[32m    Finished[0m `release` profile [optimized] target(s) in 1m 32s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 1 minutes 32 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 4 --profile release --target x86_64-unknown-linux-gnu --offline -- --test-threads=4
[1m[32m   Compiling[0m syn v2.0.98
[1m[32m   Compiling[0m rustix v0.38.44
[1m[32m   Compiling[0m doc-comment v0.3.3
[1m[32m   Compiling[0m getrandom v0.3.1
[1m[32m   Compiling[0m predicates-core v1.0.9
[1m[32m   Compiling[0m difflib v0.4.0
[1m[32m   Compiling[0m termtree v0.5.1
[1m[32m   Compiling[0m assert_cmd v2.0.16
[1m[32m   Compiling[0m bitflags v2.8.0
[1m[32m   Compiling[0m linux-raw-sys v0.4.15
[1m[32m   Compiling[0m predicates v3.1.3
[1m[32m   Compiling[0m predicates-tree v1.0.12
[1m[32m   Compiling[0m bstr v1.11.3
[1m[32m   Compiling[0m console v0.15.10
[1m[32m   Compiling[0m synstructure v0.13.1
[1m[32m   Compiling[0m wait-timeout v0.2.1
[1m[32m   Compiling[0m fastrand v2.3.0
[1m[32m   Compiling[0m similar v2.7.0
[1m[32m   Compiling[0m linked-hash-map v0.5.6
[1m[32m   Compiling[0m tempfile v3.16.0
[1m[32m   Compiling[0m zerofrom-derive v0.1.5
[1m[32m   Compiling[0m yoke-derive v0.7.5
[1m[32m   Compiling[0m zerovec-derive v0.10.3
[1m[32m   Compiling[0m displaydoc v0.2.5
[1m[32m   Compiling[0m zerofrom v0.1.5
[1m[32m   Compiling[0m yoke v0.7.5
[1m[32m   Compiling[0m serde_derive v1.0.217
[1m[32m   Compiling[0m icu_provider_macros v1.5.0
[1m[32m   Compiling[0m ref-cast-impl v1.0.23
[1m[32m   Compiling[0m pin-project-internal v1.1.9
[1m[32m   Compiling[0m zerovec v0.10.4
[1m[32m   Compiling[0m ref-cast v1.0.23
[1m[32m   Compiling[0m clap_derive v4.5.28
[1m[32m   Compiling[0m tinystr v0.7.6
[1m[32m   Compiling[0m icu_locid v1.5.0
[1m[32m   Compiling[0m icu_collections v1.5.0
[1m[32m   Compiling[0m icu_provider v1.5.0
[1m[32m   Compiling[0m serde v1.0.217
[1m[32m   Compiling[0m icu_locid_transform v1.5.0
[1m[32m   Compiling[0m clap v4.5.28
[1m[32m   Compiling[0m pin-project v1.1.9
[1m[32m   Compiling[0m icu_properties v1.5.1
[1m[32m   Compiling[0m insta v1.42.1
[1m[32m   Compiling[0m icu_normalizer v1.5.0
[1m[32m   Compiling[0m serde_json v1.0.138
[1m[32m   Compiling[0m idna_adapter v1.2.0
[1m[32m   Compiling[0m idna v1.0.3
[1m[32m   Compiling[0m url v2.5.4
[1m[32m   Compiling[0m fluent-uri v0.3.2
[1m[32m   Compiling[0m serde_urlencoded v0.7.1
[1m[32m   Compiling[0m ahash v0.8.11
[1m[32m   Compiling[0m referencing v0.29.0
[1m[32m   Compiling[0m reqwest v0.12.12
[1m[32m   Compiling[0m email_address v0.2.9
[1m[32m   Compiling[0m jsonschema v0.29.0
[1m[32m   Compiling[0m jsonschema-cli v0.29.0 (/build/jsonschema-cli-0.29.0.tar.gz)
[1m[32m    Finished[0m `release` profile [optimized] target(s) in 58.81s
[1m[32m     Running[0m unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/jsonschema_cli-61df4afc79a9ae3e)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

[1m[32m     Running[0m tests/cli.rs (target/x86_64-unknown-linux-gnu/release/deps/cli-6bf5d206366139da)

running 6 tests
test test_no_instances ... ok
test test_invalid_schema ... ok
test test_invalid_instance ... ok
test test_multiple_instances ... ok
test test_version ... ok
test test_valid_instance ... ok

test result: ok. 6 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

Finished cargoCheckHook
checkPhase completed in 59 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/j92lnyj16ybw7gsb7z5ya4v8ib3fadk5-jsonschema-cli-0.29.0
shrinking /nix/store/j92lnyj16ybw7gsb7z5ya4v8ib3fadk5-jsonschema-cli-0.29.0/bin/jsonschema-cli
checking for references to /build/ in /nix/store/j92lnyj16ybw7gsb7z5ya4v8ib3fadk5-jsonschema-cli-0.29.0...
patching script interpreter paths in /nix/store/j92lnyj16ybw7gsb7z5ya4v8ib3fadk5-jsonschema-cli-0.29.0
stripping (with command strip and flags -S -p) in  /nix/store/j92lnyj16ybw7gsb7z5ya4v8ib3fadk5-jsonschema-cli-0.29.0/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Successfully managed to find version 0.29.0 in the output of the command /nix/store/j92lnyj16ybw7gsb7z5ya4v8ib3fadk5-jsonschema-cli-0.29.0/bin/jsonschema-cli --version
Version: 0.29.0
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing

```

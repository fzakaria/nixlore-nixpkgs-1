From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fh: 0.1.10 -> 0.1.16, fix build
Date: Fri, 16 Aug 2024 03:09:38 +0000
Message-ID: <331327.c2292649638@nixpkgs.nixlore.dev>
In-Reply-To: <331327@nixpkgs.nixlore.dev>
References: <331327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331327#issuecomment-2292649638
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 331327` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fh

Log
```
fh> buildPhase completed in 2 minutes 26 seconds
fh> Running phase: installPhase
fh> install: skipping file '/dev/fd/63', as it was replaced while being copied
fh> Running phase: fixupPhase
fh> install: skipping file '/dev/fd/63', as it was replaced while being copied
fh> checking for references to /private/tmp/nix-build-fh-0.1.10-vendor.tar.gz.drv-0/ in /nix/store/ihsz16z0b5dk6lflv1g3dvd2ypsrdhwl-fh-0.1.10-vendor.tar.gz...
fh> patching script interpreter paths in /nix/store/ihsz16z0b5dk6lflv1g3dvd2ypsrdhwl-fh-0.1.10-vendor.tar.gz
fh> install: skipping file '/dev/fd/63', as it was replaced while being copied
fh> Running phase: unpackPhase
fh> install: skipping file '/dev/fd/63', as it was replaced while being copied
fh> unpacking source archive /nix/store/fdfigc8c578172j0d5rcvcz30khjcvzc-source
fh> source root is source
fh> Executing cargoSetupPostUnpackHook
fh> unpacking source archive /nix/store/ihsz16z0b5dk6lflv1g3dvd2ypsrdhwl-fh-0.1.10-vendor.tar.gz
fh> Finished cargoSetupPostUnpackHook
fh> Running phase: patchPhase
fh> install: skipping file '/dev/fd/63', as it was replaced while being copied
fh> applying patch /nix/store/grf813fcjrqibjv603hj3w4xd86xl2qc-fix-clang-18-bindgen-version-cargo-lock.patch
fh> patching file Cargo.lock
fh> Executing cargoSetupPostPatchHook
fh> Validating consistency between /private/tmp/nix-build-fh-0.1.10.drv-0/source/Cargo.lock and /private/tmp/nix-build-fh-0.1.10.drv-0/fh-0.1.10-vendor.tar.gz/Cargo.lock
fh> Finished cargoSetupPostPatchHook
fh> Running phase: configurePhase
fh> install: skipping file '/dev/fd/63', as it was replaced while being copied
fh> Running phase: buildPhase
fh> install: skipping file '/dev/fd/63', as it was replaced while being copied
fh> Executing cargoBuildHook
fh> ++ env CC_X86_64_APPLE_DARWIN=/nix/store/k23dj57l3zs3ahh0blhdkj80z295ncv8-clang-wrapper-16.0.6/bin/cc CXX_X86_64_APPLE_DARWIN=/nix/store/k23dj57l3zs3ahh0blhdkj80z295ncv8-clang-wrapper-16.0.6/bin/c++ CARGO_TARGET_X86_64_APPLE_DARWIN_LINKER=/nix/store/k23dj57l3zs3ahh0blhdkj80z295ncv8-clang-wrapper-16.0.6/bin/cc CC_X86_64_APPLE_DARWIN=/nix/store/k23dj57l3zs3ahh0blhdkj80z295ncv8-clang-wrapper-16.0.6/bin/cc CXX_X86_64_APPLE_DARWIN=/nix/store/k23dj57l3zs3ahh0blhdkj80z295ncv8-clang-wrapper-16.0.6/bin/c++ CARGO_TARGET_X86_64_APPLE_DARWIN_LINKER=/nix/store/k23dj57l3zs3ahh0blhdkj80z295ncv8-clang-wrapper-16.0.6/bin/cc CARGO_BUILD_TARGET=x86_64-apple-darwin HOST_CC=/nix/store/k23dj57l3zs3ahh0blhdkj80z295ncv8-clang-wrapper-16.0.6/bin/cc HOST_CXX=/nix/store/k23dj57l3zs3ahh0blhdkj80z295ncv8-clang-wrapper-16.0.6/bin/c++ cargo build -j 8 --target x86_64-apple-darwin --offline --profile release
fh> warning: `/private/tmp/nix-build-fh-0.1.10.drv-0/.cargo/config` is deprecated in favor of `config.toml`
fh> note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
fh> warning: `/private/tmp/nix-build-fh-0.1.10.drv-0/.cargo/config` is deprecated in favor of `config.toml`
fh> note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
fh>    Compiling proc-macro2 v1.0.67
fh>    Compiling unicode-ident v1.0.12
fh>    Compiling libc v0.2.148
fh>    Compiling autocfg v1.1.0
fh>    Compiling cfg-if v1.0.0
fh>    Compiling memchr v2.6.3
fh>    Compiling serde v1.0.188
fh>    Compiling log v0.4.20
fh>    Compiling itoa v1.0.9
fh>    Compiling once_cell v1.18.0
fh>    Compiling parking_lot_core v0.9.8
fh>    Compiling lock_api v0.4.10
fh>    Compiling pin-project-lite v0.2.13
fh>    Compiling thiserror v1.0.48
fh>    Compiling smallvec v1.11.0
fh>    Compiling utf8parse v0.2.1
fh>    Compiling scopeguard v1.2.0
fh>    Compiling tracing-core v0.1.31
fh>    Compiling bytes v1.5.0
fh>    Compiling signal-hook-registry v1.4.1
fh>    Compiling cc v1.0.83
fh>    Compiling mio v0.8.8
fh>    Compiling quote v1.0.33
fh>    Compiling futures-core v0.3.28
fh>    Compiling syn v2.0.37
fh>    Compiling parking_lot v0.12.1
fh>    Compiling fnv v1.0.7
fh>    Compiling ryu v1.0.15
fh>    Compiling glob v0.3.1
fh>    Compiling version_check v0.9.4
fh>    Compiling socket2 v0.5.4
fh>    Compiling num_cpus v1.16.0
fh>    Compiling slab v0.4.9
fh>    Compiling clang-sys v1.6.1
fh>    Compiling spin v0.5.2
fh>    Compiling futures-task v0.3.28
fh>    Compiling ring v0.16.20
fh>    Compiling serde_json v1.0.107
fh>    Compiling untrusted v0.7.1
fh>    Compiling heck v0.4.1
fh>    Compiling regex-syntax v0.7.5
fh>    Compiling hashbrown v0.14.2
fh>    Compiling tinyvec_macros v0.1.1
fh>    Compiling minimal-lexical v0.2.1
fh>    Compiling futures-util v0.3.28
fh>    Compiling lazy_static v1.4.0
fh>    Compiling equivalent v1.0.1
fh>    Compiling nom v7.1.3
fh>    Compiling tinyvec v1.6.0
fh>    Compiling proc-macro-error-attr v1.0.4
fh>    Compiling http v0.2.9
fh>    Compiling indexmap v2.1.0
fh>    Compiling vte_generate_state_changes v0.1.1
fh>    Compiling anstyle-parse v0.2.1
fh>    Compiling regex-automata v0.3.8
fh>    Compiling arrayvec v0.5.2
fh>    Compiling pin-utils v0.1.0
fh>    Compiling colorchoice v1.0.0
fh>    Compiling anstyle-query v1.0.0
fh>    Compiling bindgen v0.69.4
fh>    Compiling percent-encoding v2.3.0
fh>    Compiling ucd-trie v0.1.6
fh>    Compiling syn v1.0.109
fh>    Compiling signal-hook v0.3.17
fh>    Compiling anstyle v1.0.3
fh>    Compiling futures-channel v0.3.28
fh>    Compiling httparse v1.8.0
fh>    Compiling either v1.13.0
fh>    Compiling futures-sink v0.3.28
fh>    Compiling rustls v0.21.7
fh>    Compiling itertools v0.12.1
fh>    Compiling cexpr v0.6.0
fh>    Compiling regex v1.9.5
fh>    Compiling anstream v0.5.0
fh>    Compiling form_urlencoded v1.2.0
fh>    Compiling vte v0.10.1
fh>    Compiling unicode-normalization v0.1.22
fh>    Compiling proc-macro-error v1.0.4
fh>    Compiling aho-corasick v1.1.0
fh>    Compiling rustc-hash v1.1.0
fh>    Compiling bitflags v2.4.0
fh>    Compiling try-lock v0.2.4
fh>    Compiling shlex v1.3.0
fh>    Compiling clap_lex v0.5.1
fh>    Compiling lazycell v1.3.0
fh>    Compiling unicode-bidi v0.3.13
fh>    Compiling regex-syntax v0.6.29
fh>    Compiling idna v0.4.0
fh>    Compiling serde_derive v1.0.188
fh>    Compiling thiserror-impl v1.0.48
fh>    Compiling tracing-attributes v0.1.26
fh>    Compiling tokio-macros v2.1.0
fh>    Compiling tokio v1.32.0
fh>    Compiling tracing v0.1.37
fh>    Compiling futures-macro v0.3.28
fh>    Compiling pest v2.7.3
fh>    Compiling sct v0.7.0
fh>    Compiling rustls-webpki v0.101.5
fh>    Compiling tokio-util v0.7.8
fh>    Compiling pest_meta v2.7.3
fh>    Compiling h2 v0.3.24
fh>    Compiling regex-automata v0.1.10
fh>    Compiling clap_derive v4.4.2
fh>    Compiling ansitok v0.2.0
fh>    Compiling clap_builder v4.4.4
fh>    Compiling want v0.3.1
fh>    Compiling http-body v0.4.5
fh>    Compiling backtrace v0.3.69
fh>    Compiling socket2 v0.4.9
fh>    Compiling num-traits v0.2.17
fh>    Compiling adler v1.0.2
fh>    Compiling eyre v0.6.8
fh>    Compiling overload v0.1.1
fh>    Compiling unicode-width v0.1.10
fh>    Compiling httpdate v1.0.3
fh>    Compiling portable-atomic v1.4.3
fh>    Compiling tower-service v0.3.2
fh>    Compiling gimli v0.28.0
fh>    Compiling hyper v0.14.27
fh>    Compiling nu-ansi-term v0.46.0
fh>    Compiling miniz_oxide v0.7.1
fh>    Compiling clap v4.4.4
fh>    Compiling signal-hook-mio v0.2.3
fh>    Compiling ansi-str v0.8.0
fh>    Compiling addr2line v0.21.0
fh>    Compiling tokio-rustls v0.24.1
fh>    Compiling matchers v0.1.0
fh>    Compiling pest_generator v2.7.3
fh>    Compiling url v2.4.1
fh>    Compiling tracing-serde v0.1.3
fh>    Compiling nixel v5.2.0
fh>    Compiling sharded-slab v0.1.4
fh>    Compiling object v0.32.1
fh>    Compiling thread_local v1.1.7
fh>    Compiling core-foundation-sys v0.8.4
fh>    Compiling bytecount v0.6.7
fh>    Compiling semver v1.0.18
fh>    Compiling indenter v0.3.3
fh>    Compiling base64 v0.21.4
fh>    Compiling rustc-demangle v0.1.23
fh>    Compiling bitflags v1.3.2
fh>    Compiling async-trait v0.1.73
fh>    Compiling unicode-segmentation v1.10.1
fh>    Compiling newline-converter v0.2.2
fh>    Compiling crossterm v0.25.0
fh>    Compiling rustls-pemfile v1.0.3
fh>    Compiling papergrid v0.10.0
fh>    Compiling iana-time-zone v0.1.57
fh>    Compiling tracing-subscriber v0.3.17
fh>    Compiling pest_derive v2.7.3
fh>    Compiling hyper-rustls v0.24.1
fh>    Compiling tabled_derive v0.6.0
fh>    Compiling serde_urlencoded v0.7.1
fh>    Compiling console v0.15.7
fh>    Compiling csv-core v0.1.11
fh>    Compiling encoding_rs v0.8.33
fh>    Compiling owo-colors v3.5.0
fh>    Compiling webpki-roots v0.25.2
fh>    Compiling dyn-clone v1.0.14
fh>    Compiling mime v0.3.17
fh>    Compiling ipnet v2.8.0
fh>    Compiling number_prefix v0.4.0
fh>    Compiling indicatif v0.17.6
fh>    Compiling color-eyre v0.6.2
fh>    Compiling inquire v0.6.2
fh>    Compiling reqwest v0.11.20
fh>    Compiling csv v1.3.0
fh>    Compiling tabled v0.14.0
fh>    Compiling chrono v0.4.31
fh>    Compiling tracing-error v0.2.0
fh>    Compiling handlebars v4.4.0
fh>    Compiling clap_complete v4.4.1
fh>    Compiling nix-config-parser v0.2.0
fh>    Compiling gethostname v0.4.3
fh>    Compiling xdg v2.5.2
fh>    Compiling urlencoding v2.1.3
fh>    Compiling fh v0.1.10 (/private/tmp/nix-build-fh-0.1.10.drv-0/source)
fh>     Finished `release` profile [optimized] target(s) in 2m 37s
fh> Executing cargoInstallPostBuildHook
fh> Finished cargoInstallPostBuildHook
fh> Finished cargoBuildHook
fh> buildPhase completed in 2 minutes 41 seconds
fh> Running phase: checkPhase
fh> install: skipping file '/dev/fd/63', as it was replaced while being copied
fh> Executing cargoCheckHook
fh> ++ cargo test -j 8 --profile release --target x86_64-apple-darwin --offline -- --test-threads=8
fh> warning: `/private/tmp/nix-build-fh-0.1.10.drv-0/.cargo/config` is deprecated in favor of `config.toml`
fh> note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
fh> warning: `/private/tmp/nix-build-fh-0.1.10.drv-0/.cargo/config` is deprecated in favor of `config.toml`
fh> note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
fh>    Compiling tracing v0.1.37
fh>    Compiling rustversion v1.0.14
fh>    Compiling serde_json v1.0.107
fh>    Compiling ring v0.16.20
fh>    Compiling pin-project-internal v1.1.3
fh>    Compiling time-core v0.1.2
fh>    Compiling tower-layer v0.3.2
fh>    Compiling cookie v0.17.0
fh>    Compiling time-macros v0.2.15
fh>    Compiling tokio-util v0.7.8
fh>    Compiling rustls v0.21.7
fh>    Compiling anyhow v1.0.75
fh>    Compiling deranged v0.3.8
fh>    Compiling h2 v0.3.24
fh>    Compiling axum-core v0.3.4
fh>    Compiling sct v0.7.0
fh>    Compiling rustls-webpki v0.101.5
fh>    Compiling pin-project v1.1.3
fh>    Compiling axum v0.6.20
fh>    Compiling tower v0.4.13
fh>    Compiling time v0.3.29
fh>    Compiling axum-macros v0.3.8
fh> error[E0282]: type annotations needed for `Box<_>`
fh>   --> /private/tmp/nix-build-fh-0.1.10.drv-0/fh-0.1.10-vendor.tar.gz/time/src/format_description/parse/mod.rs:83:9
fh>    |
fh> 83 |     let items = format_items
fh>    |         ^^^^^
fh> ...
fh> 86 |     Ok(items.into())
fh>    |              ---- type must be known at this point
fh>    |
fh> help: consider giving `items` an explicit type, where the placeholders `_` are specified
fh>    |
fh> 83 |     let items: Box<_> = format_items
fh>    |              ++++++++
fh>    Compiling serde_path_to_error v0.1.14
fh> For more information about this error, try `rustc --explain E0282`.
fh> error: could not compile `time` (lib) due to 1 previous error
fh> warning: build failed, waiting for other jobs to finish...
error: builder for '/nix/store/3ryzfcmf2r22zwywak1nah130r0ba82k-fh-0.1.10.drv' failed with exit code 101
error: 1 dependencies of derivation '/nix/store/k04bmdbp1qqcbjhwaf2d03lwbnbp6s17-review-shell.drv' failed to build
```

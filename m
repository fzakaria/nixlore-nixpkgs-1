From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: novops gets built twice
Date: Mon, 26 Aug 2024 13:03:27 +0000
Message-ID: <337466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337466
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I was trying to add the autocompletion to novops and my laptop CPU was flirting with the 97 celsius bar so I had a peek at the build logs and I think it gets built twice:
```
Executing cargoBuildHook
++ env CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu HOST_CC=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc HOST_CXX=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ cargo build -j 12 --target x86_64-unknown-linux-gnu --offline --profile release
warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
   Compiling proc-macro2 v1.0.82
   Compiling unicode-ident v1.0.12
   Compiling libc v0.2.154
   Compiling cfg-if v1.0.0
   Compiling autocfg v1.3.0
   Compiling version_check v0.9.4
   Compiling cc v1.0.97
   Compiling pin-project-lite v0.2.14
   Compiling itoa v1.0.11
   Compiling bytes v1.6.0
   Compiling serde v1.0.201
   Compiling futures-core v0.3.30
   Compiling memchr v2.7.2
   Compiling parking_lot_core v0.9.10
   Compiling smallvec v1.13.2
   Compiling scopeguard v1.2.0
   Compiling fnv v1.0.7
   Compiling futures-sink v0.3.30
   Compiling once_cell v1.19.0
   Compiling pin-utils v0.1.0
   Compiling log v0.4.21
   Compiling futures-io v0.3.30
   Compiling ryu v1.0.18
   Compiling futures-channel v0.3.30
   Compiling futures-task v0.3.30
   Compiling lock_api v0.4.12
   Compiling slab v0.4.9
   Compiling subtle v2.5.0
   Compiling tracing-core v0.1.32
   Compiling http v0.2.12
   Compiling typenum v1.17.0
   Compiling zeroize v1.7.0
   Compiling generic-array v0.14.7
   Compiling num-traits v0.2.19
   Compiling powerfmt v0.2.0
   Compiling num-conv v0.1.0
   Compiling spin v0.9.8
   Compiling quote v1.0.36
   Compiling percent-encoding v2.3.1
   Compiling time-core v0.1.2
   Compiling untrusted v0.9.0
   Compiling time-macros v0.2.18
   Compiling syn v2.0.61
   Compiling getrandom v0.2.15
   Compiling socket2 v0.5.7
   Compiling signal-hook-registry v1.4.2
   Compiling mio v0.8.11
   Compiling parking_lot v0.12.2
   Compiling num_cpus v1.16.0
   Compiling http-body v0.4.6
   Compiling ring v0.17.8
   Compiling ahash v0.8.11
   Compiling num_threads v0.1.7
   Compiling rand_core v0.6.4
   Compiling zerocopy v0.7.34
   Compiling either v1.11.0
   Compiling allocator-api2 v0.2.18
   Compiling semver v1.0.23
   Compiling form_urlencoded v1.2.1
   Compiling openssl-probe v0.1.5
   Compiling httparse v1.8.0
   Compiling equivalent v1.0.1
   Compiling http v1.1.0
   Compiling rustls v0.21.12
   Compiling try-lock v0.2.5
   Compiling hashbrown v0.14.5
   Compiling want v0.3.1
   Compiling rustc_version v0.4.0
   Compiling vsimd v0.8.0
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling outref v0.5.1
   Compiling digest v0.10.7
   Compiling httpdate v1.0.3
   Compiling tower-service v0.3.2
   Compiling base64 v0.21.7
   Compiling num-integer v0.1.46
   Compiling bytes-utils v0.1.4
   Compiling tinyvec_macros v0.1.1
   Compiling ppv-lite86 v0.2.17
   Compiling tinyvec v1.6.0
   Compiling base64-simd v0.8.0
   Compiling indexmap v2.2.6
   Compiling http-body v1.0.0
   Compiling rustls-pemfile v1.0.4
   Compiling unicode-bidi v0.3.15
   Compiling http-body-util v0.1.1
   Compiling rustls-native-certs v0.6.3
   Compiling const-oid v0.9.6
   Compiling base64ct v1.6.0
   Compiling der v0.6.1
   Compiling cpufeatures v0.2.12
   Compiling crc32fast v1.4.0
   Compiling rand_chacha v0.3.1
   Compiling pkg-config v0.3.30
   Compiling vcpkg v0.2.15
   Compiling syn v1.0.109
   Compiling unicode-normalization v0.1.23
   Compiling rand v0.8.5
   Compiling sha2 v0.10.8
   Compiling crypto-bigint v0.4.9
   Compiling ff v0.12.1
   Compiling idna v0.5.0
   Compiling spki v0.6.0
   Compiling ident_case v1.0.1
   Compiling openssl-sys v0.9.102
   Compiling pkcs8 v0.9.0
   Compiling strsim v0.10.0
   Compiling base16ct v0.1.1
   Compiling group v0.12.1
   Compiling sec1 v0.3.0
   Compiling hmac v0.12.1
   Compiling serde_json v1.0.117
   Compiling bitflags v2.5.0
   Compiling rfc6979 v0.3.1
   Compiling elliptic-curve v0.12.3
   Compiling signature v1.6.4
   Compiling backtrace v0.3.71
   Compiling gimli v0.28.1
   Compiling adler v1.0.2
   Compiling fastrand v2.1.0
   Compiling ecdsa v0.14.8
   Compiling miniz_oxide v0.7.2
   Compiling aws-types v1.2.0
   Compiling object v0.32.2
   Compiling thiserror v1.0.60
   Compiling openssl v0.10.64
   Compiling anyhow v1.0.83
   Compiling foreign-types-shared v0.1.1
   Compiling hex v0.4.3
   Compiling rustc-demangle v0.1.24
   Compiling foreign-types v0.3.2
   Compiling p256 v0.11.1
   Compiling crypto-bigint v0.5.5
   Compiling native-tls v0.2.11
   Compiling getrandom v0.1.16
   Compiling crossbeam-utils v0.8.19
   Compiling mime v0.3.17
   Compiling regex-lite v0.1.5
   Compiling unicode-xid v0.2.4
   Compiling base64 v0.13.1
   Compiling serde_derive v1.0.201
   Compiling tokio-macros v2.2.0
   Compiling futures-macro v0.3.30
   Compiling tracing-attributes v0.1.27
   Compiling uuid-macro-internal v1.8.0
   Compiling uuid v1.8.0
   Compiling tokio v1.37.0
   Compiling futures-util v0.3.30
   Compiling addr2line v0.21.0
   Compiling thiserror-impl v1.0.60
   Compiling openssl-macros v0.1.1
   Compiling async-trait v0.1.80
   Compiling darling_core v0.14.4
   Compiling tracing v0.1.40
   Compiling rand_core v0.5.1
   Compiling darling_core v0.20.8
   Compiling encoding_rs v0.8.34
   Compiling webpki-roots v0.25.4
   Compiling rustls-webpki v0.101.7
   Compiling sct v0.7.1
   Compiling futures-executor v0.3.30
   Compiling sync_wrapper v0.1.2
   Compiling futures v0.3.30
   Compiling event-listener v2.5.3
   Compiling ipnet v2.9.0
   Compiling aho-corasick v1.1.3
   Compiling tokio-util v0.7.11
   Compiling aws-smithy-async v1.2.1
   Compiling tokio-native-tls v0.3.1
   Compiling h2 v0.3.26
   Compiling tokio-rustls v0.24.1
   Compiling darling_macro v0.20.8
   Compiling darling_macro v0.14.4
   Compiling concurrent-queue v2.5.0
   Compiling rand_chacha v0.2.2
   Compiling regex-syntax v0.8.3
   Compiling paste v1.0.15
   Compiling utf8parse v0.2.1
   Compiling xmlparser v0.13.6
   Compiling rustls v0.22.4
   Compiling fastrand v1.9.0
   Compiling deranged v0.3.11
   Compiling url v2.5.0
   Compiling serde_urlencoded v0.7.1
   Compiling iana-time-zone v0.1.60
   Compiling parking v2.2.0
   Compiling waker-fn v1.1.1
   Compiling http-types v2.12.0
   Compiling rustls-pki-types v1.7.0
   Compiling time v0.3.36
   Compiling regex-automata v0.4.6
   Compiling rustls-webpki v0.102.3
   Compiling futures-lite v1.13.0
   Compiling chrono v0.4.38
   Compiling serde_qs v0.8.5
   Compiling aws-smithy-xml v0.60.8
   Compiling anstyle-parse v0.2.4
   Compiling darling v0.14.4
   Compiling rand v0.7.3
   Compiling aws-smithy-types v1.1.9
   Compiling hyper v0.14.28
   Compiling async-channel v1.9.0
   Compiling darling v0.20.8
   Compiling aws-smithy-runtime-api v1.6.0
   Compiling aws-smithy-eventstream v0.60.4
   Compiling aws-smithy-json v0.60.7
   Compiling aws-smithy-http v0.60.8
   Compiling aws-credential-types v1.2.0
   Compiling aws-sigv4 v1.2.1
   Compiling aws-runtime v1.2.1
   Compiling pin-project-internal v1.1.5
   Compiling crc32c v0.6.5
   Compiling azure_core v0.8.0
   Compiling rustix v0.38.34
   Compiling matches v0.1.10
   Compiling anstyle-query v1.0.3
   Compiling is_terminal_polyfill v1.70.0
   Compiling urlencoding v2.1.3
   Compiling infer v0.2.3
   Compiling anstyle v1.0.7
   Compiling dyn-clone v1.0.17
   Compiling colorchoice v1.0.1
   Compiling anstream v0.6.14
   Compiling aws-smithy-query v0.60.7
   Compiling hyper-rustls v0.24.2
   Compiling hyper-tls v0.5.0
   Compiling pin-project v1.1.5
   Compiling aws-smithy-runtime v1.5.0
   Compiling reqwest v0.11.27
   Compiling idna v0.1.5
   Compiling serde_with_macros v2.3.3
   Compiling regex v1.10.4
   Compiling derive_builder_core v0.12.0
   Compiling synstructure v0.12.6
   Compiling itertools v0.12.1
   Compiling indexmap v1.9.3
   Compiling seahash v4.1.0
   Compiling percent-encoding v1.0.1
   Compiling linux-raw-sys v0.4.13
   Compiling heck v0.5.0
   Compiling strsim v0.11.1
   Compiling clap_lex v0.7.0
   Compiling clap_builder v4.5.2
   Compiling yup-oauth2 v8.3.2
   Compiling clap_derive v4.5.4
   Compiling url v1.7.2
   Compiling rustify_derive v0.5.3
   Compiling derive_builder_macro v0.12.0
   Compiling serde_with v2.3.3
   Compiling serde_path_to_error v0.1.16
   Compiling fix-hidden-lifetime-bug-proc_macros v0.2.5
   Compiling const_format_proc_macros v0.2.32
   Compiling serde_derive_internals v0.29.0
   Compiling sha1 v0.10.6
   Compiling md-5 v0.10.6
   Compiling itertools v0.10.5
   Compiling linked-hash-map v0.5.6
   Compiling unicode-width v0.1.12
   Compiling hashbrown v0.12.3
   Compiling lazy_static v1.4.0
   Compiling rand_core v0.4.2
   Compiling schemars v0.8.19
   Compiling rand_core v0.3.1
   Compiling const_format v0.2.32
   Compiling console v0.15.8
   Compiling schemars_derive v0.8.19
   Compiling yaml-rust v0.4.5
   Compiling aws-smithy-checksums v0.60.7
   Compiling google-apis-common v6.0.3
   Compiling fix-hidden-lifetime-bug v0.2.5
   Compiling oauth2 v4.4.2
   Compiling rustify v0.5.3
   Compiling derive_builder v0.12.0
   Compiling clap v4.5.4
   Compiling tempfile v3.10.1
   Compiling aws-sdk-sts v1.23.0
   Compiling aws-sdk-sso v1.23.0
   Compiling aws-sdk-ssooidc v1.23.0
   Compiling async-lock v2.8.0
   Compiling lru v0.12.3
   Compiling is-terminal v0.4.12
   Compiling humantime v2.1.0
   Compiling shell-words v1.1.0
   Compiling termcolor v1.4.1
   Compiling dialoguer v0.11.0
   Compiling env_logger v0.10.2
   Compiling aws-config v1.3.0
   Compiling aws-sdk-s3 v1.26.0
   Compiling azure_identity v0.9.0
   Compiling vaultrs v0.7.2
   Compiling clap_complete v4.5.2
   Compiling google-secretmanager1 v5.0.4+20240223
   Compiling serde_yaml v0.8.26
   Compiling azure_security_keyvault v0.8.0
   Compiling rand v0.5.6
   Compiling aws-sdk-ssm v1.26.0
   Compiling aws-sdk-iam v1.24.0
   Compiling aws-sdk-secretsmanager v1.25.0
   Compiling users v0.11.0
   Compiling home v0.5.9
   Compiling xdg v2.5.2
   Compiling convert_case v0.5.0
   Compiling base64 v0.22.1
   Compiling novops v0.15.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 4m 40s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 4 minutes 41 seconds
Running phase: checkPhase
Executing cargoCheckHook
++ cargo test -j 12 --profile release --target x86_64-unknown-linux-gnu --offline --lib -- --test-threads=12
warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
   Compiling ring v0.17.8
   Compiling openssl-sys v0.9.102
   Compiling diff v0.1.13
   Compiling yansi v0.5.1
   Compiling openssl v0.10.64
   Compiling native-tls v0.2.11
   Compiling pretty_assertions v1.4.0
   Compiling tokio-native-tls v0.3.1
   Compiling hyper-tls v0.5.0
   Compiling rustls v0.21.12
   Compiling rustls v0.22.4
   Compiling rustls-webpki v0.101.7
   Compiling sct v0.7.1
   Compiling aws-sigv4 v1.2.1
   Compiling rustls-webpki v0.102.3
   Compiling aws-runtime v1.2.1
   Compiling tokio-rustls v0.24.1
   Compiling hyper-rustls v0.24.2
   Compiling aws-smithy-runtime v1.5.0
   Compiling reqwest v0.11.27
   Compiling yup-oauth2 v8.3.2
   Compiling azure_core v0.8.0
   Compiling google-apis-common v6.0.3
   Compiling rustify v0.5.3
   Compiling aws-sdk-sso v1.23.0
   Compiling aws-sdk-ssooidc v1.23.0
   Compiling aws-sdk-sts v1.23.0
   Compiling aws-sdk-iam v1.24.0
   Compiling aws-sdk-s3 v1.26.0
   Compiling aws-config v1.3.0
   Compiling aws-sdk-ssm v1.26.0
   Compiling aws-sdk-secretsmanager v1.25.0
```
maybe because of :
```
  cargoTestFlags = [
      # Only run lib tests (unit tests)
      # All other tests are integration tests which should not be run with Nix build
      "--lib"
  ];
```
I am less familiar with rust build infra but could it be made into a runtime decision `checkFlags = [ "--lib" ];` for instance ?

### Steps to reproduce
`nix-build -A novops`

### Context

I was trying to add autocompletion to it:
```
diff --git a/pkgs/by-name/no/novops/package.nix b/pkgs/by-name/no/novops/package.nix
index 02f11dc208dd..d505568661a2 100644
--- a/pkgs/by-name/no/novops/package.nix
+++ b/pkgs/by-name/no/novops/package.nix
@@ -4,6 +4,7 @@
 , pkg-config
 , openssl
 , stdenv
+, installShellFiles
 , libiconv
 , darwin
 }:
@@ -29,6 +30,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   nativeBuildInputs = [
+    installShellFiles
     pkg-config # required for openssl-sys
   ];
 
@@ -38,6 +40,13 @@ rustPlatform.buildRustPackage rec {
       "--lib"
   ];
 
+  postInstall = ''
+    installShellCompletion --cmd syft \
+      --bash <($out/bin/novops completion bash) \
+      --fish <($out/bin/novops completion fish) \
+      --zsh <($out/bin/novops completion zsh)
+  '';
+
   meta = with lib; {
     description = "Cross-platform secret & config manager for development and CI environments";
     homepage = "https://github.com/PierreBeucher/novops";
```
## Technical details
unstable
cc @PierreBeucher

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337466

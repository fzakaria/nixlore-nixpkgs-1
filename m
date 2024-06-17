From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `just` cross-compliation fails
Date: Mon, 17 Jun 2024 16:31:37 +0000
Message-ID: <320569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320569
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
`nix-build nixpkgs#pkgsCross.aarch64-multiplatform.just`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/9h1h5ywnma5v83fz50m1mqrrigfc82a1-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/1z6146rzlrxj828xfwp2hldqp84i93vj-just-1.28.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/7h8dhav5p1birkid58b4vhv4k7jjqg1q-fix-just-path-in-tests.patch
patching file tests/completions/just.bash
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/just-1.28.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing cargoBuildHook
++ env CC_AARCH64_UNKNOWN_LINUX_GNU=/nix/store/6y65f2fsn8q6gkrcds0p70s86ll9cbgd-aarch64-unknown-linux-gnu-gcc-wrapper-13.3.0/bin/aarch64-unknown-linux-gnu-cc CXX_AARCH64_UNKNOWN_LINUX_GNU=/nix/store/6y65f2fsn8q6gkrcds0p70s86ll9cbgd-aarch64-unknown-linux-gnu-gcc-wr
apper-13.3.0/bin/aarch64-unknown-linux-gnu-c++ CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/6y65f2fsn8q6gkrcds0p70s86ll9cbgd-aarch64-unknown-linux-gnu-gcc-wrapper-13.3.0/bin/aarch64-unknown-linux-gnu-cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/mpm3i0sbqc
9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0/bin/cc 
CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu HOST_CC=/nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0/bin/cc HOST_CXX=/nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0/bin/c++ cargo build -j 40 --target aarch64-unknown-linux-gnu --offline
 --profile release
warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
   Compiling libc v0.2.155
   Compiling proc-macro2 v1.0.85
   Compiling unicode-ident v1.0.12
   Compiling cfg-if v1.0.0
   Compiling bitflags v2.5.0
   Compiling rustix v0.38.34
   Compiling linux-raw-sys v0.4.14
   Compiling crossbeam-utils v0.8.20
   Compiling typenum v1.17.0
   Compiling utf8parse v0.2.1
   Compiling version_check v0.9.4
   Compiling is_terminal_polyfill v1.70.0
   Compiling anstyle-query v1.1.0
   Compiling colorchoice v1.0.1
   Compiling anstyle v1.0.7
   Compiling memchr v2.7.2
   Compiling heck v0.5.0
   Compiling strsim v0.11.1
   Compiling regex-syntax v0.8.3
   Compiling clap_lex v0.7.0
   Compiling cfg_aliases v0.1.1
   Compiling rayon-core v1.12.1
   Compiling autocfg v1.3.0
   Compiling rustversion v1.0.17
   Compiling syn v1.0.109
   Compiling option-ext v0.2.0
   Compiling serde v1.0.203
   Compiling cc v1.0.98
   Compiling log v0.4.21
   Compiling semver v1.0.23
   Compiling camino v1.1.7
   Compiling ppv-lite86 v0.2.17
   Compiling serde_json v1.0.117
   Compiling either v1.12.0
   Compiling arrayvec v0.7.4
   Compiling iana-time-zone v0.1.60
   Compiling ryu v1.0.18
   Compiling roff v0.2.1
   Compiling humantime v2.1.0
   Compiling itoa v1.0.11
   Compiling constant_time_eq v0.3.0
   Compiling anstyle-parse v0.2.4
   Compiling unicode-segmentation v1.11.0
   Compiling nix v0.28.0
   Compiling arrayref v0.3.7
   Compiling fastrand v2.1.0
   Compiling typed-arena v2.0.2
   Compiling ansi_term v0.12.1
   Compiling lexiclean v0.0.1
   Compiling unicode-width v0.1.13
   Compiling dotenvy v0.15.7
   Compiling edit-distance v2.1.0
   Compiling target v2.1.0
   Compiling percent-encoding v2.3.1
   Compiling anstream v0.6.14
   Compiling generic-array v0.14.7
   Compiling num-traits v0.2.19
   Compiling similar v2.5.0
   Compiling aho-corasick v1.1.3
   Compiling crossbeam-epoch v0.9.18
   Compiling quote v1.0.36
   Compiling blake3 v1.5.1
   Compiling syn v2.0.66
   Compiling crossbeam-deque v0.8.5
   Compiling chrono v0.4.38
   Compiling rayon v1.10.0
   Compiling getrandom v0.2.15
   Compiling dirs-sys v0.4.1
   Compiling cpufeatures v0.2.12
   Compiling memmap2 v0.9.4
   Compiling num_cpus v1.16.0
   Compiling block-buffer v0.10.4
   Compiling crypto-common v0.1.6
   Compiling dirs v5.0.1
   Compiling digest v0.10.7
   Compiling rand_core v0.6.4
   Compiling uuid v1.8.0
   Compiling shellexpand v3.1.0
   Compiling regex-automata v0.4.6
   Compiling rand_chacha v0.3.1
   Compiling sha2 v0.10.8
   Compiling rand v0.8.5
   Compiling terminal_size v0.3.0
   Compiling tempfile v3.10.1
   Compiling clap_builder v4.5.2
   Compiling ctrlc v3.4.4
   Compiling derivative v2.2.0
   Compiling regex v1.10.4
   Compiling env_filter v0.1.0
   Compiling serde_derive v1.0.203
   Compiling snafu-derive v0.8.3
   Compiling strum_macros v0.26.4
   Compiling env_logger v0.11.3
   Compiling clap v4.5.4
   Compiling clap_complete v4.5.2
   Compiling clap_mangen v0.2.20
   Compiling strum v0.26.2
   Compiling snafu v0.8.3
   Compiling just v1.28.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 1m 23s
warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
   Compiling version_check v0.9.4
   Compiling pulldown-cmark v0.9.6
   Compiling unicode-width v0.1.13
   Compiling memchr v2.7.2
   Compiling bitflags v2.5.0
   Compiling getopts v0.2.21
   Compiling unicase v2.7.0
   Compiling pulldown-cmark-to-cmark v10.0.4
   Compiling generate-book v0.0.0 (/build/source/crates/generate-book)
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 3.52s
     Running `target/debug/generate-book`
warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
   Compiling libc v0.2.155
   Compiling proc-macro2 v1.0.85
   Compiling unicode-ident v1.0.12
   Compiling cfg-if v1.0.0
   Compiling bitflags v2.5.0
   Compiling rustix v0.38.34
   Compiling utf8parse v0.2.1
   Compiling crossbeam-utils v0.8.20
   Compiling typenum v1.17.0
   Compiling linux-raw-sys v0.4.14
   Compiling anstyle-query v1.1.0
   Compiling anstyle v1.0.7
   Compiling colorchoice v1.0.1
   Compiling is_terminal_polyfill v1.70.0
   Compiling memchr v2.7.2
   Compiling heck v0.5.0
   Compiling autocfg v1.3.0
   Compiling cfg_aliases v0.1.1
   Compiling rustversion v1.0.17
   Compiling strsim v0.11.1
   Compiling regex-syntax v0.8.3
   Compiling clap_lex v0.7.0
   Compiling rayon-core v1.12.1
   Compiling option-ext v0.2.0
   Compiling serde v1.0.203
   Compiling syn v1.0.109
   Compiling cc v1.0.98
   Compiling generic-array v0.14.7
   Compiling either v1.12.0
   Compiling log v0.4.21
   Compiling ppv-lite86 v0.2.17
   Compiling camino v1.1.7
   Compiling serde_json v1.0.117
   Compiling semver v1.0.23
   Compiling constant_time_eq v0.3.0
   Compiling arrayvec v0.7.4
   Compiling cpufeatures v0.2.12
   Compiling arrayref v0.3.7
   Compiling unicode-segmentation v1.11.0
   Compiling roff v0.2.1
   Compiling iana-time-zone v0.1.60
   Compiling fastrand v2.1.0
   Compiling nix v0.28.0
   Compiling humantime v2.1.0
   Compiling anstyle-parse v0.2.4
   Compiling itoa v1.0.11
   Compiling ryu v1.0.18
   Compiling percent-encoding v2.3.1
   Compiling typed-arena v2.0.2
   Compiling edit-distance v2.1.0
   Compiling target v2.1.0
   Compiling dotenvy v0.15.7
   Compiling anstream v0.6.14
   Compiling ansi_term v0.12.1
   Compiling lexiclean v0.0.1
   Compiling num-traits v0.2.19
   Compiling similar v2.5.0
   Compiling aho-corasick v1.1.3
   Compiling crossbeam-epoch v0.9.18
   Compiling quote v1.0.36
   Compiling crossbeam-deque v0.8.5
   Compiling syn v2.0.66
   Compiling blake3 v1.5.1
   Compiling chrono v0.4.38
The following warnings were emitted during compilation:

warning: blake3@1.5.1: The C compiler "aarch64-unknown-linux-gnu-gcc" does not support -mavx512f and -mavx512vl.
warning: blake3@1.5.1: aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'

error: failed to run custom build command for `blake3 v1.5.1`

Caused by:
  process didn't exit successfully: `/build/source/target/debug/build/blake3-5d59d5c4ee2b23bc/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-env-changed=CARGO_FEATURE_PURE
  cargo:rerun-if-env-changed=CARGO_FEATURE_NO_NEON
  HOST = Some("x86_64-unknown-linux-gnu")
  TARGET = Some("x86_64-unknown-linux-gnu")
  cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
  CC_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  CC_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_CC
  HOST_CC = None
  cargo:rerun-if-env-changed=CC
  CC = Some("aarch64-unknown-linux-gnu-gcc")
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  CARGO_CFG_TARGET_FEATURE = Some("fxsr,sse,sse2")
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  OPT_LEVEL = Some("0")
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some("true")
  CARGO_CFG_TARGET_FEATURE = Some("fxsr,sse,sse2")
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:warning=The C compiler "aarch64-unknown-linux-gnu-gcc" does not support -mavx512f and -mavx512vl.
  cargo:rerun-if-env-changed=BLAKE3_CI
  cargo:rerun-if-env-changed=CARGO_FEATURE_PREFER_INTRINSICS
  cargo:rerun-if-env-changed=CARGO_FEATURE_PURE
  cargo:rustc-cfg=blake3_sse2_ffi
  cargo:rustc-cfg=blake3_sse41_ffi
  cargo:rustc-cfg=blake3_avx2_ffi
  TARGET = Some("x86_64-unknown-linux-gnu")
  OPT_LEVEL = Some("0")
  HOST = Some("x86_64-unknown-linux-gnu")
  cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
  CC_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  CC_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_CC
  HOST_CC = None
  cargo:rerun-if-env-changed=CC
  CC = Some("aarch64-unknown-linux-gnu-gcc")
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some("true")
  CARGO_CFG_TARGET_FEATURE = Some("fxsr,sse,sse2")
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:warning=aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'

  --- stderr


  error occurred: Command "aarch64-unknown-linux-gnu-gcc" "-O0" "-ffunction-sections" "-fdata-sections" "-fPIC" "-gdwarf-4" "-fno-omit-frame-pointer" "-m64" "-Wall" "-Wextra" "-std=c11" "-o" "/build/source/target/debug/build/blake3-fbf1a4bc3d1edab8/out/db3b6bfb952
61072-blake3_sse2_x86-64_unix.o" "-c" "c/blake3_sse2_x86-64_unix.S" with args aarch64-unknown-linux-gnu-gcc did not execute successfully (status code exit status: 1).


warning: build failed, waiting for other jobs to finish...
/nix/store/79hc5i3dma6rr1yv6kcccr6s4x8s8avc-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@xrelkd @06kellyjac @adamcstephens

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - nixpkgs: `/home/gabe/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320569

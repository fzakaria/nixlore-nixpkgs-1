From: "gnull" <gnull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: immich on aarch64-linux
Date: Fri, 11 Oct 2024 11:35:54 +0000
Message-ID: <347911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347911
X-GitHub-Login: gnull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Running NixOS stable on aarch64 (my device is Rock64 ARM board), put the following in `configuration.nix`:

   ```nix
   { config, lib, pkgs, ... }:
     let
       unstable = import <nixos-unstable> { config = {
         allowUnfree = true;
         allowBroken = true;
       }; };
     in
   {
     imports =
       [
         # ...
         <nixos-unstable/nixos/modules/services/web-apps/immich.nix>
       ];
     nixpkgs.config.allowUnfree = true;
     nixpkgs.config.allowBroken = true;
   
     services.immich = {
       enable = true;
       package = unstable.immich;
       host = "0.0.0.0";
       openFirewall = true;
       mediaLocation = "/some/path";
       secretsFile = "/some/path";
       database.createDB = true;
     };
   
     # ...
   }
   ```
2. Run `nixos-rebuild switch`.

### Build log

  stacktrace
I'm providing the stacktrace output with ellipses `...` hiding the irrlevant parts of the long log.
```console
user@pine$ sudo nixos-rebuild switch --verbose
...
tests/test_http_parser.py::test_invalid_header_spacing[c-parser-pyloop-pre-SP-post-SP-name-empty] PASSED [ 40%]
tests/test_http_parser.py::test_invalid_header_spacing[c-parser-pyloop-pre-SP-post-SP-with-name] PASSED [ 40%]
error: failed to run custom build command for `pgrx-pg-sys v0.11.2`
note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/pgrx-pg-sys-d8c1b245b5d81ff4/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=PGRX_BUILD_VERBOSE
  cargo:rerun-if-env-changed=PGRX_PG_SYS_GENERATE_BINDINGS_FOR_RELEASE
  cargo:rerun-if-env-changed=PGRX_PG_CONFIG_PATH
  cargo:rerun-if-env-changed=PGRX_PG_CONFIG_AS_ENV
  cargo:rerun-if-env-changed=LLVM_CONFIG_PATH
  cargo:rerun-if-env-changed=LIBCLANG_PATH
  cargo:rerun-if-env-changed=LIBCLANG_STATIC_PATH
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=PGRX_PG_SYS_GENERATE_BINDINGS_FOR_RELEASE
  cargo:rerun-if-changed=include
  cargo:rerun-if-changed=cshim
  cargo:rerun-if-changed=/build/tmp.ZppIN7lSdT/config.toml
  cargo:rerun-if-env-changed=PGRX_TARGET_INFO_PATH_PG15_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PGRX_TARGET_INFO_PATH_PG15
  cargo:rerun-if-env-changed=PGRX_BINDGEN_NO_DETECT_INCLUDES_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PGRX_BINDGEN_NO_DETECT_INCLUDES
  cargo:rerun-if-env-changed=PGRX_INCLUDEDIR_SERVER_PG15_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PGRX_INCLUDEDIR_SERVER_PG15
  cargo:rerun-if-env-changed=PGRX_INCLUDEDIR_SERVER_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PGRX_INCLUDEDIR_SERVER

  --- stderr
  build_paths=BuildPaths { manifest_dir: "/build/cargo-vendor-dir/pgrx-pg-sys-0.11.2", out_dir: "/build/source/target/release/build/pgrx-pg-sys-63e9b2784f3dc9b7/out", src_dir: "/build/cargo-vendor-dir/pgrx-pg-sys-0.11.2/src/include", shim_src: "/build/cargo-vendor-dir/pgrx-pg-sys-0.11.2/cshim", shim_dst: "/build/source/target/release/build/pgrx-pg-sys-63e9b2784f3dc9b7/out/cshim" }
  Generating bindings for pg15
  pg_config --configure CLANG = None
  Bindgen found clang version 16.0.6
  found libclang at /nix/store/mcb1zzwvvxv37gpbhrla36h7ggbsq00c-clang-16.0.6-lib/lib/libclang.so.16.0.6
  Found include dirs ["/nix/store/mcb1zzwvvxv37gpbhrla36h7ggbsq00c-clang-16.0.6-lib/lib/clang/16/include"]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/port.h:212:70: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/port.h:214:55: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/port.h:216:58: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/port.h:218:43: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:173:40: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:174:49: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:177:30: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:177:56: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:179:43: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:180:52: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:182:47: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:186:31: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:186:57: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:189:30: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:189:56: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:191:41: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:194:31: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:194:57: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:208:48: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:239:54: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/elog.h:468:47: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/palloc.h:155:44: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/utils/palloc.h:156:80: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/lib/stringinfo.h:96:67: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  clang diag: /nix/store/hcwg6zz27j4wkf723wnl32nnfl76jyv7-postgresql-15.8/include/server/lib/stringinfo.h:107:78: warning: 'format' attribute argument not supported: gnu_printf [-Wignored-attributes]
  thread '<unnamed>' panicked at /build/cargo-vendor-dir/bindgen-0.68.1/codegen/mod.rs:4195:17:
  Invalid or unknown abi 16 for function "_ZGVnN4vv_atan2f" (Function { name: "_ZGVnN4vv_atan2f", mangled_name: Some("_ZGVnN4vv_atan2f"), link_name: None, signature: TypeId(ItemId(24466)), kind: Function, linkage: External })
  stack backtrace:
     0:     0xaaaaab283860 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::h75dbf07dc864c0bd
     1:     0xaaaaab2b8f14 - core::fmt::write::h0c7806eb64ac0461
     2:     0xaaaaab271404 - std::io::Write::write_fmt::ha53e993f45f43425
     3:     0xaaaaab283688 - std::sys_common::backtrace::print::hb1055ea5fa282e57
     4:     0xaaaaab284198 - std::panicking::default_hook::{{closure}}::h9bc2adbd2b89efe9
     5:     0xaaaaab283ea8 - std::panicking::default_hook::h55811f2d21d601c1
     6:     0xaaaaab284750 - std::panicking::rust_panic_with_hook::h976eed390f682de4
     7:     0xaaaaab284608 - std::panicking::begin_panic_handler::{{closure}}::h98a1c1b557857ce3
     8:     0xaaaaab283ab0 - std::sys_common::backtrace::__rust_end_short_backtrace::h70cf8b31899cdba4
     9:     0xaaaaab2843a8 - rust_begin_unwind
    10:     0xaaaaaab28908 - core::panicking::panic_fmt::h0971f4e715269fcb
    11:     0xaaaaaae415b4 - <bindgen::ir::function::Function as bindgen::codegen::CodeGenerator>::codegen::h7b257beb2884a756
    12:     0xaaaaaae3ce70 - <bindgen::ir::item::Item as bindgen::codegen::CodeGenerator>::codegen::h08abf6d5a135fdc3
    13:     0xaaaaaadf0688 - <bindgen::ir::module::Module as bindgen::codegen::CodeGenerator>::codegen::{{closure}}::h77a74579a6739d13
    14:     0xaaaaaadefe74 - <bindgen::ir::module::Module as bindgen::codegen::CodeGenerator>::codegen::h1bd150ef98bf79b2
    15:     0xaaaaaae3ce3c - <bindgen::ir::item::Item as bindgen::codegen::CodeGenerator>::codegen::h08abf6d5a135fdc3
    16:     0xaaaaaadfc190 - bindgen::codegen::codegen::{{closure}}::h71da7c01539b147e
    17:     0xaaaaaae97be0 - bindgen::ir::context::BindgenContext::gen::h265678a94775a2da
    18:     0xaaaaaadfbbec - bindgen::codegen::codegen::hdf62416f45ce8110
    19:     0xaaaaaae63678 - bindgen::Bindings::generate::h23df5d02392064fd
    20:     0xaaaaaae617b4 - bindgen::Builder::generate::hb03140717a367820
    21:     0xaaaaaab3e704 - build_script_build::run_bindgen::hffe562219f62c204
    22:     0xaaaaaab3d804 - build_script_build::get_bindings::h1123091ced69d004
    23:     0xaaaaaab397bc - build_script_build::generate_bindings::h5fd458d26c88047a
    24:     0xaaaaaab390b8 - build_script_build::main::{{closure}}::{{closure}}::{{closure}}::h98c432db71153463
    25:     0xaaaaaab5302c - std::sys_common::backtrace::__rust_begin_short_backtrace::hfc9579f8247f529f
    26:     0xaaaaaab4f428 - std::thread::Builder::spawn_unchecked_::{{closure}}::{{closure}}::h17aa9e9c1784fa1d
    27:     0xaaaaaab52d94 - <core::panic::unwind_safe::AssertUnwindSafe<F> as core::ops::function::FnOnce<()>>::call_once::h9e7e9247ff748300
    28:     0xaaaaaab553d4 - std::panicking::try::do_call::h5a026998b6f3a856
    29:     0xaaaaaab57550 - __rust_try
    30:     0xaaaaaab5535c - std::panicking::try::ha4927f7f0fb74eb3
    31:     0xaaaaaab4f2f8 - std::thread::Builder::spawn_unchecked_::{{closure}}::h87fdf72e5df39a29
    32:     0xaaaaaab62a00 - core::ops::function::FnOnce::call_once{{vtable.shim}}::h5f0cfc2b6638c0c6
    33:     0xaaaaab28d9cc - std::sys::pal::unix::thread::Thread::new::thread_start::hcea1972a38510991
    34:     0xfffff7da566c - start_thread
    35:     0xfffff7e08c8c - thread_start
    36:                0x0 - <unknown>
  thread 'main' panicked at /build/cargo-vendor-dir/pgrx-pg-sys-0.11.2/build.rs:201:41:
  thread panicked while generating bindings: Any { .. }
  stack backtrace:
     0:     0xaaaaab283860 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::h75dbf07dc864c0bd
     1:     0xaaaaab2b8f14 - core::fmt::write::h0c7806eb64ac0461
     2:     0xaaaaab271404 - std::io::Write::write_fmt::ha53e993f45f43425
     3:     0xaaaaab283688 - std::sys_common::backtrace::print::hb1055ea5fa282e57
     4:     0xaaaaab284198 - std::panicking::default_hook::{{closure}}::h9bc2adbd2b89efe9
     5:     0xaaaaab283ea8 - std::panicking::default_hook::h55811f2d21d601c1
     6:     0xaaaaab284750 - std::panicking::rust_panic_with_hook::h976eed390f682de4
     7:     0xaaaaab284608 - std::panicking::begin_panic_handler::{{closure}}::h98a1c1b557857ce3
     8:     0xaaaaab283ab0 - std::sys_common::backtrace::__rust_end_short_backtrace::h70cf8b31899cdba4
     9:     0xaaaaab2843a8 - rust_begin_unwind
    10:     0xaaaaaab28908 - core::panicking::panic_fmt::h0971f4e715269fcb
    11:     0xaaaaaab28c38 - core::result::unwrap_failed::h73b70ef0c4d97d03
    12:     0xaaaaaab5ee20 - core::result::Result<T,E>::expect::heb279c29ef0eabab
    13:     0xaaaaaab390f8 - build_script_build::main::{{closure}}::{{closure}}::he04ddbda1d55e2ee
    14:     0xaaaaaab5b854 - core::iter::adapters::map::map_try_fold::{{closure}}::h9df47a545b6e41c7
    15:     0xaaaaaab53810 - core::iter::traits::iterator::Iterator::try_fold::h3eba26c1b75c9499
    16:     0xaaaaaab5a190 - <core::iter::adapters::map::Map<I,F> as core::iter::traits::iterator::Iterator>::try_fold::h27c0364cf4480858
    17:     0xaaaaaab5d82c - <I as alloc::vec::in_place_collect::SpecInPlaceCollect<T,I>>::collect_in_place::h3e9a63723cb99fca
    18:     0xaaaaaab35a8c - alloc::vec::in_place_collect::<impl alloc::vec::spec_from_iter::SpecFromIter<T,I> for alloc::vec::Vec<T>>::from_iter::h7d542b33a24783d7
    19:     0xaaaaaab36a40 - <alloc::vec::Vec<T> as core::iter::traits::collect::FromIterator<T>>::from_iter::h89bf8d4aaf95d10f
    20:     0xaaaaaab5b000 - core::iter::traits::iterator::Iterator::collect::hceb24e2fd9c920e9
    21:     0xaaaaaab38fec - build_script_build::main::{{closure}}::h1d6769fb33fed027
    22:     0xaaaaaab5acac - std::thread::scoped::scope::{{closure}}::h9c54252971893fef
    23:     0xaaaaaab52dc4 - <core::panic::unwind_safe::AssertUnwindSafe<F> as core::ops::function::FnOnce<()>>::call_once::hc3e0b659b3f360dc
    24:     0xaaaaaab5541c - std::panicking::try::do_call::hc0e507e7766e93ba
    25:     0xaaaaaab57550 - __rust_try
    26:     0xaaaaaab552c8 - std::panicking::try::h5be0719db6006a89
    27:     0xaaaaaab5aa8c - std::thread::scoped::scope::hdc572c2ee807e882
    28:     0xaaaaaab38578 - build_script_build::main::hd57a982985a11691
    29:     0xaaaaaab62d94 - core::ops::function::FnOnce::call_once::hfdfec71ef7ff47ad
    30:     0xaaaaaab5301c - std::sys_common::backtrace::__rust_begin_short_backtrace::hc757b7b3f1353092
    31:     0xaaaaaab53090 - std::rt::lang_start::{{closure}}::haa5abbbc841b7955
    32:     0xaaaaab28425c - std::panicking::try::h1ea181fc1a5f2df1
    33:     0xaaaaab28a394 - std::rt::lang_start_internal::h739eda15a5578387
    34:     0xaaaaaab5306c - std::rt::lang_start::h3a39dd329bab6c96
    35:     0xaaaaaab42a98 - main
    36:     0xfffff7d4c500 - __libc_start_call_main
    37:     0xfffff7d4c5d8 - __libc_start_main@@GLIBC_2.34
    38:     0xaaaaaab28fb0 - _start
    39:                0x0 - <unknown>
warning: build failed, waiting for other jobs to finish...
tests/test_http_parser.py::test_invalid_header_spacing[c-parser-pyloop-pre-SP-post-SPSP-name-empty] PASSED [ 40%]
tests/test_http_parser.py::test_invalid_header_spacing[c-parser-pyloop-pre-SP-post-SPSP-with-name] PASSED [ 40%]
...
tests/test_test_utils.py::test_client_context_manager_response[options] PASSED [ 66%]
tests/test_test_utils.py::test_client_context_manager_response[post1] PASSED [ 66%]
error: builder for '/nix/store/81s2xkng694ma2qh94aqaj3lkn6vh107-pgvecto-rs-0.2.1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/w7lwk610bp58608cglrfzbv3a1casyi8-postgresql-and-plugins-15.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bchycdnhcca7h21z0sr43rx7niliglhb-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9h60asmb940lhr6g49x9p9vz31s4b1wq-unit-postgresql.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0xrs67ddvfx55mvx887smkdmlfj02fnz-nixos-system-pine-24.05.5518.ecbc1ca8ffd6.drv' failed to build
```
### Additional context

I'm new to NixOS, so the bug could be due to something wrong in my configuration. But I tried running the same on x86_64 and the build completed successfully.

### Notify maintainers

@jvanbruegge (immich) @diogotcorreia @esclear (pgvecto-rs)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.5518.ecbc1ca8ffd6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347911

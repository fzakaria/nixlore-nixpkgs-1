From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fuc
Date: Sun, 09 Feb 2025 02:25:25 +0000
Message-ID: <380520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380520
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Build `fuc`
2. Get error

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/282927553

### Relevant log output
```console
└─>nix-shell -p fuc                                           
this derivation will be built:
  /nix/store/hx6ha2djajpnwy828lv443p0pjhk0w8l-fuc-2.2.0.drv
these 3 paths will be fetched (35.55 MiB download, 607.74 MiB unpacked):
  /nix/store/wr5b4dg5s9r9dk2sdfy30hdvwdcgd1wc-clippy-1.84.0
  /nix/store/m507w722r6icfsh45nkgja6kxjwfk3c3-fuc-2.2.0-vendor
  /nix/store/gxi65p3mc2b129agad4sjc40liaqm87a-source
copying path '/nix/store/m507w722r6icfsh45nkgja6kxjwfk3c3-fuc-2.2.0-vendor' from 'https://cache.nixos.org'...
copying path '/nix/store/gxi65p3mc2b129agad4sjc40liaqm87a-source' from 'https://cache.nixos.org'...
copying path '/nix/store/wr5b4dg5s9r9dk2sdfy30hdvwdcgd1wc-clippy-1.84.0' from 'https://cache.nixos.org'...
building '/nix/store/hx6ha2djajpnwy828lv443p0pjhk0w8l-fuc-2.2.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/gxi65p3mc2b129agad4sjc40liaqm87a-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/fuc-2.2.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release --workspace --bin cpz --bin rmz
   Compiling proc-macro2 v1.0.86
   Compiling unicode-ident v1.0.12
   Compiling rustix v0.38.34
   Compiling semver v1.0.23
   Compiling bitflags v2.6.0
   Compiling linux-raw-sys v0.4.14
   Compiling crossbeam-utils v0.8.20
   Compiling utf8parse v0.2.2
   Compiling colorchoice v1.0.1
   Compiling is_terminal_polyfill v1.70.0
   Compiling anstyle v1.0.7
   Compiling anstyle-query v1.1.0
   Compiling thiserror v1.0.61
   Compiling clap_lex v0.7.1
   Compiling strsim v0.11.1
   Compiling heck v0.5.0
   Compiling once_cell v1.19.0
   Compiling anstyle-parse v0.2.4
   Compiling anstream v0.6.14
   Compiling rustc_version v0.4.0
   Compiling error-stack v0.4.1
   Compiling crossbeam-channel v0.5.13
   Compiling quote v1.0.36
   Compiling syn v2.0.68
   Compiling terminal_size v0.3.0
   Compiling clap_builder v4.5.8
   Compiling thiserror-impl v1.0.61
   Compiling typed-builder-macro v0.18.2
   Compiling clap_derive v4.5.8
   Compiling typed-builder v0.18.2
   Compiling fuc_engine v2.2.0 (/build/source/fuc_engine)
   Compiling clap v4.5.8
   Compiling cpz v2.2.0 (/build/source/cpz)
   Compiling rmz v2.2.0 (/build/source/rmz)
    Finished `release` profile [optimized] target(s) in 43.18s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 44 seconds
Running phase: checkPhase
Executing cargoCheckHook
cargoCheckHook flags: -j 16 --profile release --target x86_64-unknown-linux-gnu --offline -- --test-threads=16
   Compiling supercilex-tests v0.4.6
   Compiling lint v0.0.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 16.52s
     Running tests/api.rs (target/x86_64-unknown-linux-gnu/release/deps/api-4ba32cf5c21814fd)

running 2 tests
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Diff in /build/source/cpz/benches/copy_methods.rs:1:
 use std::{
     alloc,
     alloc::Layout,
-    fs::{copy, File, OpenOptions},
+    fs::{File, OpenOptions, copy},
     io::{BufRead, BufReader, Read, Write},
     path::{Path, PathBuf},
     time::Duration,
Diff in /build/source/cpz/benches/copy_methods.rs:9:
 
 use cache_size::l1_cache_size;
 use criterion::{
-    criterion_group, criterion_main, measurement::WallTime, AxisScale, BatchSize, BenchmarkGroup,
-    BenchmarkId, Criterion, PlotConfiguration, Throughput,
+    AxisScale, BatchSize, BenchmarkGroup, BenchmarkId, Criterion, PlotConfiguration, Throughput,
+    criterion_group, criterion_main, measurement::WallTime,
 };
 use memmap2::{Mmap, MmapOptions};
-use rand::{thread_rng, RngCore};
-use tempfile::{tempdir, TempDir};
+use rand::{RngCore, thread_rng};
+use tempfile::{TempDir, tempdir};
 
 // Don't use an OS backed tempfile since it might change the performance
 // characteristics of our copy
Diff in /build/source/cpz/benches/copy_methods.rs:102:
         b.iter_batched(
             || NormalTempFile::create(0, false),
             |files| {
-                use rustix::fs::{mknodat, FileType, Mode, CWD};
+                use rustix::fs::{CWD, FileType, Mode, mknodat};
 
                 mknodat(
                     CWD,
Diff in /build/source/cpz/benches/copy_methods.rs:128:
                 (files, dir)
             },
             |(files, dir)| {
-                use rustix::fs::{mknodat, FileType, Mode};
+                use rustix::fs::{FileType, Mode, mknodat};
 
                 mknodat(
                     &dir,
Diff in /build/source/cpz/benches/copy_methods.rs:150:
         let files = NormalTempFile::create(0, false);
         let path = files.to.as_path();
         b.iter(|| {
-            use rustix::fs::{openat, Mode, OFlags, CWD};
+            use rustix::fs::{CWD, Mode, OFlags, openat};
 
             openat(CWD, path, OFlags::CREATE, Mode::RWXU).unwrap()
         });
Diff in /build/source/cpz/benches/copy_methods.rs:162:
         let dir = File::open(files.dir.path()).unwrap();
         let path = files.to.file_name().unwrap();
         b.iter(|| {
-            use rustix::fs::{openat, Mode, OFlags};
+            use rustix::fs::{Mode, OFlags, openat};
 
             openat(&dir, path, OFlags::CREATE, Mode::RWXU).unwrap()
         });
Diff in /build/source/cpz/benches/copy_methods.rs:562:
 
 #[cfg(target_os = "linux")]
 fn allocate(file: &File, len: u64) {
-    use rustix::fs::{fallocate, FallocateFlags};
+    use rustix::fs::{FallocateFlags, fallocate};
     fallocate(file, FallocateFlags::empty(), 0, len).unwrap();
 }
 
Warning: the `version` option is deprecated. Use `style_edition` instead.
Diff in /build/source/cpz/src/main.rs:1:
 use std::{
     fs,
     mem::swap,
-    path::{PathBuf, MAIN_SEPARATOR, MAIN_SEPARATOR_STR},
+    path::{MAIN_SEPARATOR, MAIN_SEPARATOR_STR, PathBuf},
 };
 
 use clap::{ArgAction, Parser, ValueHint};
Diff in /build/source/cpz/src/main.rs:67:
 #[cfg(feature = "trace")]
 fn init_trace() {
     use tracing_subscriber::{
-        filter::LevelFilter, fmt::format::DefaultFields, layer::SubscriberExt,
-        util::SubscriberInitExt, EnvFilter,
+        EnvFilter, filter::LevelFilter, fmt::format::DefaultFields, layer::SubscriberExt,
+        util::SubscriberInitExt,
     };
 
     #[derive(Default)]
Diff in /build/source/cpz/src/main.rs:107:
     use indicatif::{ProgressState, ProgressStyle};
     use tracing::level_filters::LevelFilter;
     use tracing_indicatif::IndicatifLayer;
-    use tracing_subscriber::{layer::SubscriberExt, util::SubscriberInitExt, EnvFilter};
+    use tracing_subscriber::{EnvFilter, layer::SubscriberExt, util::SubscriberInitExt};
 
     let indicatif_layer = IndicatifLayer::new()
         .with_progress_style(
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Diff in /build/source/fuc_engine/src/lib.rs:5:
 
 use thiserror::Error;
 
-pub use crate::ops::{copy_file, remove_file, remove_file as remove_dir_all, CopyOp, RemoveOp};
+pub use crate::ops::{CopyOp, RemoveOp, copy_file, remove_file, remove_file as remove_dir_all};
 
 mod ops;
 
Diff in /build/source/fuc_engine/src/ops/copy.rs:3:
 use typed_builder::TypedBuilder;
 
 use crate::{
-    ops::{compat::DirectoryOp, IoErr},
     Error,
+    ops::{IoErr, compat::DirectoryOp},
 };
 
 /// Copies a file or directory at this path.
Diff in /build/source/fuc_engine/src/ops/copy.rs:158:
     use once_cell::sync::Lazy as LazyCell;
     use rustix::{
         fs::{
-            copy_file_range, mkdirat, openat, readlinkat, statx, symlinkat, AtFlags, FileType,
-            Mode, OFlags, RawDir, StatxFlags, CWD,
+            AtFlags, CWD, FileType, Mode, OFlags, RawDir, StatxFlags, copy_file_range, mkdirat,
+            openat, readlinkat, statx, symlinkat,
         },
         io::Errno,
-        thread::{unshare, UnshareFlags},
+        thread::{UnshareFlags, unshare},
     };
 
     use crate::{
Diff in /build/source/fuc_engine/src/ops/copy.rs:169:
+        Error,
         ops::{
-            compat::DirectoryOp, concat_cstrs, get_file_type, join_cstr_paths, path_buf_to_cstring,
-            IoErr,
+            IoErr, compat::DirectoryOp, concat_cstrs, get_file_type, join_cstr_paths,
+            path_buf_to_cstring,
         },
-        Error,
     };
 
     struct Impl<LF: FnOnce() -> (Sender<TreeNode>, JoinHandle<Result<(), Error>>)> {
Diff in /build/source/fuc_engine/src/ops/copy.rs:608:
     use rayon::prelude::*;
 
     use crate::{
-        ops::{compat::DirectoryOp, IoErr},
         Error,
+        ops::{IoErr, compat::DirectoryOp},
     };
 
     struct Impl {
Diff in /build/source/fuc_engine/src/ops/mod.rs:1:
 use std::{borrow::Cow, io};
 
-pub use copy::{copy_file, CopyOp};
+pub use copy::{CopyOp, copy_file};
 #[cfg(target_os = "linux")]
 use linux::{concat_cstrs, get_file_type, join_cstr_paths, path_buf_to_cstring};
-pub use remove::{remove_file, RemoveOp};
+pub use remove::{RemoveOp, remove_file};
 
 use crate::Error;
 
Diff in /build/source/fuc_engine/src/ops/mod.rs:36:
             ffi::{OsStrExt, OsStringExt},
             io::AsFd,
         },
-        path::{Path, PathBuf, MAIN_SEPARATOR},
+        path::{MAIN_SEPARATOR, Path, PathBuf},
     };
 
-    use rustix::fs::{statx, AtFlags, FileType, StatxFlags};
+    use rustix::fs::{AtFlags, FileType, StatxFlags, statx};
 
-    use crate::{ops::IoErr, Error};
+    use crate::{Error, ops::IoErr};
 
     impl<T> IoErr<Result<T, Error>> for Result<T, rustix::io::Errno> {
         fn map_io_err<I: Into<Cow<'static, str>>>(
Diff in /build/source/fuc_engine/src/ops/remove.rs:4:
     fmt::Debug,
     fs, io,
     marker::PhantomData,
-    path::{Path, MAIN_SEPARATOR_STR},
+    path::{MAIN_SEPARATOR_STR, Path},
 };
 
 use typed_builder::TypedBuilder;
Diff in /build/source/fuc_engine/src/ops/remove.rs:11:
 
 use crate::{
-    ops::{compat::DirectoryOp, IoErr},
     Error,
+    ops::{IoErr, compat::DirectoryOp},
 };
 
 /// Removes a file or directory at this path, after removing all its contents.
Diff in /build/source/fuc_engine/src/ops/remove.rs:136:
     use crossbeam_channel::{Receiver, Sender};
     use once_cell::sync::Lazy as LazyCell;
     use rustix::{
-        fs::{openat, unlinkat, AtFlags, FileType, Mode, OFlags, RawDir, CWD},
-        thread::{unshare, UnshareFlags},
+        fs::{AtFlags, CWD, FileType, Mode, OFlags, RawDir, openat, unlinkat},
+        thread::{UnshareFlags, unshare},
     };
 
     use crate::{
Diff in /build/source/fuc_engine/src/ops/remove.rs:144:
+        Error,
         ops::{
-            compat::DirectoryOp, concat_cstrs, get_file_type, join_cstr_paths, path_buf_to_cstring,
-            IoErr,
+            IoErr, compat::DirectoryOp, concat_cstrs, get_file_type, join_cstr_paths,
+            path_buf_to_cstring,
         },
-        Error,
     };
 
     struct Impl<LF: FnOnce() -> (Sender<TreeNode>, JoinHandle<Result<(), Error>>)> {
Diff in /build/source/fuc_engine/src/ops/remove.rs:439:
     use rayon::prelude::*;
 
     use crate::{
-        ops::{compat::DirectoryOp, IoErr},
         Error,
+        ops::{IoErr, compat::DirectoryOp},
     };
 
     struct Impl;
Diff in /build/source/fuc_engine/src/ops/remove.rs:483:
     use remove_dir_all::remove_dir_all;
 
     use crate::{
-        ops::{compat::DirectoryOp, IoErr},
         Error,
+        ops::{IoErr, compat::DirectoryOp},
     };
 
     struct Impl;
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
Diff in /build/source/rmz/benches/rmz.rs:1:
 use std::{fs, fs::File, io, num::NonZeroU64, path::Path, time::Duration};
 
 use criterion::{
-    criterion_group, criterion_main, measurement::WallTime, AxisScale, BenchmarkGroup, BenchmarkId,
-    Criterion, PlotConfiguration, Throughput,
+    AxisScale, BenchmarkGroup, BenchmarkId, Criterion, PlotConfiguration, Throughput,
+    criterion_group, criterion_main, measurement::WallTime,
 };
 use ftzz::{Generator, NumFilesWithRatio};
 use io_adapters::WriteExtension;
Warning: the `version` option is deprecated. Use `style_edition` instead.
Diff in /build/source/rmz/src/main.rs:47:
 #[cfg(feature = "trace")]
 fn init_trace() {
     use tracing_subscriber::{
-        filter::LevelFilter, fmt::format::DefaultFields, layer::SubscriberExt,
-        util::SubscriberInitExt, EnvFilter,
+        EnvFilter, filter::LevelFilter, fmt::format::DefaultFields, layer::SubscriberExt,
+        util::SubscriberInitExt,
     };
 
     #[derive(Default)]
Diff in /build/source/rmz/src/main.rs:87:
     use indicatif::{ProgressState, ProgressStyle};
     use tracing::level_filters::LevelFilter;
     use tracing_indicatif::IndicatifLayer;
-    use tracing_subscriber::{layer::SubscriberExt, util::SubscriberInitExt, EnvFilter};
+    use tracing_subscriber::{EnvFilter, layer::SubscriberExt, util::SubscriberInitExt};
 
     let indicatif_layer = IndicatifLayer::new()
         .with_progress_style(
Warning: the `version` option is deprecated. Use `style_edition` instead.
Warning: the `version` option is deprecated. Use `style_edition` instead.
test fmt ... FAILED
   Compiling proc-macro2 v1.0.86
   Compiling unicode-ident v1.0.12
   Compiling crossbeam-utils v0.8.20
   Compiling rayon-core v1.12.1
   Compiling semver v1.0.23
   Compiling autocfg v1.3.0
   Compiling rustix v0.38.34
    Checking linux-raw-sys v0.4.14
    Checking either v1.13.0
    Checking bitflags v2.6.0
   Compiling libc v0.2.155
    Checking utf8parse v0.2.2
    Checking futures-sink v0.3.30
    Checking futures-core v0.3.30
    Checking pin-project-lite v0.2.14
    Checking futures-io v0.3.30
    Checking anstyle v1.0.7
    Checking anstyle-parse v0.2.4
   Compiling thiserror v1.0.61
    Checking colorchoice v1.0.1
    Checking memchr v2.7.4
    Checking futures-channel v0.3.30
    Checking anstyle-query v1.1.0
    Checking pin-utils v0.1.0
    Checking cfg-if v1.0.0
    Checking futures-task v0.3.30
    Checking is_terminal_polyfill v1.70.0
    Checking strsim v0.11.1
    Checking clap_lex v0.7.1
    Checking bitflags v1.3.2
   Compiling heck v0.5.0
    Checking anstream v0.6.14
    Checking cvt v0.1.2
    Checking once_cell v1.19.0
    Checking tokio v1.38.0
    Checking lazy_static v1.5.0
    Checking normpath v1.2.0
    Checking cp_stdlib v0.0.0 (/build/source/comparisons/cp_stdlib)
    Checking tools v0.0.0 (/build/source/comparisons/tools)
    Checking rm_stdlib v0.0.0 (/build/source/comparisons/rm_stdlib)
   Compiling slab v0.4.9
   Compiling rustc_version v0.4.0
    Checking crossbeam-epoch v0.9.18
    Checking crossbeam-channel v0.5.13
   Compiling error-stack v0.4.1
   Compiling quote v1.0.36
    Checking crossbeam-deque v0.8.5
   Compiling syn v2.0.68
    Checking rayon v1.10.0
    Checking nix v0.26.4
    Checking fs_at v0.1.10
    Checking terminal_size v0.3.0
    Checking clap_builder v4.5.8
    Checking remove_dir_all v0.8.2
    Checking cp_rayon v0.0.0 (/build/source/comparisons/cp_rayon)
    Checking rm_rayon v0.0.0 (/build/source/comparisons/rm_rayon)
    Checking rm_remove_dir_all v0.0.0 (/build/source/comparisons/rm_remove_dir_all)
   Compiling futures-macro v0.3.30
   Compiling typed-builder-macro v0.18.2
   Compiling thiserror-impl v1.0.61
   Compiling clap_derive v4.5.8
    Checking futures-util v0.3.30
    Checking typed-builder v0.18.2
    Checking fuc_engine v2.2.0 (/build/source/fuc_engine)
    Checking clap v4.5.8
    Checking cpz v2.2.0 (/build/source/cpz)
    Checking rmz v2.2.0 (/build/source/rmz)
    Checking futures-executor v0.3.30
    Checking futures v0.3.30
    Checking rm_og_crappy v0.0.0 (/build/source/comparisons/rm_og_crappy)
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 17.78s
test clippy ... ok

failures:

---- fmt stdout ----
thread 'fmt' panicked at /build/fuc-2.2.0-vendor/supercilex-tests-0.4.6/src/lib.rs:29:18:
called `Result::unwrap()` on an `Err` value: ExitStatusError(unix_wait_status(256))
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    fmt

test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 17.89s

error: test failed, to rerun pass `--test api`
error: builder for '/nix/store/hx6ha2djajpnwy828lv443p0pjhk0w8l-fuc-2.2.0.drv' failed with exit code 101;
       last 50 log lines:
       >     Checking cp_stdlib v0.0.0 (/build/source/comparisons/cp_stdlib)
       >     Checking tools v0.0.0 (/build/source/comparisons/tools)
       >     Checking rm_stdlib v0.0.0 (/build/source/comparisons/rm_stdlib)
       >    Compiling slab v0.4.9
       >    Compiling rustc_version v0.4.0
       >     Checking crossbeam-epoch v0.9.18
       >     Checking crossbeam-channel v0.5.13
       >    Compiling error-stack v0.4.1
       >    Compiling quote v1.0.36
       >     Checking crossbeam-deque v0.8.5
       >    Compiling syn v2.0.68
       >     Checking rayon v1.10.0
       >     Checking nix v0.26.4
       >     Checking fs_at v0.1.10
       >     Checking terminal_size v0.3.0
       >     Checking clap_builder v4.5.8
       >     Checking remove_dir_all v0.8.2
       >     Checking cp_rayon v0.0.0 (/build/source/comparisons/cp_rayon)
       >     Checking rm_rayon v0.0.0 (/build/source/comparisons/rm_rayon)
       >     Checking rm_remove_dir_all v0.0.0 (/build/source/comparisons/rm_remove_dir_all)
       >    Compiling futures-macro v0.3.30
       >    Compiling typed-builder-macro v0.18.2
       >    Compiling thiserror-impl v1.0.61
       >    Compiling clap_derive v4.5.8
       >     Checking futures-util v0.3.30
       >     Checking typed-builder v0.18.2
       >     Checking fuc_engine v2.2.0 (/build/source/fuc_engine)
       >     Checking clap v4.5.8
       >     Checking cpz v2.2.0 (/build/source/cpz)
       >     Checking rmz v2.2.0 (/build/source/rmz)
       >     Checking futures-executor v0.3.30
       >     Checking futures v0.3.30
       >     Checking rm_og_crappy v0.0.0 (/build/source/comparisons/rm_og_crappy)
       >     Finished `dev` profile [unoptimized + debuginfo] target(s) in 17.78s
       > test clippy ... ok
       >
       > failures:
       >
       > ---- fmt stdout ----
       > thread 'fmt' panicked at /build/fuc-2.2.0-vendor/supercilex-tests-0.4.6/src/lib.rs:29:18:
       > called `Result::unwrap()` on an `Err` value: ExitStatusError(unix_wait_status(256))
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     fmt
       >
       > test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 17.89s
       >
       > error: test failed, to rerun pass `--test api`
       For full logs, run 'nix log /nix/store/hx6ha2djajpnwy828lv443p0pjhk0w8l-fuc-2.2.0.drv'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`

### Notify maintainers

@dit7ya
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380520

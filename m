From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: add shell completions
Date: Fri, 04 Jul 2025 05:14:10 +0000
Message-ID: <422150.c3034563091@nixpkgs.nixlore.dev>
In-Reply-To: <422150@nixpkgs.nixlore.dev>
References: <422150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422150#issuecomment-3034563091
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422150`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16065335420

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 7 packages built:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped
- perses
- perses.cue
- turbo
- turbo-unwrapped

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- gitbutler

  :white_check_mark: 4 packages built:

- perses
- perses.cue
- turbo
- turbo-unwrapped

---

Error logs: `aarch64-linux`

gitbutler
<pre>1 | use std::collections::BTreeMap;
  |     ^^^^^^^^^^^^^^^^^^^^^^^^^^
  |
  = note: `#[warn(unused_imports)]` on by default

warning: `gitbutler-tauri` (lib) generated 1 warning (run `cargo fix --lib -p gitbutler-tauri` to apply 1 suggestion)
warning: unused import: `env`
  --> crates/gitbutler-tauri/src/main.rs:18:38
   |
18 |     askpass, commands, config, diff, env, forge, github, logs, menu, modes, open, projects,
   |                                      ^^^
   |
   = note: `#[warn(unused_imports)]` on by default

warning: `gitbutler-tauri` (bin "gitbutler-tauri") generated 1 warning (run `cargo fix --bin "gitbutler-tauri"` to apply 1 suggestion)
error: could not compile `gitbutler-tauri` (bin "gitbutler-tauri"); 1 warning emitted

Caused by:
  process didn't exit successfully: `rustc --crate-name gitbutler_tauri --edition=2021 crates/gitbutler-tauri/src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=s -C lto -C codegen-units=1 -C debuginfo=2 '--deny=clippy::perf' '--deny=clippy::correctness' '--deny=clippy::all' --cfg 'feature="custom-protocol"' --cfg 'feature="default"' --cfg 'feature="devtools"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("custom-protocol", "default", "devtools", "error-context", "windows"))' -C metadata=e9bbc1925fef752a -C extra-filename=-339b4aa3be514699 --out-dir /build/source/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/290idwd3a9c2lyi5mzixyn5qrxmzihzn-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern anyhow=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libanyhow-895a56b44af1cdd5.rlib --extern but_core=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_core-6f06f391bb21f135.rlib --extern but_hunk_dependency=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_hunk_dependency-8e27842e4bf9f807.rlib --extern but_settings=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_settings-3c375e7a98a8b38e.rlib --extern but_workspace=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_workspace-1d6253e939af6b02.rlib --extern console_subscriber=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libconsole_subscriber-ea4d0e5d3fbcb8f5.rlib --extern dirs=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libdirs-3d1f6a15ee4c58e8.rlib --extern git2=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgit2-366ea566b45067c4.rlib --extern gitbutler_branch=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_branch-d8532a48a1987ddb.rlib --extern gitbutler_branch_actions=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_branch_actions-88228d364d1f65d8.rlib --extern gitbutler_command_context=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_command_context-8406c6c264ec2274.rlib --extern gitbutler_config=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_config-6345a5e5072b999e.rlib --extern gitbutler_diff=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_diff-f247872d26019603.rlib --extern gitbutler_edit_mode=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_edit_mode-e5ebce7795500e24.rlib --extern gitbutler_error=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_error-6d5d5204978d87e6.rlib --extern gitbutler_feedback=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_feedback-f840b4222ac59410.rlib --extern gitbutler_forge=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_forge-2daaa66560360807.rlib --extern gitbutler_id=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_id-c3ebea17e13590f5.rlib --extern gitbutler_operating_modes=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_operating_modes-a39bfd5ae48d1839.rlib --extern gitbutler_oplog=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_oplog-cc9335c5443e05ac.rlib --extern gitbutler_oxidize=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_oxidize-173634fefe41df0a.rlib --extern gitbutler_project=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_project-d16b0e55c2f55e3f.rlib --extern gitbutler_reference=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_reference-0d9a8aa30e067712.rlib --extern gitbutler_repo=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_repo-51932af51e3983dc.rlib --extern gitbutler_repo_actions=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_repo_actions-dad3e3f761888849.rlib --extern gitbutler_secret=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_secret-cc42cdb949251a72.rlib --extern gitbutler_stack=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_stack-cdb0151bbfedf8b5.rlib --extern gitbutler_sync=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_sync-f68b4522b7190892.rlib --extern gitbutler_tauri=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_tauri.rlib --extern gitbutler_user=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_user-abfa7bd0807d0946.rlib --extern gitbutler_watcher=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_watcher-08bca6a82c873e90.rlib --extern gix=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgix-fc4e11a6c0fc718d.rlib --extern log=/build/source/target/aarch64-unknown-linux-gnu/release/deps/liblog-9990ae2a3e9a9888.rlib --extern open=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libopen-fc81e771d21d7b51.rlib --extern parking_lot=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libparking_lot-2fd2be268f13e8c1.rlib --extern reqwest=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libreqwest-812d9074a7e65cf3.rlib --extern serde=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde-8081d8d2e0df08b9.rlib --extern serde_json=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde_json-e08a23a16c1152c5.rlib --extern tauri=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri-dcb3efcf1c19e669.rlib --extern tauri_plugin_clipboard_manager=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_clipboard_manager-4f5103bcd6e12813.rlib --extern tauri_plugin_dialog=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_dialog-642032c81122f73c.rlib --extern tauri_plugin_fs=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_fs-2d72aba51887931a.rlib --extern tauri_plugin_http=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_http-05e31f150dd2fc4a.rlib --extern tauri_plugin_log=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_log-f92c39243bcbe7ef.rlib --extern tauri_plugin_os=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_os-0018affdf199a4f1.rlib --extern tauri_plugin_process=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_process-d4d5bd5d68085c5f.rlib --extern tauri_plugin_shell=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_shell-7983570c8a578a72.rlib --extern tauri_plugin_single_instance=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_single_instance-b653de9eb7200135.rlib --extern tauri_plugin_store=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_store-1033a9eaecf96dbf.rlib --extern tauri_plugin_updater=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_updater-8879a79507859c35.rlib --extern tauri_plugin_window_state=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_window_state-b5f719b80e32a6d1.rlib --extern tokio=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtokio-2e24c1eddea774e4.rlib --extern tracing=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing-ab87101797c78a1c.rlib --extern tracing_appender=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing_appender-8f747a6a04a5a101.rlib --extern tracing_forest=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing_forest-53b7c6a13e71930a.rlib --extern tracing_subscriber=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing_subscriber-911523d5c0480423.rlib --extern url=/build/source/target/aarch64-unknown-linux-gnu/release/deps/liburl-06f4b70208b24b66.rlib --cfg tokio_unstable -L native=/nix/store/7hq38zsx0b95rv2m4xgx68bgqf9ln40h-libgit2-1.9.1-lib/lib -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/libssh2-sys-484c79b2ac50f750/out/build -L native=/nix/store/4naij40hybv9hdsfvvf2b8h437w67bb1-zlib-1.3.1/lib -L native=/nix/store/62q1diax2vlil01yjhmlk92pqsczxshh-openssl-3.4.1/lib -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/curl-sys-0ee8739ab596d7b9/out/build -L native=/nix/store/zg31apqlkbrymhqb4x70wabynb5877s2-bzip2-1.0.8/lib -L native=/nix/store/85jqlhs18ndlwp2l99aisy5kjhsgza9k-xz-5.8.1/lib -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/zstd-sys-0a0fb1c71044bc23/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/ring-c9136f23af558680/out -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/jwqg994di9xi6a4xbb1ilii01hbl29d2-at-spi2-core-2.56.2/lib -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/mgi702jf1naxxl7wbqrjwi6jhwmv5xj5-cairo-1.18.2/lib -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/mgi702jf1naxxl7wbqrjwi6jhwmv5xj5-cairo-1.18.2/lib -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/bc9k4dydissgkiynwi523yjpflxybyf5-gdk-pixbuf-2.42.12/lib -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/bc9k4dydissgkiynwi523yjpflxybyf5-gdk-pixbuf-2.42.12/lib -L native=/nix/store/mgi702jf1naxxl7wbqrjwi6jhwmv5xj5-cairo-1.18.2/lib -L native=/nix/store/s1qzwg93vbmb1q8c1p7hz2nm9y3r2zmv-pango-1.56.3/lib -L native=/nix/store/0yqgdwhxr4rqhxl70n607k35l1f6zilb-harfbuzz-10.2.0/lib -L native=/nix/store/9xss7wp6z5xql45qlmsmwghdj52k6yy9-gtk+3-3.24.49/lib -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/s1qzwg93vbmb1q8c1p7hz2nm9y3r2zmv-pango-1.56.3/lib -L native=/nix/store/0yqgdwhxr4rqhxl70n607k35l1f6zilb-harfbuzz-10.2.0/lib -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/bc9k4dydissgkiynwi523yjpflxybyf5-gdk-pixbuf-2.42.12/lib -L native=/nix/store/mgi702jf1naxxl7wbqrjwi6jhwmv5xj5-cairo-1.18.2/lib -L native=/nix/store/s1qzwg93vbmb1q8c1p7hz2nm9y3r2zmv-pango-1.56.3/lib -L native=/nix/store/0yqgdwhxr4rqhxl70n607k35l1f6zilb-harfbuzz-10.2.0/lib -L native=/nix/store/9xss7wp6z5xql45qlmsmwghdj52k6yy9-gtk+3-3.24.49/lib -L native=/nix/store/jwqg994di9xi6a4xbb1ilii01hbl29d2-at-spi2-core-2.56.2/lib -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/bc9k4dydissgkiynwi523yjpflxybyf5-gdk-pixbuf-2.42.12/lib -L native=/nix/store/mgi702jf1naxxl7wbqrjwi6jhwmv5xj5-cairo-1.18.2/lib -L native=/nix/store/s1qzwg93vbmb1q8c1p7hz2nm9y3r2zmv-pango-1.56.3/lib -L native=/nix/store/0yqgdwhxr4rqhxl70n607k35l1f6zilb-harfbuzz-10.2.0/lib -L native=/nix/store/9xss7wp6z5xql45qlmsmwghdj52k6yy9-gtk+3-3.24.49/lib -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/7zzk3p9j7f79sp2ipjdv1hszx96b2lvy-webkitgtk-2.48.3+abi=4.1/lib -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/6ibhzqnb9fxwa9pxcasdql1vdl5rlcsp-libsoup-3.6.5/lib -L native=/nix/store/vxai75zadslgmzfd766gnv3wdmn8sypf-glib-2.84.2/lib -L native=/nix/store/bc9k4dydissgkiynwi523yjpflxybyf5-gdk-pixbuf-2.42.12/lib -L native=/nix/store/mgi702jf1naxxl7wbqrjwi6jhwmv5xj5-cairo-1.18.2/lib -L native=/nix/store/s1qzwg93vbmb1q8c1p7hz2nm9y3r2zmv-pango-1.56.3/lib -L native=/nix/store/0yqgdwhxr4rqhxl70n607k35l1f6zilb-harfbuzz-10.2.0/lib -L native=/nix/store/7zzk3p9j7f79sp2ipjdv1hszx96b2lvy-webkitgtk-2.48.3+abi=4.1/lib -L native=/nix/store/9xss7wp6z5xql45qlmsmwghdj52k6yy9-gtk+3-3.24.49/lib -L native=/nix/store/jwqg994di9xi6a4xbb1ilii01hbl29d2-at-spi2-core-2.56.2/lib -L native=/nix/store/6ibhzqnb9fxwa9pxcasdql1vdl5rlcsp-libsoup-3.6.5/lib --cfg desktop --check-cfg 'cfg(desktop)' --check-cfg 'cfg(mobile)' --check-cfg 'cfg(dev)'` (signal: 9, SIGKILL: kill)
       Error failed to build app:</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped
- perses
- perses.cue
- turbo
- turbo-unwrapped

---

Error logs: `x86_64-darwin`

turbo-unwrapped
<pre>   Compiling human-panic v1.2.3
   Compiling svix-ksuid v0.7.0
   Compiling turborepo-auth v0.1.0 (/private/tmp/nix-build-turbo-unwrapped-2.5.4.drv-0/source/crates/turborepo-auth)
error: failed to run custom build command for `turborepo-lib v0.1.0 (/private/tmp/nix-build-turbo-unwrapped-2.5.4.drv-0/source/crates/turborepo-lib)`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-turbo-unwrapped-2.5.4.drv-0/source/target/release/build/turborepo-lib-369e4a44a55fcfc1/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=./src/daemon/proto/turbod.proto
  cargo:rerun-if-changed=./src/daemon/proto

  --- stderr
  *** Uncaught exception ***
  kj/filesystem-disk-unix.c++:797: failed: openat(fd, path, O_DIRECTORY): Operation not permitted; path = usr/local/include
  stack: 10d7ff461 10d7ff266 10d7ffab1 10d45f060 10d4609ff 10d460941 10d7d4bbd

  thread 'main' panicked at crates/turborepo-lib/build.rs:27:23:
  schema compiler command: Error { kind: Failed, extra: "Error while trying to execute `capnp compile`: Premature end of file." }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped
- perses
- perses.cue
- turbo
- turbo-unwrapped

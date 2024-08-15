From: "aviac" <aviac@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: 0.13.0 -> 0.18.2
Date: Thu, 15 Aug 2024 12:52:54 +0000
Message-ID: <334854.patch.ffa38763a06d@nixpkgs.nixlore.dev>
In-Reply-To: <334854@nixpkgs.nixlore.dev>
References: <334854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334854/commits/ffa38763a06d1582bab22404b9f76616552ccac6
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...me_series-utils-patch-out-doctests-w.patch |  31 --
 pkgs/by-name/re/rerun/package.nix             |  40 +-
 pkgs/by-name/re/rerun/rust-version.patch      | 436 ++++++++++++++++++
 pkgs/by-name/re/rerun/tests.patch             |  16 +
 .../python-modules/rerun-sdk/default.nix      |  15 +-
 5 files changed, 481 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/re/rerun/0001-re_space_view_time_series-utils-patch-out-doctests-w.patch
 create mode 100644 pkgs/by-name/re/rerun/rust-version.patch
 create mode 100644 pkgs/by-name/re/rerun/tests.patch

diff --git a/pkgs/by-name/re/rerun/0001-re_space_view_time_series-utils-patch-out-doctests-w.patch b/pkgs/by-name/re/rerun/0001-re_space_view_time_series-utils-patch-out-doctests-w.patch
deleted file mode 100644
index d43ae339641e..000000000000
--- a/pkgs/by-name/re/rerun/0001-re_space_view_time_series-utils-patch-out-doctests-w.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From f6c5dde13a39bd149d892162e2ef72267f4c4a57 Mon Sep 17 00:00:00 2001
-From: Someone Serge <sergei.kozlukov@aalto.fi>
-Date: Thu, 15 Feb 2024 18:05:16 +0000
-Subject: [PATCH] re_space_view_time_series: utils: patch out doctests w
- unstable features
-
----
- crates/re_space_view_time_series/src/util.rs | 7 +------
- 1 file changed, 1 insertion(+), 6 deletions(-)
-
-diff --git a/crates/re_space_view_time_series/src/util.rs b/crates/re_space_view_time_series/src/util.rs
-index 83ce5362f..59d3b9734 100644
---- a/crates/re_space_view_time_series/src/util.rs
-+++ b/crates/re_space_view_time_series/src/util.rs
-@@ -288,12 +288,7 @@ fn add_series_runs(
- /// is finite `x == x.next_up().next_down()` also holds.
- ///
- /// ```rust
--/// #![feature(float_next_up_down)]
--/// // f64::EPSILON is the difference between 1.0 and the next number up.
--/// assert_eq!(1.0f64.next_up(), 1.0 + f64::EPSILON);
--/// // But not for most numbers.
--/// assert!(0.1f64.next_up() < 0.1 + f64::EPSILON);
--/// assert_eq!(9007199254740992f64.next_up(), 9007199254740994.0);
-+/// // PATCHED OUT THE UNSTABLE float_next_up_down
- /// ```
- ///
- /// [`NEG_INFINITY`]: f64::NEG_INFINITY
--- 
-2.43.0
-
diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 4d9c8da8041c..84324b4bb084 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -22,28 +22,24 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rerun";
-  version = "0.13.0";
-
+  version = "0.18.2";
   src = fetchFromGitHub {
     owner = "rerun-io";
     repo = "rerun";
     rev = version;
-    hash = "sha256-HgzzuvCpzKgWC8it0PSq62hBjjqpdgYtQQ50SNbr3do=";
+    sha256 = "sha256-mQjjgRKNFSts34Lphfje9H1BLY9nybCrJ2V09nMzVDM=";
   };
-  patches = [
-    # Disables a doctest that depends on a nightly feature
-    ./0001-re_space_view_time_series-utils-patch-out-doctests-w.patch
-
 
-    # "Fix cell size test now that the overhead has shrunk"
-    # https://github.com/rerun-io/rerun/pull/5917
-    (fetchpatch {
-      url = "https://github.com/rerun-io/rerun/commit/933fc5cc1f3ee262a78bd4647257295747671152.patch";
-      hash = "sha256-jCeGfzKt0oYqIea+7bA2V/U9VIjhVvfQzLRrYG4jaHY=";
-    })
-  ];
+  cargoHash = "sha256-ZyjRe4M6RabSKhKCLa1ed1fsF6dkUt2a1c8C/1E48+M=";
+  # the crate uses an old rust version (currently 1.76)
+  # nixpkgs only works with the latest rust (currently 1.80)
+  # so we patch this
+  cargoPatches = [ ./rust-version.patch ];
 
-  cargoHash = "sha256-qvnkOlcjADV4b+JfFAy9yNaZGaf0ZO7hh9HBg5XmPi0=";
+  cargoBuildFlags = [ "--package rerun-cli" ];
+  cargoTestFlags = [ "--package rerun-cli" ];
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "native_viewer" ];
 
   nativeBuildInputs = [
     (lib.getBin binaryen) # wasm-opt
@@ -105,13 +101,8 @@ rustPlatform.buildRustPackage rec {
 
   postPhases = lib.optionals stdenv.hostPlatform.isLinux [ "addDlopenRunpathsPhase" ];
 
-  cargoTestFlags = [
-    "-p"
-    "rerun"
-    "--workspace"
-    "--exclude=crates/rerun/src/lib.rs"
-  ];
-
+  # The path in `build.rs` is wrong for some reason, so we patch it to make the passthru tests work
+  patches = [ ./tests.patch ];
   passthru.tests = {
     inherit (python3Packages) rerun-sdk;
   };
@@ -124,7 +115,10 @@ rustPlatform.buildRustPackage rec {
       asl20
       mit
     ];
-    maintainers = with maintainers; [ SomeoneSerge ];
+    maintainers = with maintainers; [
+      SomeoneSerge
+      robwalt
+    ];
     mainProgram = "rerun";
   };
 }
diff --git a/pkgs/by-name/re/rerun/rust-version.patch b/pkgs/by-name/re/rerun/rust-version.patch
new file mode 100644
index 000000000000..c7147c0081fa
--- /dev/null
+++ b/pkgs/by-name/re/rerun/rust-version.patch
@@ -0,0 +1,436 @@
+ BUILD.md                                                        | 4 ++--
+ CHANGELOG.md                                                    | 4 ++--
+ Cargo.toml                                                      | 2 +-
+ clippy.toml                                                     | 2 +-
+ crates/build/re_build_info/src/build_info.rs                    | 2 +-
+ crates/viewer/re_viewer/data/quick_start_guides/rust_connect.md | 2 +-
+ crates/viewer/re_viewer/data/quick_start_guides/rust_spawn.md   | 2 +-
+ docs/content/getting-started/installing-viewer.md               | 2 +-
+ docs/content/getting-started/quick-start/rust.md                | 2 +-
+ examples/rust/clock/Cargo.toml                                  | 2 +-
+ examples/rust/custom_data_loader/Cargo.toml                     | 2 +-
+ examples/rust/custom_space_view/Cargo.toml                      | 2 +-
+ examples/rust/custom_store_subscriber/Cargo.toml                | 2 +-
+ examples/rust/dna/Cargo.toml                                    | 2 +-
+ examples/rust/extend_viewer_ui/Cargo.toml                       | 2 +-
+ examples/rust/external_data_loader/Cargo.toml                   | 2 +-
+ examples/rust/incremental_logging/Cargo.toml                    | 2 +-
+ examples/rust/log_file/Cargo.toml                               | 2 +-
+ examples/rust/minimal/Cargo.toml                                | 2 +-
+ examples/rust/minimal_options/Cargo.toml                        | 2 +-
+ examples/rust/minimal_serve/Cargo.toml                          | 2 +-
+ examples/rust/objectron/Cargo.toml                              | 2 +-
+ examples/rust/raw_mesh/Cargo.toml                               | 2 +-
+ examples/rust/shared_recording/Cargo.toml                       | 2 +-
+ examples/rust/spawn_viewer/Cargo.toml                           | 2 +-
+ examples/rust/stdio/Cargo.toml                                  | 2 +-
+ examples/rust/template/Cargo.toml                               | 2 +-
+ rust-toolchain                                                  | 2 +-
+ scripts/clippy_wasm/clippy.toml                                 | 2 +-
+ scripts/lint.py                                                 | 2 +-
+ 30 files changed, 32 insertions(+), 32 deletions(-)
+
+diff --git a/BUILD.md b/BUILD.md
+index c0bc6e074..a74f86967 100644
+--- a/BUILD.md
++++ b/BUILD.md
+@@ -23,12 +23,12 @@ cd rerun
+ 
+ Now install the `pixi` package manager: <https://github.com/prefix-dev/pixi?tab=readme-ov-file#installation>
+ 
+-Make sure `cargo --version` prints `1.76.0` once you are done.
++Make sure `cargo --version` prints `1.80.0` once you are done.
+ 
+ If you are using an Apple-silicon Mac (M1, M2), make sure `rustc -vV` outputs `host: aarch64-apple-darwin`. If not, this should fix it:
+ 
+ ```sh
+-rustup set default-host aarch64-apple-darwin && rustup install 1.76.0
++rustup set default-host aarch64-apple-darwin && rustup install 1.80.0
+ ```
+ 
+ ## Building and running the Viewer
+diff --git a/CHANGELOG.md b/CHANGELOG.md
+index 7efd062ea..82da0d411 100644
+--- a/CHANGELOG.md
++++ b/CHANGELOG.md
+@@ -672,7 +672,7 @@ As always there's a lot going on under the hood:
+ - New data APIs 6: cached archetype queries [#5673](https://github.com/rerun-io/rerun/pull/5673)
+ - Remove justfile & fully replace remaining commands with Pixi [#5892](https://github.com/rerun-io/rerun/pull/5892)
+ - Replace requirements-docs.txt with a Python doc Pixi environment [#5909](https://github.com/rerun-io/rerun/pull/5909)
+-- Update to Rust 1.76 [#5908](https://github.com/rerun-io/rerun/pull/5908)
++- Update to Rust 1.80 [#5908](https://github.com/rerun-io/rerun/pull/5908)
+ - Remove all dev/ci requirements.txt and fully replace with Pixi [#5939](https://github.com/rerun-io/rerun/pull/5939)
+ - Markdown linter [#6181](https://github.com/rerun-io/rerun/pull/6181)
+ 
+@@ -1337,7 +1337,7 @@ Check out our [migration guide](https://www.rerun.io/docs/reference/migration/mi
+ 
+ #### 📦 Dependencies
+ - Update egui and wgpu [#4111](https://github.com/rerun-io/rerun/pull/4111)
+-- Update Rust to 1.76.0 [#4390](https://github.com/rerun-io/rerun/pull/4390)
++- Update Rust to 1.80.0 [#4390](https://github.com/rerun-io/rerun/pull/4390)
+ 
+ #### 🤷 Other
+ #### 🤷 Other
+diff --git a/Cargo.toml b/Cargo.toml
+index 48ab565a3..a479a5394 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -24,7 +24,7 @@ homepage = "https://rerun.io"
+ include = ["../../LICENSE-APACHE", "../../LICENSE-MIT", "**/*.rs", "Cargo.toml"]
+ license = "MIT OR Apache-2.0"
+ repository = "https://github.com/rerun-io/rerun"
+-rust-version = "1.76"
++rust-version = "1.80"
+ version = "0.18.2"
+ 
+ [workspace.dependencies]
+diff --git a/clippy.toml b/clippy.toml
+index 70ff980b8..f3d9d04b4 100644
+--- a/clippy.toml
++++ b/clippy.toml
+@@ -3,7 +3,7 @@
+ # -----------------------------------------------------------------------------
+ # Section identical to the main scripts/clippy_wasm/clippy.toml:
+ 
+-msrv = "1.76"
++msrv = "1.80"
+ 
+ allow-unwrap-in-tests = true
+ 
+diff --git a/crates/build/re_build_info/src/build_info.rs b/crates/build/re_build_info/src/build_info.rs
+index 55abb7290..6efb10e3b 100644
+--- a/crates/build/re_build_info/src/build_info.rs
++++ b/crates/build/re_build_info/src/build_info.rs
+@@ -153,7 +153,7 @@ fn crate_version_from_build_info_string() {
+             patch: 0,
+             meta: Some(crate::crate_version::Meta::DevAlpha(7)),
+         },
+-        rustc_version: "1.76.0 (d5c2e9c34 2023-09-13)",
++        rustc_version: "1.80.0 (d5c2e9c34 2023-09-13)",
+         llvm_version: "16.0.5",
+         git_hash: "",
+         git_branch: "",
+diff --git a/crates/viewer/re_viewer/data/quick_start_guides/rust_connect.md b/crates/viewer/re_viewer/data/quick_start_guides/rust_connect.md
+index 1130ccd7e..c5b748b77 100644
+--- a/crates/viewer/re_viewer/data/quick_start_guides/rust_connect.md
++++ b/crates/viewer/re_viewer/data/quick_start_guides/rust_connect.md
+@@ -10,7 +10,7 @@ Let's try it out in a brand-new Rust project:
+ cargo init cube && cd cube && cargo add rerun --features native_viewer
+ ```
+ 
+-Note that the Rerun SDK requires a working installation of Rust 1.76+.
++Note that the Rerun SDK requires a working installation of Rust 1.80+.
+ 
+ ## Logging your own data
+ 
+diff --git a/crates/viewer/re_viewer/data/quick_start_guides/rust_spawn.md b/crates/viewer/re_viewer/data/quick_start_guides/rust_spawn.md
+index fc9cfc1c6..cde772f1a 100644
+--- a/crates/viewer/re_viewer/data/quick_start_guides/rust_spawn.md
++++ b/crates/viewer/re_viewer/data/quick_start_guides/rust_spawn.md
+@@ -10,7 +10,7 @@ Let's try it out in a brand-new Rust project:
+ cargo init cube && cd cube && cargo add rerun
+ ```
+ 
+-Note that the Rerun SDK requires a working installation of Rust 1.76+.
++Note that the Rerun SDK requires a working installation of Rust 1.80+.
+ 
+ ## Logging your own data
+ 
+diff --git a/docs/content/getting-started/installing-viewer.md b/docs/content/getting-started/installing-viewer.md
+index 8327753b2..55ebc55e8 100644
+--- a/docs/content/getting-started/installing-viewer.md
++++ b/docs/content/getting-started/installing-viewer.md
+@@ -40,7 +40,7 @@ There are many ways to install the viewer. Please pick whatever works best for y
+ -   Download `rerun-cli` for your platform from the [GitHub Release artifacts](https://github.com/rerun-io/rerun/releases/latest/).
+ -   Via Cargo
+     -   `cargo binstall rerun-cli` - download binaries via [`cargo binstall`](https://github.com/cargo-bins/cargo-binstall)
+-    -   `cargo install rerun-cli --locked` - build it from source (this requires Rust 1.76+)
++    -   `cargo install rerun-cli --locked` - build it from source (this requires Rust 1.80+)
+ -   Together with the Rerun [Python SDK](./quick-start/python.md):
+     -   `pip3 install rerun-sdk` - download it via pip
+     -   `conda install -c conda-forge rerun-sdk` - download via Conda
+diff --git a/docs/content/getting-started/quick-start/rust.md b/docs/content/getting-started/quick-start/rust.md
+index 45d1beb1a..c79bc34db 100644
+--- a/docs/content/getting-started/quick-start/rust.md
++++ b/docs/content/getting-started/quick-start/rust.md
+@@ -5,7 +5,7 @@ order: 3
+ 
+ ## Setup
+ 
+-The Rerun SDK for Rust requires a working installation of Rust 1.76+.
++The Rerun SDK for Rust requires a working installation of Rust 1.80+.
+ 
+ After you have [installed the viewer](../installing-viewer.md#installing-the-viewer) you can simply add [the Rerun crate](https://crates.io/crates/rerun) to your project with `cargo add rerun`.
+ 
+diff --git a/examples/rust/clock/Cargo.toml b/examples/rust/clock/Cargo.toml
+index ba2999675..7c038ebc4 100644
+--- a/examples/rust/clock/Cargo.toml
++++ b/examples/rust/clock/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "clock"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/custom_data_loader/Cargo.toml b/examples/rust/custom_data_loader/Cargo.toml
+index e5df4cf66..37cbe80cb 100644
+--- a/examples/rust/custom_data_loader/Cargo.toml
++++ b/examples/rust/custom_data_loader/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "custom_data_loader"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/custom_space_view/Cargo.toml b/examples/rust/custom_space_view/Cargo.toml
+index ae1babd40..5c012cf7c 100644
+--- a/examples/rust/custom_space_view/Cargo.toml
++++ b/examples/rust/custom_space_view/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "custom_space_view"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/custom_store_subscriber/Cargo.toml b/examples/rust/custom_store_subscriber/Cargo.toml
+index 627f21d7b..52d8d923e 100644
+--- a/examples/rust/custom_store_subscriber/Cargo.toml
++++ b/examples/rust/custom_store_subscriber/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "custom_store_subscriber"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/dna/Cargo.toml b/examples/rust/dna/Cargo.toml
+index 57909e2fe..f5332a40c 100644
+--- a/examples/rust/dna/Cargo.toml
++++ b/examples/rust/dna/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "dna"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/extend_viewer_ui/Cargo.toml b/examples/rust/extend_viewer_ui/Cargo.toml
+index 0a753fe36..e2442a638 100644
+--- a/examples/rust/extend_viewer_ui/Cargo.toml
++++ b/examples/rust/extend_viewer_ui/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "extend_viewer_ui"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/external_data_loader/Cargo.toml b/examples/rust/external_data_loader/Cargo.toml
+index a57a27743..7ee67583d 100644
+--- a/examples/rust/external_data_loader/Cargo.toml
++++ b/examples/rust/external_data_loader/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "rerun-loader-rust-file"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/incremental_logging/Cargo.toml b/examples/rust/incremental_logging/Cargo.toml
+index c7cfe3965..2bc68c06c 100644
+--- a/examples/rust/incremental_logging/Cargo.toml
++++ b/examples/rust/incremental_logging/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "incremental_logging"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/log_file/Cargo.toml b/examples/rust/log_file/Cargo.toml
+index 4f3b5a220..b78f3a49b 100644
+--- a/examples/rust/log_file/Cargo.toml
++++ b/examples/rust/log_file/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "log_file"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/minimal/Cargo.toml b/examples/rust/minimal/Cargo.toml
+index 77588cfb0..f5bc05637 100644
+--- a/examples/rust/minimal/Cargo.toml
++++ b/examples/rust/minimal/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "minimal"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/minimal_options/Cargo.toml b/examples/rust/minimal_options/Cargo.toml
+index 2f34f4890..6c9afe8c8 100644
+--- a/examples/rust/minimal_options/Cargo.toml
++++ b/examples/rust/minimal_options/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "minimal_options"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/minimal_serve/Cargo.toml b/examples/rust/minimal_serve/Cargo.toml
+index d2efcb718..7ca9ca96a 100644
+--- a/examples/rust/minimal_serve/Cargo.toml
++++ b/examples/rust/minimal_serve/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "minimal_serve"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/objectron/Cargo.toml b/examples/rust/objectron/Cargo.toml
+index 25d732cde..bf1029d56 100644
+--- a/examples/rust/objectron/Cargo.toml
++++ b/examples/rust/objectron/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "objectron"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/raw_mesh/Cargo.toml b/examples/rust/raw_mesh/Cargo.toml
+index a41df4804..a3d3b7081 100644
+--- a/examples/rust/raw_mesh/Cargo.toml
++++ b/examples/rust/raw_mesh/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "raw_mesh"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/shared_recording/Cargo.toml b/examples/rust/shared_recording/Cargo.toml
+index ded88fbfb..a238033d3 100644
+--- a/examples/rust/shared_recording/Cargo.toml
++++ b/examples/rust/shared_recording/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "shared_recording"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/spawn_viewer/Cargo.toml b/examples/rust/spawn_viewer/Cargo.toml
+index 8a73efc91..7495735d8 100644
+--- a/examples/rust/spawn_viewer/Cargo.toml
++++ b/examples/rust/spawn_viewer/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "spawn_viewer"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/stdio/Cargo.toml b/examples/rust/stdio/Cargo.toml
+index f55cea217..78493677e 100644
+--- a/examples/rust/stdio/Cargo.toml
++++ b/examples/rust/stdio/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "stdio"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/examples/rust/template/Cargo.toml b/examples/rust/template/Cargo.toml
+index 6e1ebafe4..eda133daa 100644
+--- a/examples/rust/template/Cargo.toml
++++ b/examples/rust/template/Cargo.toml
+@@ -2,7 +2,7 @@
+ name = "template"
+ version = "0.18.2"
+ edition = "2021"
+-rust-version = "1.76"
++rust-version = "1.80"
+ license = "MIT OR Apache-2.0"
+ publish = false
+ 
+diff --git a/rust-toolchain b/rust-toolchain
+index 871f56248..38e5e90f3 100644
+--- a/rust-toolchain
++++ b/rust-toolchain
+@@ -5,6 +5,6 @@
+ # to the user in the error, instead of "error: invalid channel name '[toolchain]'".
+ 
+ [toolchain]
+-channel = "1.76.0"
++channel = "1.80.0"
+ components = ["rustfmt", "clippy"]
+ targets = ["wasm32-unknown-unknown"]
+diff --git a/scripts/clippy_wasm/clippy.toml b/scripts/clippy_wasm/clippy.toml
+index 75729af1e..627a3650e 100644
+--- a/scripts/clippy_wasm/clippy.toml
++++ b/scripts/clippy_wasm/clippy.toml
+@@ -6,7 +6,7 @@
+ # -----------------------------------------------------------------------------
+ # Section identical to the main clippy.toml:
+ 
+-msrv = "1.76"
++msrv = "1.80"
+ 
+ allow-unwrap-in-tests = true
+ 
+diff --git a/scripts/lint.py b/scripts/lint.py
+index 695d12b6b..32a2c41e1 100755
+--- a/scripts/lint.py
++++ b/scripts/lint.py
+@@ -599,7 +599,7 @@ def test_lint_workspace_deps() -> None:
+         name = "clock"
+         version = "0.6.0-alpha.0"
+         edition = "2021"
+-        rust-version = "1.76"
++        rust-version = "1.80"
+         license = "MIT OR Apache-2.0"
+         publish = false
+ 
diff --git a/pkgs/by-name/re/rerun/tests.patch b/pkgs/by-name/re/rerun/tests.patch
new file mode 100644
index 000000000000..69a5ad5399b7
--- /dev/null
+++ b/pkgs/by-name/re/rerun/tests.patch
@@ -0,0 +1,16 @@
+ rerun_py/build.rs | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/rerun_py/build.rs b/rerun_py/build.rs
+index 3d292c55b..28e54f06b 100644
+--- a/rerun_py/build.rs
++++ b/rerun_py/build.rs
+@@ -17,7 +17,7 @@ fn main() {
+         #[cfg(not(target_os = "windows"))]
+         let rerun_bin = std::env::current_dir()
+             .expect("std::env::current_dir() failed")
+-            .join("rerun_sdk/rerun_cli/rerun");
++            .join("rerun_sdk/rerun");
+ 
+         if !rerun_bin.exists() {
+             eprintln!("ERROR: Expected to find `rerun` at `{rerun_bin:?}`.");
diff --git a/pkgs/development/python-modules/rerun-sdk/default.nix b/pkgs/development/python-modules/rerun-sdk/default.nix
index 4c8ac5c3933f..add95c23c9a1 100644
--- a/pkgs/development/python-modules/rerun-sdk/default.nix
+++ b/pkgs/development/python-modules/rerun-sdk/default.nix
@@ -14,19 +14,26 @@
   pytestCheckHook,
   python,
   libiconv,
+  semver,
+  opencv4,
 }:
 
 buildPythonPackage {
   pname = "rerun-sdk";
-  inherit (rerun) version;
   pyproject = true;
 
-  inherit (rerun) src;
-  inherit (rerun) cargoDeps;
+  inherit (rerun)
+    src
+    version
+    cargoDeps
+    cargoPatches
+    patches
+    ;
 
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
+    rerun
   ];
 
   buildInputs =
@@ -44,6 +51,8 @@ buildPythonPackage {
     pillow
     pyarrow
     typing-extensions
+    semver
+    opencv4
   ];
 
   buildAndTestSubdir = "rerun_py";

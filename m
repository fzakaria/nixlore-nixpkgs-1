From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: fix cross
Date: Sat, 28 Oct 2023 21:19:09 +0000
Message-ID: <264042.patch.54916b24f981@nixpkgs.nixlore.dev>
In-Reply-To: <264042@nixpkgs.nixlore.dev>
References: <264042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264042/commits/54916b24f98138e5b1b1edcf576662fc72c83687
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, `cargo` / `rustc` were run while letting `cc-rs` guess what should be the linker, the cc, etc.

In general, this works almost well, except when `cc-rs` is confused and does not.

As we already do in many places in the Rust cross compilation ecosystem, we set certain environment variables
which wraps any rustc or cargo invocation to help `cc-rs` or `cargo` understand what is the linker, etc.

We proceed to do the same here.
---
 pkgs/build-support/rust/build-rust-crate/default.nix | 5 +++++
 pkgs/build-support/rust/build-rust-crate/lib.sh      | 6 +++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index d977fb9f7c27..ea43cbcdd212 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -17,6 +17,9 @@
 }:
 
 let
+  # Rust environment variables for cross-compilation guidance
+  # for `cc-rs` and Cargo.
+  RUST_ENV = rust.envVars.setEnv;
   # Create rustc arguments to link against the given list of dependencies
   # and renames.
   #
@@ -338,6 +341,8 @@ crate_: lib.makeOverridable
         lib.optionals (crate ? extraRustcOptsForBuildRs) crate.extraRustcOptsForBuildRs
         ++ extraRustcOptsForBuildRs_
         ++ (lib.optional (edition != null) "--edition ${edition}");
+      # Required to set up properly cross-compilation with the `cc-rs` crate.
+      env = { inherit RUST_ENV; };
 
 
       configurePhase = configureCrate {
diff --git a/pkgs/build-support/rust/build-rust-crate/lib.sh b/pkgs/build-support/rust/build-rust-crate/lib.sh
index 0181ae432c85..8f7fcbe0450f 100644
--- a/pkgs/build-support/rust/build-rust-crate/lib.sh
+++ b/pkgs/build-support/rust/build-rust-crate/lib.sh
@@ -10,7 +10,7 @@ build_lib() {
   lib_src=$1
   echo_build_heading $lib_src ${libName}
 
-  noisily rustc \
+  noisily $RUST_ENV rustc \
     --crate-name $CRATE_NAME \
     $lib_src \
     --out-dir target/lib \
@@ -41,7 +41,7 @@ build_bin() {
     main_file=$2
   fi
   echo_build_heading $@
-  noisily rustc \
+  noisily $RUST_ENV rustc \
     --crate-name $crate_name_ \
     $main_file \
     --crate-type bin \
@@ -159,7 +159,7 @@ matching_cargo_toml_path() {
   # But to make it more general, we search for a matching
   # crate in all packages and use the manifest path that
   # is referenced there.
-  cargo metadata --no-deps --format-version 1 \
+  $RUST_ENV cargo metadata --no-deps --format-version 1 \
     --manifest-path "$manifest_path" \
     | jq -r '.packages[]
             | select( .name == "'$expected_crate_name'")

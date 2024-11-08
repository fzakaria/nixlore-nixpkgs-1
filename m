From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/40] cargo: add curl-sys build script override to hooks
Date: Fri, 08 Nov 2024 05:10:56 +0000
Message-ID: <354399.patch.57f3a8d54c24@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/57f3a8d54c24ee4cb295c2aedb3d5fca693bb2c6
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will force projects that use these hooks and depend on curl-sys to
link against curl which we will provide in buildInputs.

We'll no longer silently statically compile against a vendored libcurl,
and we won't need pkg-config and curl.dev in nativeBuildInputs on Linux
(unless pkg-config is used for something else).

This can perhaps also be used for some under -sys libraries too if their
build scripts only handle linking to system libraries.
---
 pkgs/build-support/rust/cargo-config-overrides.toml    | 2 ++
 pkgs/build-support/rust/hooks/cargo-build-hook.sh      | 5 +++++
 pkgs/build-support/rust/hooks/cargo-check-hook.sh      | 5 +++++
 pkgs/build-support/rust/hooks/cargo-nextest-hook.sh    | 5 +++++
 pkgs/build-support/rust/hooks/default.nix              | 5 +++--
 pkgs/development/compilers/rust/make-rust-platform.nix | 2 +-
 pkgs/os-specific/darwin/apple-sdk-11.0/default.nix     | 2 +-
 7 files changed, 22 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/build-support/rust/cargo-config-overrides.toml

diff --git a/pkgs/build-support/rust/cargo-config-overrides.toml b/pkgs/build-support/rust/cargo-config-overrides.toml
new file mode 100644
index 000000000000..b2b18a741395
--- /dev/null
+++ b/pkgs/build-support/rust/cargo-config-overrides.toml
@@ -0,0 +1,2 @@
+[target.@target@.curl]
+rustc-link-lib = ["curl"]
diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
index 749ebed8b01b..cd0d060fc7bd 100644
--- a/pkgs/build-support/rust/hooks/cargo-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
@@ -17,10 +17,15 @@ cargoBuildHook() {
         pushd "${buildAndTestSubdir}"
     fi
 
+    CONFIG_OVERRIDES_FILE=$(mktemp --tmpdir cargo-config-overrides.XXXXXXXXXX)
+    substitute "@configOverrides@" "$CONFIG_OVERRIDES_FILE" \
+        --subst-var-by "target" "@rustHostPlatformSpec@"
+
     local flagsArray=(
         "-j" "$NIX_BUILD_CORES"
         "--target" "@rustHostPlatformSpec@"
         "--offline"
+        "--config" "$CONFIG_OVERRIDES_FILE"
     )
 
     if [ "${cargoBuildType}" != "debug" ]; then
diff --git a/pkgs/build-support/rust/hooks/cargo-check-hook.sh b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
index 965e2b451447..ee6c1b09e7e3 100644
--- a/pkgs/build-support/rust/hooks/cargo-check-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
@@ -9,6 +9,10 @@ cargoCheckHook() {
         pushd "${buildAndTestSubdir}"
     fi
 
+    CONFIG_OVERRIDES_FILE=$(mktemp --tmpdir cargo-config-overrides.XXXXXXXXXX)
+    substitute "@configOverrides@" "$CONFIG_OVERRIDES_FILE" \
+        --subst-var-by "target" "@rustHostPlatformSpec@"
+
     local flagsArray=("-j" "$NIX_BUILD_CORES")
 
     if [[ -z ${dontUseCargoParallelTests-} ]]; then
@@ -32,6 +36,7 @@ cargoCheckHook() {
     flagsArray+=(
         "--target" "@rustHostPlatformSpec@"
         "--offline"
+        "--config" "$CONFIG_OVERRIDES_FILE"
     )
 
     prependToVar checkFlags "--"
diff --git a/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh b/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
index 4719d1bad8ae..669762e14587 100644
--- a/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
@@ -9,9 +9,14 @@ cargoNextestHook() {
         pushd "${buildAndTestSubdir}"
     fi
 
+    CONFIG_OVERRIDES_FILE=$(mktemp --tmpdir cargo-config-overrides.XXXXXXXXXX)
+    substitute "@configOverrides@" "$CONFIG_OVERRIDES_FILE" \
+        --subst-var-by "target" "@rustHostPlatformSpec@"
+
     local flagsArray=(
         "--target" "@rustHostPlatformSpec@"
         "--offline"
+        "--config" "$CONFIG_OVERRIDES_FILE"
     )
 
     if [[ -z ${dontUseCargoParallelTests-} ]]; then
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 37d1b6686255..00bb99fdda9a 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -5,9 +5,7 @@
 , clang
 , lib
 , makeSetupHook
-, maturin
 , rust
-, rustc
 , stdenv
 
 # This confusingly-named parameter indicates the *subdirectory of
@@ -23,6 +21,7 @@
       propagatedBuildInputs = [ cargo ];
       substitutions = {
         inherit (rust.envVars) rustHostPlatformSpec setEnv;
+        configOverrides = ../cargo-config-overrides.toml;
       };
     } ./cargo-build-hook.sh) {};
 
@@ -32,6 +31,7 @@
       propagatedBuildInputs = [ cargo ];
       substitutions = {
         inherit (rust.envVars) rustHostPlatformSpec setEnv;
+        configOverrides = ../cargo-config-overrides.toml;
       };
     } ./cargo-check-hook.sh) {};
 
@@ -50,6 +50,7 @@
       propagatedBuildInputs = [ cargo cargo-nextest ];
       substitutions = {
         inherit (rust.envVars) rustHostPlatformSpec;
+        configOverrides = ../cargo-config-overrides.toml;
       };
     } ./cargo-nextest-hook.sh) {};
 
diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index 6ed724aae821..19f4696d00d0 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -35,6 +35,6 @@ rec {
 
   # Hooks
   inherit (callPackages ../../../build-support/rust/hooks {
-    inherit stdenv cargo rustc;
+    inherit stdenv cargo;
   }) cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook maturinBuildHook bindgenHook;
 }
diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
index c3547aae44ed..a451c91967e4 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
@@ -291,7 +291,7 @@ stdenvs
       inherit
         (pkgs.callPackage ../../../build-support/rust/hooks {
           inherit (pkgs.darwin.apple_sdk_11_0) stdenv;
-          inherit (pkgs) cargo rustc;
+          inherit (pkgs) cargo;
         })
         bindgenHook
         ;

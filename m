From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: 0.177.11 -> 0.178.5
Date: Thu, 20 Mar 2025 18:25:30 +0000
Message-ID: <391630.patch.1efd7847d1f9@nixpkgs.nixlore.dev>
In-Reply-To: <391630@nixpkgs.nixlore.dev>
References: <391630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391630/commits/1efd7847d1f9ee4d02d78184bf73ba09ac1767b5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zed-industries/zed/compare/refs/tags/v0.177.9...0.178.5

Changelog: https://github.com/zed-industries/zed/releases/tag/v0.178.5
---
 .../zed-editor/0001-generate-licenses.patch   | 22 -------------------
 .../ze/zed-editor/0001-linux-linker.patch     | 19 ++++++++++++++++
 .../ze/zed-editor/0002-linux-linker.patch     | 19 ----------------
 pkgs/by-name/ze/zed-editor/package.nix        | 15 +++++--------
 4 files changed, 24 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/ze/zed-editor/0001-generate-licenses.patch
 create mode 100644 pkgs/by-name/ze/zed-editor/0001-linux-linker.patch
 delete mode 100644 pkgs/by-name/ze/zed-editor/0002-linux-linker.patch

diff --git a/pkgs/by-name/ze/zed-editor/0001-generate-licenses.patch b/pkgs/by-name/ze/zed-editor/0001-generate-licenses.patch
deleted file mode 100644
index d3f566488090..000000000000
--- a/pkgs/by-name/ze/zed-editor/0001-generate-licenses.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/script/generate-licenses b/script/generate-licenses
-index 368f63b..c2bf3a5 100644
---- a/script/generate-licenses
-+++ b/script/generate-licenses
-@@ -18,17 +18,9 @@ echo -n "" > "$OUTPUT_FILE"
-     echo -e "\n# ###### CODE LICENSES ######\n"
- } >> "$OUTPUT_FILE"
- 
--if ! cargo install --list | grep "cargo-about v$CARGO_ABOUT_VERSION" > /dev/null; then
--  echo "Installing cargo-about@$CARGO_ABOUT_VERSION..."
--  cargo install "cargo-about@$CARGO_ABOUT_VERSION"
--else
--  echo "cargo-about@$CARGO_ABOUT_VERSION is already installed."
--fi
--
- echo "Generating cargo licenses"
- 
- cargo about generate \
--    --fail \
-     -c script/licenses/zed-licenses.toml \
-     "$TEMPLATE_FILE" >> "$OUTPUT_FILE"
- 
diff --git a/pkgs/by-name/ze/zed-editor/0001-linux-linker.patch b/pkgs/by-name/ze/zed-editor/0001-linux-linker.patch
new file mode 100644
index 000000000000..4529e038dc2f
--- /dev/null
+++ b/pkgs/by-name/ze/zed-editor/0001-linux-linker.patch
@@ -0,0 +1,19 @@
+diff --git a/.cargo/config.toml b/.cargo/config.toml
+index 07cbc23195..b3c4d43e0f 100644
+--- a/.cargo/config.toml
++++ b/.cargo/config.toml
+@@ -5,14 +5,6 @@ rustflags = ["-C", "symbol-mangling-version=v0", "--cfg", "tokio_unstable"]
+ [alias]
+ xtask = "run --package xtask --"
+ 
+-[target.x86_64-unknown-linux-gnu]
+-linker = "clang"
+-rustflags = ["-C", "link-arg=-fuse-ld=mold"]
+-
+-[target.aarch64-unknown-linux-gnu]
+-linker = "clang"
+-rustflags = ["-C", "link-arg=-fuse-ld=mold"]
+-
+ [target.aarch64-apple-darwin]
+ rustflags = ["-C", "link-args=-Objc -all_load"]
+ 
diff --git a/pkgs/by-name/ze/zed-editor/0002-linux-linker.patch b/pkgs/by-name/ze/zed-editor/0002-linux-linker.patch
deleted file mode 100644
index 4529e038dc2f..000000000000
--- a/pkgs/by-name/ze/zed-editor/0002-linux-linker.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/.cargo/config.toml b/.cargo/config.toml
-index 07cbc23195..b3c4d43e0f 100644
---- a/.cargo/config.toml
-+++ b/.cargo/config.toml
-@@ -5,14 +5,6 @@ rustflags = ["-C", "symbol-mangling-version=v0", "--cfg", "tokio_unstable"]
- [alias]
- xtask = "run --package xtask --"
- 
--[target.x86_64-unknown-linux-gnu]
--linker = "clang"
--rustflags = ["-C", "link-arg=-fuse-ld=mold"]
--
--[target.aarch64-unknown-linux-gnu]
--linker = "clang"
--rustflags = ["-C", "link-arg=-fuse-ld=mold"]
--
- [target.aarch64-apple-darwin]
- rustflags = ["-C", "link-args=-Objc -all_load"]
- 
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 00d08aae391c..57f61d9740a7 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -98,7 +98,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "0.177.11";
+  version = "0.178.5";
 
   outputs =
     [ "out" ]
@@ -110,20 +110,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cnzaW0paORio8AONtVVGUZWG+HsWte12aWK2qvfj8oI=";
+    hash = "sha256-YkoIOBoR5hMt99D1bJ1yWLv7C/rY6VKC5J/7c5SMUFs=";
   };
 
   patches = [
-    # Zed uses cargo-install to install cargo-about during the script execution.
-    # We provide cargo-about ourselves and can skip this step.
-    # Until https://github.com/zed-industries/zed/issues/19971 is fixed,
-    # we also skip any crate for which the license cannot be determined.
-    ./0001-generate-licenses.patch
-
     # Upstream delegates linking on Linux to clang to make use of mold,
     # but builds fine with our standard linker.
     # This patch removes their linker override from the cargo config.
-    ./0002-linux-linker.patch
+    ./0001-linux-linker.patch
 
     # See https://github.com/zed-industries/zed/pull/21661#issuecomment-2524161840
     "script/patches/use-cross-platform-livekit.patch"
@@ -136,7 +130,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-Hl5QWU9yKXedQFVd60Fz5O7B2e/YUqj3BLNmqC44UP0=";
+  cargoHash = "sha256-xJaiHngsm74RdcEUXaDrc/Hwy4ywZrEiJt7JYTc/NpM=";
 
   nativeBuildInputs =
     [
@@ -192,6 +186,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures = lib.optionals stdenv.hostPlatform.isDarwin [ "gpui/runtime_shaders" ];
 
   env = {
+    ALLOW_MISSING_LICENSES = true;
     ZSTD_SYS_USE_PKG_CONFIG = true;
     FONTCONFIG_FILE = makeFontsConf {
       fontDirectories = [

From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.gb-io: fix build
Date: Sun, 12 Jan 2025 12:17:45 +0000
Message-ID: <373172.patch.4e0885f85893@nixpkgs.nixlore.dev>
In-Reply-To: <373172@nixpkgs.nixlore.dev>
References: <373172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373172/commits/4e0885f8589362bdde3be6373cb2c271fb0ae433
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gb-io/0001-Update-pyo3.patch              | 76 +++++++++++++++++++
 .../python-modules/gb-io/default.nix          | 30 +++++---
 2 files changed, 94 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/development/python-modules/gb-io/0001-Update-pyo3.patch

diff --git a/pkgs/development/python-modules/gb-io/0001-Update-pyo3.patch b/pkgs/development/python-modules/gb-io/0001-Update-pyo3.patch
new file mode 100644
index 000000000000..ccc2a2fb2278
--- /dev/null
+++ b/pkgs/development/python-modules/gb-io/0001-Update-pyo3.patch
@@ -0,0 +1,76 @@
+From 7cfe14a2bdefccf59d85f5c975a46c28e837ce21 Mon Sep 17 00:00:00 2001
+From: wxt <3264117476@qq.com>
+Date: Sun, 12 Jan 2025 21:05:27 +0800
+Subject: [PATCH] Update pyo3
+
+---
+ Cargo.lock | 20 ++++++++++----------
+ 1 file changed, 10 insertions(+), 10 deletions(-)
+
+diff --git a/Cargo.lock b/Cargo.lock
+index 4e0e450..71ba491 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -422,9 +422,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "pyo3"
+-version = "0.21.1"
++version = "0.21.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "a7a8b1990bd018761768d5e608a13df8bd1ac5f678456e0f301bb93e5f3ea16b"
++checksum = "a5e00b96a521718e08e03b1a622f01c8a8deb50719335de3f60b3b3950f069d8"
+ dependencies = [
+  "cfg-if",
+  "indoc",
+@@ -440,9 +440,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "pyo3-build-config"
+-version = "0.21.1"
++version = "0.21.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "650dca34d463b6cdbdb02b1d71bfd6eb6b6816afc708faebb3bac1380ff4aef7"
++checksum = "7883df5835fafdad87c0d888b266c8ec0f4c9ca48a5bed6bbb592e8dedee1b50"
+ dependencies = [
+  "once_cell",
+  "target-lexicon",
+@@ -456,9 +456,9 @@ checksum = "35ee655adc94166665a1d714b439e27857dd199b947076891d6a17d32d396cde"
+ 
+ [[package]]
+ name = "pyo3-ffi"
+-version = "0.21.1"
++version = "0.21.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "09a7da8fc04a8a2084909b59f29e1b8474decac98b951d77b80b26dc45f046ad"
++checksum = "01be5843dc60b916ab4dad1dca6d20b9b4e6ddc8e15f50c47fe6d85f1fb97403"
+ dependencies = [
+  "libc",
+  "pyo3-build-config",
+@@ -466,9 +466,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "pyo3-macros"
+-version = "0.21.1"
++version = "0.21.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "4b8a199fce11ebb28e3569387228836ea98110e43a804a530a9fd83ade36d513"
++checksum = "77b34069fc0682e11b31dbd10321cbf94808394c56fd996796ce45217dfac53c"
+ dependencies = [
+  "proc-macro2",
+  "pyo3-macros-backend",
+@@ -478,9 +478,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "pyo3-macros-backend"
+-version = "0.21.1"
++version = "0.21.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "93fbbfd7eb553d10036513cb122b888dcd362a945a00b06c165f2ab480d4cc3b"
++checksum = "08260721f32db5e1a5beae69a55553f56b99bd0e1c3e6e0a5e8851a9d0f5a85c"
+ dependencies = [
+  "heck",
+  "proc-macro2",
+-- 
+2.47.0
+
diff --git a/pkgs/development/python-modules/gb-io/default.nix b/pkgs/development/python-modules/gb-io/default.nix
index 233d12f3eac6..55f1c8452fc6 100644
--- a/pkgs/development/python-modules/gb-io/default.nix
+++ b/pkgs/development/python-modules/gb-io/default.nix
@@ -7,45 +7,51 @@
   cargo,
   rustc,
   setuptools-rust,
-  unittestCheckHook,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "gb-io";
-  version = "0.2.1";
-  format = "setuptools";
+  version = "0.3.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "althonos";
     repo = "gb-io.py";
-    rev = "v${version}";
-    hash = "sha256-1B7BUJ8H+pTtmDtazfPfYtlXzL/x4rAHtRIFAAsSoWs=";
+    tag = "v${version}";
+    hash = "sha256-JWwH8ykMKSg1ztYodPzlnl8mpFXlQ9JFCf1LxqcNQvc=";
   };
 
+  patches = [
+    # Generate with cargo update pyo3 -Z unstable-options --breaking
+    ./0001-Update-pyo3.patch
+  ];
+
   cargoDeps = rustPlatform.fetchCargoTarball {
-    inherit src sourceRoot;
+    inherit src patches;
     name = "${pname}-${version}";
-    hash = "sha256-lPnOFbEJgcaPPl9bTngugubhW//AUFp9RAjyiFHxC70=";
+    hash = "sha256-dX/rzL1rDjvHKoiaqtoX22t29TS9XR5aLW6fTabzLhc=";
   };
 
-  sourceRoot = src.name;
+  build-system = [
+    setuptools-rust
+  ];
 
   nativeBuildInputs = [
-    setuptools-rust
     rustPlatform.cargoSetupHook
     cargo
     rustc
   ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "gb_io" ];
 
-  meta = with lib; {
+  meta = {
     broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/althonos/gb-io.py";
     description = "Python interface to gb-io, a fast GenBank parser written in Rust";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dlesl ];
   };
 }

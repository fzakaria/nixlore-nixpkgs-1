From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veilid: 0.4.0 -> 0.4.1
Date: Fri, 25 Oct 2024 20:30:03 +0000
Message-ID: <351270.patch.233eca36f8d2@nixpkgs.nixlore.dev>
In-Reply-To: <351270@nixpkgs.nixlore.dev>
References: <351270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351270/commits/233eca36f8d2a85ea91c8b015ec699f8e32dcb0f
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/veilid/Cargo.lock  | 52 +++---------------------
 pkgs/tools/networking/veilid/default.nix |  4 +-
 2 files changed, 8 insertions(+), 48 deletions(-)

diff --git a/pkgs/tools/networking/veilid/Cargo.lock b/pkgs/tools/networking/veilid/Cargo.lock
index 15b292710468..a622b39e554d 100644
--- a/pkgs/tools/networking/veilid/Cargo.lock
+++ b/pkgs/tools/networking/veilid/Cargo.lock
@@ -1193,25 +1193,6 @@ dependencies = [
  "crossbeam-utils",
 ]
 
-[[package]]
-name = "crossbeam-deque"
-version = "0.8.5"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "613f8cc01fe9cf1a3eb3d7f488fd2fa8388403e97039e2f73692932e291a770d"
-dependencies = [
- "crossbeam-epoch",
- "crossbeam-utils",
-]
-
-[[package]]
-name = "crossbeam-epoch"
-version = "0.9.18"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "5b82ac4a3c2ca9c3460964f020e1402edd5753411d7737aa39c3714ad1b5420e"
-dependencies = [
- "crossbeam-utils",
-]
-
 [[package]]
 name = "crossbeam-utils"
 version = "0.8.20"
@@ -4115,26 +4096,6 @@ version = "0.5.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "f2ff9a1f06a88b01621b7ae906ef0211290d1c8a168a15542486a8f61c0833b9"
 
-[[package]]
-name = "rayon"
-version = "1.10.0"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b418a60154510ca1a002a752ca9714984e21e4241e804d32555251faf8b78ffa"
-dependencies = [
- "either",
- "rayon-core",
-]
-
-[[package]]
-name = "rayon-core"
-version = "1.12.1"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "1465873a3dfdaa8ae7cb14b4383657caab0b3e8a0aa9ae8e04b044854c8dfce2"
-dependencies = [
- "crossbeam-deque",
- "crossbeam-utils",
-]
-
 [[package]]
 name = "redox_syscall"
 version = "0.2.16"
@@ -4995,7 +4956,6 @@ dependencies = [
  "libc",
  "ntapi",
  "once_cell",
- "rayon",
  "windows 0.52.0",
 ]
 
@@ -5751,7 +5711,7 @@ dependencies = [
 
 [[package]]
 name = "veilid-cli"
-version = "0.4.0"
+version = "0.4.1"
 dependencies = [
  "arboard",
  "async-std",
@@ -5792,7 +5752,7 @@ dependencies = [
 
 [[package]]
 name = "veilid-core"
-version = "0.4.0"
+version = "0.4.1"
 dependencies = [
  "argon2",
  "async-io 1.13.0",
@@ -5896,7 +5856,7 @@ dependencies = [
 
 [[package]]
 name = "veilid-flutter"
-version = "0.4.0"
+version = "0.4.1"
 dependencies = [
  "allo-isolate",
  "android_log-sys 0.3.1",
@@ -5954,7 +5914,7 @@ dependencies = [
 
 [[package]]
 name = "veilid-server"
-version = "0.4.0"
+version = "0.4.1"
 dependencies = [
  "ansi_term",
  "async-std",
@@ -6009,7 +5969,7 @@ dependencies = [
 
 [[package]]
 name = "veilid-tools"
-version = "0.4.0"
+version = "0.4.1"
 dependencies = [
  "android_logger 0.13.3",
  "async-lock 3.4.0",
@@ -6067,7 +6027,7 @@ dependencies = [
 
 [[package]]
 name = "veilid-wasm"
-version = "0.4.0"
+version = "0.4.1"
 dependencies = [
  "cfg-if 1.0.0",
  "console_error_panic_hook",
diff --git a/pkgs/tools/networking/veilid/default.nix b/pkgs/tools/networking/veilid/default.nix
index 9f74fd42918d..35e4166c85ab 100644
--- a/pkgs/tools/networking/veilid/default.nix
+++ b/pkgs/tools/networking/veilid/default.nix
@@ -14,13 +14,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "veilid";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitLab {
     owner = "veilid";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-5Xjdc66VA7FFk75jnTARCs2oGT/hWX8VPlZV48q6kpI=";
+    hash = "sha256-/RdPq2rHs+lfB3odwO7yRGFi3j0INdJvbWccTsGO54g=";
   };
 
   cargoLock = {

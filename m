From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] felix-fm: fix build
Date: Sat, 28 Sep 2024 02:57:14 +0000
Message-ID: <344996.patch.62d329b9e9eb@nixpkgs.nixlore.dev>
In-Reply-To: <344996@nixpkgs.nixlore.dev>
References: <344996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344996/commits/62d329b9e9ebb39abb30725cbffcedd07e30a4a7
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fe/felix-fm/0001-update-time.patch        | 40 +++++++++++++++++++
 pkgs/by-name/fe/felix-fm/package.nix          | 26 ++++++------
 2 files changed, 54 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/fe/felix-fm/0001-update-time.patch

diff --git a/pkgs/by-name/fe/felix-fm/0001-update-time.patch b/pkgs/by-name/fe/felix-fm/0001-update-time.patch
new file mode 100644
index 000000000000..0cba2a869f4e
--- /dev/null
+++ b/pkgs/by-name/fe/felix-fm/0001-update-time.patch
@@ -0,0 +1,40 @@
+From 8b3ebe7b92da68462e813d91a6fb2db28649cb4c Mon Sep 17 00:00:00 2001
+From: wxt <3264117476@qq.com>
+Date: Sat, 28 Sep 2024 10:51:41 +0800
+Subject: [PATCH] update time
+
+---
+ Cargo.lock | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/Cargo.lock b/Cargo.lock
+index b1242da..32e0f2f 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -1016,9 +1016,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "time"
+-version = "0.3.33"
++version = "0.3.36"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "00b24b79b7a07f10209f19e683ca1e289d80b1e76ffa8c2b779718566a083679"
++checksum = "5dfd88e563464686c916c7e46e623e520ddc6d79fa6641390f2e3fa86e83e885"
+ dependencies = [
+  "deranged",
+  "itoa",
+@@ -1039,9 +1039,9 @@ checksum = "ef927ca75afb808a4d64dd374f00a2adf8d0fcff8e7b184af886c3c87ec4a3f3"
+ 
+ [[package]]
+ name = "time-macros"
+-version = "0.2.17"
++version = "0.2.18"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "7ba3a3ef41e6672a2f0f001392bb5dcd3ff0a9992d618ca761a11c3121547774"
++checksum = "3f252a68540fde3a3877aeea552b832b40ab9a69e318efd078774a01ddee1ccf"
+ dependencies = [
+  "num-conv",
+  "time-core",
+-- 
+2.46.0
+
diff --git a/pkgs/by-name/fe/felix-fm/package.nix b/pkgs/by-name/fe/felix-fm/package.nix
index b9f35e654090..2e49c99c2a35 100644
--- a/pkgs/by-name/fe/felix-fm/package.nix
+++ b/pkgs/by-name/fe/felix-fm/package.nix
@@ -1,14 +1,15 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, fetchpatch2
-, pkg-config
-, bzip2
-, libgit2
-, nix-update-script
-, zlib
-, zstd
-, zoxide
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchpatch2,
+  pkg-config,
+  bzip2,
+  libgit2,
+  nix-update-script,
+  zlib,
+  zstd,
+  zoxide,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -29,9 +30,10 @@ rustPlatform.buildRustPackage rec {
       url = "https://github.com/kyoheiu/felix/commit/5085b147103878ee8138d4fcf7b204223ba2c3eb.patch";
       hash = "sha256-7Bga9hcJCXExA/jnrR/HuZgOOVBbWs1tdTwxldcvdU8=";
     })
+    ./0001-update-time.patch
   ];
 
-  cargoHash = "sha256-FX3AsahU5ZLMuylwo1jihP9G4Dw1SFv1oMXcuOqDTF8=";
+  cargoHash = "sha256-QVk7yyldGrzkcgQvJpXq55+mcguKkXasDGV5bjKNQjg=";
 
   nativeBuildInputs = [ pkg-config ];
 

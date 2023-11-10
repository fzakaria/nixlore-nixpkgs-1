From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] buildMozillaMach: use rust 1.72 when version>=120
Date: Fri, 10 Nov 2023 23:29:35 +0000
Message-ID: <266750.patch.6d20bf891c89@nixpkgs.nixlore.dev>
In-Reply-To: <266750@nixpkgs.nixlore.dev>
References: <266750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266750/commits/6d20bf891c89d76ccf786dd4b5303ee065097e48
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/common.nix            | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 62f525a76959..ed557bae7b6b 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -27,7 +27,6 @@
 
 # build time
 , autoconf
-, cargo
 , dump_syms
 , makeWrapper
 , mimalloc
@@ -37,7 +36,8 @@
 , pkgsCross # wasm32 rlbox
 , python3
 , runCommand
-, rustc
+, rustPackages_1_69
+, rustPackages_1_70
 , rust-cbindgen
 , rustPlatform
 , unzip
@@ -147,6 +147,13 @@ assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "${pname}:
 let
   inherit (lib) enableFeature;
 
+  rustPackages = if lib.versionAtLeast version "120" then
+    rustPackages_1_70
+  else
+    rustPackages_1_69;
+
+  inherit (rustPackages) cargo rustc;
+
   # Target the LLVM version that rustc is built with for LTO.
   llvmPackages0 = rustc.llvmPackages;
   llvmPackagesBuildBuild0 = pkgsBuildBuild.rustc.llvmPackages;

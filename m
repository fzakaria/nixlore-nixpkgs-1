From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] buildMozillaMach: use rust 1.76 for Firefox 125+
Date: Sat, 23 Mar 2024 07:03:43 +0000
Message-ID: <298293.patch.3f7c3bfeb2f6@nixpkgs.nixlore.dev>
In-Reply-To: <298293@nixpkgs.nixlore.dev>
References: <298293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298293/commits/3f7c3bfeb2f6f6ac55996c8429777a221d5a9d46
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/common.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 443e402a7926..83f92dc17ae4 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -40,9 +40,9 @@
 , pkgsCross # wasm32 rlbox
 , python3
 , runCommand
-, rustc
 , rust-cbindgen
-, rustPlatform
+, rustPackages_1_73
+, rustPackages_1_76
 , unzip
 , which
 , wrapGAppsHook
@@ -150,6 +150,9 @@ assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "${pname}:
 let
   inherit (lib) enableFeature;
 
+  inherit (if lib.versionAtLeast version "125" then rustPackages_1_76 else rustPackages_1_73)
+    cargo rustc rustPlatform;
+
   # Target the LLVM version that rustc is built with for LTO.
   llvmPackages0 = rustc.llvmPackages;
   llvmPackagesBuildBuild0 = pkgsBuildBuild.rustc.llvmPackages;

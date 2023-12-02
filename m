From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/40] hotspot: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:09 +0000
Message-ID: <271568.patch.5d1040645397@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/5d1040645397e0937b14c89620981e3f5aa53983
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473
---
 .../tools/analysis/hotspot/default.nix        | 19 +++++++++----------
 pkgs/top-level/all-packages.nix               |  7 ++++++-
 2 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
index bbf91ec28fb4..65bb88063390 100644
--- a/pkgs/development/tools/analysis/hotspot/default.nix
+++ b/pkgs/development/tools/analysis/hotspot/default.nix
@@ -1,23 +1,22 @@
 { lib
 , mkDerivation
+, fetchFromGitHub
 , cmake
 , elfutils
 , extra-cmake-modules
-, fetchFromGitHub
 , kconfigwidgets
+, kddockwidgets
 , ki18n
 , kio
 , kitemmodels
 , kitemviews
 , kparts
 , kwindowsystem
-, libelf
 , qtbase
-, threadweaver
 , qtx11extras
-, zstd
-, kddockwidgets
 , rustc-demangle
+, threadweaver
+, zstd
 }:
 
 mkDerivation rec {
@@ -36,22 +35,22 @@ mkDerivation rec {
     cmake
     extra-cmake-modules
   ];
+
   buildInputs = [
-    (elfutils.override { enableDebuginfod = true; }) # perfparser needs to find debuginfod.h
+    elfutils
     kconfigwidgets
+    kddockwidgets
     ki18n
     kio
     kitemmodels
     kitemviews
     kparts
     kwindowsystem
-    libelf
     qtbase
-    threadweaver
     qtx11extras
-    zstd
-    kddockwidgets
     rustc-demangle
+    threadweaver
+    zstd
   ];
 
   # hotspot checks for the presence of third party libraries'
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccd6b5913143..630f228b0eed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9229,7 +9229,12 @@ with pkgs;
 
   hotpatch = callPackage ../development/libraries/hotpatch { };
 
-  hotspot = libsForQt5.callPackage ../development/tools/analysis/hotspot { };
+  hotspot = libsForQt5.callPackage ../development/tools/analysis/hotspot {
+    elfutils = elfutils.override {
+      # perfparser needs to find debuginfod.h
+      enableDebuginfod = true;
+    };
+  };
 
   hpccm = with python3Packages; toPythonApplication hpccm;
 

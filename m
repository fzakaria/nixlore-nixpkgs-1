From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qt6: drop in favor of the top-level attribute to reduce rebuilds
Date: Wed, 31 Jul 2024 01:19:24 +0000
Message-ID: <331181.patch.e96697ee8fd4@nixpkgs.nixlore.dev>
In-Reply-To: <331181@nixpkgs.nixlore.dev>
References: <331181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331181/commits/e96697ee8fd4d2a01bc4afe736838f752de1b2cd
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/default.nix           | 3 +--
 pkgs/development/python-modules/pyside6/default.nix   | 5 +++--
 pkgs/development/python-modules/shiboken6/default.nix | 3 ++-
 pkgs/top-level/python-packages.nix                    | 4 ----
 4 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 83f9268624cc..ddb6a3935c2b 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -12,7 +12,6 @@
 , darwin
 , overrideSDK
 , buildPackages
-, python3
 , config
 }:
 
@@ -26,7 +25,7 @@ let
     let
       callPackage = self.newScope ({
         inherit (self) qtModule;
-        inherit srcs python3;
+        inherit srcs;
         stdenv =
           if stdenv.isDarwin
           then overrideSDK stdenv { darwinMinVersion = "11.0"; darwinSdkVersion = "11.0"; }
diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
index 2dc0078c369a..7edaf187f70a 100644
--- a/pkgs/development/python-modules/pyside6/default.nix
+++ b/pkgs/development/python-modules/pyside6/default.nix
@@ -6,6 +6,7 @@
   ninja,
   python,
   pythonImportsCheckHook,
+  qt6,
   moveBuildTree,
   shiboken6,
   llvmPackages,
@@ -14,7 +15,7 @@
   darwin,
 }:
 let
-  packages = with python.pkgs.qt6; [
+  packages = with qt6; [
     # required
     python.pkgs.ninja
     python.pkgs.packaging
@@ -91,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     if stdenv.isLinux then
       # qtwebengine fails under darwin
       # see https://github.com/NixOS/nixpkgs/pull/312987
-      packages ++ [ python.pkgs.qt6.qtwebengine ]
+      packages ++ [ qt6.qtwebengine ]
     else
       with darwin.apple_sdk_11_0.frameworks;
       [
diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
index e3d5490a6c36..2103a1bb285a 100644
--- a/pkgs/development/python-modules/shiboken6/default.nix
+++ b/pkgs/development/python-modules/shiboken6/default.nix
@@ -3,6 +3,7 @@
   fetchurl,
   llvmPackages,
   python,
+  qt6,
   cmake,
   autoPatchelfHook,
   stdenv,
@@ -33,7 +34,7 @@ stdenv'.mkDerivation (finalAttrs: {
   buildInputs = [
     llvmPackages.llvm
     llvmPackages.libclang
-    python.pkgs.qt6.qtbase
+    qt6.qtbase
     python.pkgs.ninja
     python.pkgs.packaging
     python.pkgs.setuptools
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9320c4ec1ff9..2e45eb7542c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13442,10 +13442,6 @@ self: super: with self; {
 
   qt5reactor = callPackage ../development/python-modules/qt5reactor { };
 
-  qt6 = pkgs.qt6.override {
-    python3 = self.python;
-  };
-
   qtawesome = callPackage ../development/python-modules/qtawesome { };
 
   qtconsole = callPackage ../development/python-modules/qtconsole { };

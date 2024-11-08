From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pyside6: use `qt6.darwinVersionInputs`
Date: Fri, 08 Nov 2024 21:24:37 +0000
Message-ID: <354599.patch.8606038195fe@nixpkgs.nixlore.dev>
In-Reply-To: <354599@nixpkgs.nixlore.dev>
References: <354599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354599/commits/8606038195fe13b1d47dfe43edf4d0ef78c86f97
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyside6/default.nix        | 35 +++++++------------
 1 file changed, 12 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
index 652e84d9a366..840af05e4bab 100644
--- a/pkgs/development/python-modules/pyside6/default.nix
+++ b/pkgs/development/python-modules/pyside6/default.nix
@@ -11,8 +11,6 @@
   shiboken6,
   llvmPackages,
   symlinkJoin,
-  libGL,
-  darwin,
 }:
 let
   packages = with python.pkgs.qt6; [
@@ -70,7 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
   # cmake/Macros/PySideModules.cmake supposes that all Qt frameworks on macOS
   # reside in the same directory as QtCore.framework, which is not true for Nix.
   # We therefore symLink all required and optional Qt modules in one directory tree ("qt_linked").
-  # Also we remove "Designer" from darwin build, due to linking failure
   postPatch =
     ''
       # Don't ignore optional Qt modules
@@ -98,26 +95,18 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ moveBuildTree ];
 
   buildInputs =
-    if stdenv.hostPlatform.isLinux then
-      # qtwebengine fails under darwin
-      # see https://github.com/NixOS/nixpkgs/pull/312987
-      packages ++ [ python.pkgs.qt6.qtwebengine ]
-    else
-      with darwin.apple_sdk_11_0.frameworks;
-      [
-        qt_linked
-        libGL
-        cups
-        # frameworks
-        IOKit
-        DiskArbitration
-        CoreBluetooth
-        EventKit
-        AVFoundation
-        Contacts
-        AGL
-        AppKit
-      ];
+    python.pkgs.qt6.darwinVersionInputs
+    ++ (
+      if stdenv.hostPlatform.isLinux then
+        # qtwebengine fails under darwin
+        # see https://github.com/NixOS/nixpkgs/pull/312987
+        packages ++ [ python.pkgs.qt6.qtwebengine ]
+      else
+        [
+          qt_linked
+          cups
+        ]
+    );
 
   propagatedBuildInputs = [ shiboken6 ];
 

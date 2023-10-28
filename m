From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cutter: use python 3.10
Date: Sat, 28 Oct 2023 11:55:34 +0000
Message-ID: <263951.patch.b48756c7cfad@nixpkgs.nixlore.dev>
In-Reply-To: <263951@nixpkgs.nixlore.dev>
References: <263951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263951/commits/b48756c7cfad3ca85580d08e9ce8c6603fd89107
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fixes pyside2 dependency
---
 pkgs/development/tools/analysis/rizin/cutter.nix | 8 ++++----
 pkgs/top-level/all-packages.nix                  | 5 ++++-
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
index f274bff6cca7..af7f3815d101 100644
--- a/pkgs/development/tools/analysis/rizin/cutter.nix
+++ b/pkgs/development/tools/analysis/rizin/cutter.nix
@@ -8,7 +8,7 @@
 # buildInputs
 , graphviz
 , rizin
-, python3
+, python
 , wrapQtAppsHook
 }:
 
@@ -24,9 +24,9 @@ let cutter = mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ cmake qmake pkg-config python3 wrapQtAppsHook ];
-  propagatedBuildInputs = [ python3.pkgs.pyside2 ];
-  buildInputs = [ graphviz qtbase qttools qtsvg qtwebengine rizin python3 ];
+  nativeBuildInputs = [ cmake qmake pkg-config python wrapQtAppsHook ];
+  propagatedBuildInputs = [ python.pkgs.pyside2 ];
+  buildInputs = [ graphviz qtbase qttools qtsvg qtwebengine rizin python ];
 
   cmakeFlags = [
     "-DCUTTER_USE_BUNDLED_RIZIN=OFF"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c53be487167..f10cb173e89d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19919,7 +19919,10 @@ with pkgs;
 
   rizinPlugins = recurseIntoAttrs rizin.plugins;
 
-  cutter = libsForQt5.callPackage ../development/tools/analysis/rizin/cutter.nix { };
+  cutter = libsForQt5.callPackage ../development/tools/analysis/rizin/cutter.nix {
+    ## as of 2023-10-27: pyside2 is unsupported on python 3.11
+    python = python310;
+  };
 
   cutterPlugins = recurseIntoAttrs cutter.plugins;
 

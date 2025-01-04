From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] rstudio: don't use libsForQt5.callPackage
Date: Sat, 04 Jan 2025 00:27:04 +0000
Message-ID: <370761.patch.3f9546f9f23d@nixpkgs.nixlore.dev>
In-Reply-To: <370761@nixpkgs.nixlore.dev>
References: <370761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370761/commits/3f9546f9f23debe64de94100782815ae5f6f4d80
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix | 23 ++++++++-----------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index 4ef6e6951298..0a48250d3e84 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  mkDerivation,
   fetchurl,
   fetchFromGitHub,
   makeDesktopItem,
@@ -11,11 +10,7 @@
   zlib,
   openssl,
   R,
-  qtbase,
-  qtxmlpatterns,
-  qtsensors,
-  qtwebengine,
-  qtwebchannel,
+  libsForQt5,
   quarto,
   libuuid,
   hunspellDicts,
@@ -29,7 +24,6 @@
   soci,
   postgresql,
   nodejs,
-  qmake,
   server ? false, # build server version
   sqlite,
   pam,
@@ -74,7 +68,7 @@ let
 
   description = "Set of integrated tools for the R language";
 in
-(if server then stdenv.mkDerivation else mkDerivation) (
+stdenv.mkDerivation (
   rec {
     inherit
       pname
@@ -97,6 +91,7 @@ in
       ]
       ++ lib.optionals (!server) [
         copyDesktopItems
+        libsForQt5.wrapQtAppsHook
       ];
 
     buildInputs =
@@ -119,11 +114,11 @@ in
           ]
         else
           [
-            qtbase
-            qtxmlpatterns
-            qtsensors
-            qtwebengine
-            qtwebchannel
+            libsForQt5.qtbase
+            libsForQt5.qtxmlpatterns
+            libsForQt5.qtsensors
+            libsForQt5.qtwebengine
+            libsForQt5.qtwebchannel
           ]
       );
 
@@ -139,7 +134,7 @@ in
         "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/lib/rstudio"
       ]
       ++ lib.optionals (!server) [
-        "-DQT_QMAKE_EXECUTABLE=${qmake}/bin/qmake"
+        "-DQT_QMAKE_EXECUTABLE=${libsForQt5.qmake}/bin/qmake"
       ];
 
     # Hack RStudio to only use the input R and provided libclang.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 844ba5a100d6..efb836890d14 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15295,7 +15295,7 @@ with pkgs;
     backend = "wayland";
   };
 
-  rstudio = libsForQt5.callPackage ../applications/editors/rstudio {
+  rstudio = callPackage ../applications/editors/rstudio {
     jdk = jdk8;
   };
 

From: "Tim Oudesluijs-Zelle" <tim@oudesluijszelle.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] stack-client: format nix files
Date: Tue, 11 Feb 2025 20:28:11 +0000
Message-ID: <381270.patch.2cf0f6033a2b@nixpkgs.nixlore.dev>
In-Reply-To: <381270@nixpkgs.nixlore.dev>
References: <381270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381270/commits/2cf0f6033a2b882bf8c9024296af713c56c6ff78
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/stack-client/default.nix       | 77 +++++++++++++------
 .../stack-client/kdsingleapplication.nix      | 25 ++++--
 2 files changed, 72 insertions(+), 30 deletions(-)

diff --git a/pkgs/applications/networking/stack-client/default.nix b/pkgs/applications/networking/stack-client/default.nix
index 8261dd267449..44d91cb443e5 100644
--- a/pkgs/applications/networking/stack-client/default.nix
+++ b/pkgs/applications/networking/stack-client/default.nix
@@ -1,33 +1,51 @@
-{ lib, stdenv, fetchFromGitHub, fetchurl, cmake, pkg-config, extra-cmake-modules
-, qt6, zlib, sqlite, kdePackages, callPackage }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchurl
+, cmake
+, pkg-config
+, extra-cmake-modules
+, qt6
+, zlib
+, sqlite
+, kdePackages
+, callPackage
+}:
 
 let
   kdsingleapplication = callPackage ./kdsingleapplication.nix { };
 
-  libre-graph-api = stdenv.mkDerivation rec {
-    pname = "libre-graph-api-cpp-qt-client";
-    version = "1.0.4";
+libre-graph-api = stdenv.mkDerivation rec {
+pname = "libre-graph-api-cpp-qt-client";
+version = "1.0.4";
 
-    src = fetchFromGitHub {
-      owner = "owncloud";
-      repo = "libre-graph-api-cpp-qt-client";
-      rev = "v${version}";
-      sha256 = "wbdamPi2XSLWeprrYZtBUDH1A2gdp6/5geFZv+ZqSWk=";
-    };
+src = fetchFromGitHub {
+    owner = "owncloud";
+    repo = "libre-graph-api-cpp-qt-client";
+    rev = "v${version}";
+    sha256 = "wbdamPi2XSLWeprrYZtBUDH1A2gdp6/5geFZv+ZqSWk=";
+};
 
-    preConfigure = "cd client";
+preConfigure = "cd client";
 
-    nativeBuildInputs = [ cmake pkg-config qt6.wrapQtAppsHook ];
+nativeBuildInputs = [ 
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+];
 
-    buildInputs = [ qt6.qtbase qt6.qttools ];
+buildInputs = [
+    qt6.qtbase
+    qt6.qttools
+];
 
-    meta = with lib; {
-      description = "C++ Qt client library for Libre Graph API";
-      homepage = "https://github.com/owncloud/libre-graph-api-cpp-qt-client";
-      license = licenses.asl20;
-      platforms = platforms.linux;
-    };
-  };
+meta = with lib; {
+    description = "C++ Qt client library for Libre Graph API";
+    homepage = "https://github.com/owncloud/libre-graph-api-cpp-qt-client";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+};
+};
 in stdenv.mkDerivation rec {
   pname = "stack-client";
   version = "5.3.1";
@@ -38,11 +56,20 @@ in stdenv.mkDerivation rec {
     sha256 = "ac69699edb1618ef094e4b642fe72c87bf15e65026029486bef50826a746e19c";
   };
 
-  nativeBuildInputs =
-    [ cmake extra-cmake-modules qt6.qttools qt6.wrapQtAppsHook ];
+nativeBuildInputs = [
+cmake
+extra-cmake-modules
+qt6.qttools
+qt6.wrapQtAppsHook
+];
 
-  buildInputs =
-    [ qt6.qtbase kdePackages.qtkeychain zlib sqlite libre-graph-api ];
+buildInputs = [
+qt6.qtbase
+kdePackages.qtkeychain
+zlib
+sqlite
+libre-graph-api
+];
 
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Release"
diff --git a/pkgs/applications/networking/stack-client/kdsingleapplication.nix b/pkgs/applications/networking/stack-client/kdsingleapplication.nix
index f43a4f7f26fd..27ac39b7aa1c 100644
--- a/pkgs/applications/networking/stack-client/kdsingleapplication.nix
+++ b/pkgs/applications/networking/stack-client/kdsingleapplication.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, cmake, extra-cmake-modules, qt6 }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, extra-cmake-modules
+, qt6
+}:
 
 stdenv.mkDerivation rec {
   pname = "kdsingleapplication-qt6";
@@ -11,11 +17,20 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Ymm+qOZMWULg7u5xEpGzcAfIrbWBQ3jsndnFSnh6/PA=";
   };
 
-  nativeBuildInputs = [ cmake extra-cmake-modules qt6.wrapQtAppsHook ];
-  buildInputs = [ qt6.qtbase ];
+nativeBuildInputs = [
+cmake
+extra-cmake-modules
+qt6.wrapQtAppsHook
+];
 
-  cmakeFlags =
-    [ "-DKDSingleApplication_QT6=ON" "-DKDSingleApplication_EXAMPLES=OFF" ];
+buildInputs = [
+qt6.qtbase
+];
+
+cmakeFlags = [
+"-DKDSingleApplication_QT6=ON"
+"-DKDSingleApplication_EXAMPLES=OFF"
+];
 
   meta = with lib; {
     description = "Single instance application library for Qt6";

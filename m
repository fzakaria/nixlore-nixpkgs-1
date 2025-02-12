From: "NixOS User" <user@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stack-client: init at 5.3.1-20240731
Date: Wed, 12 Feb 2025 22:34:27 +0000
Message-ID: <381572.patch.2e3bbcb2cded@nixpkgs.nixlore.dev>
In-Reply-To: <381572@nixpkgs.nixlore.dev>
References: <381572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381572/commits/2e3bbcb2cdedc20346cc56c434f70c38a4836345
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kd/kdsingleapplication/package.nix        | 12 ++--
 .../libre-graph-api-cpp-qt-client/package.nix | 12 ++--
 pkgs/by-name/st/stack-client/package.nix      | 55 +++++++++++++++++++
 3 files changed, 67 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/st/stack-client/package.nix

diff --git a/pkgs/by-name/kd/kdsingleapplication/package.nix b/pkgs/by-name/kd/kdsingleapplication/package.nix
index 41eb66cbe351..37bfd3a66f32 100644
--- a/pkgs/by-name/kd/kdsingleapplication/package.nix
+++ b/pkgs/by-name/kd/kdsingleapplication/package.nix
@@ -6,14 +6,14 @@
   qt6,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "KDSingleApplication";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kdsingleapplication";
   version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "KDAB";
     repo = "KDSingleApplication";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-rglt89Gw6OHXXVOEwf0TxezDzyHEvWepeGeup7fBlLs=";
   };
 
@@ -26,9 +26,9 @@ stdenv.mkDerivation rec {
   meta = {
     description = "KDAB's helper class for single-instance policy applications";
     homepage = "https://www.kdab.com/";
-    maintainers = with lib.maintainers; [ hellwolf ];
+    maintainers = [ lib.maintainers.hellwolf lib.maintainers.timoteuszelle ];
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
-    changelog = "https://github.com/KDAB/KDSingleApplication/releases/tag/v${version}";
+    changelog = "https://github.com/KDAB/KDSingleApplication/releases/tag/v${finalAttrs.version}";
   };
-}
+})
diff --git a/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix b/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
index caff75ff35b1..1b029f7371d9 100644
--- a/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
+++ b/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
@@ -6,18 +6,18 @@
   qt6,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libre-graph-api-cpp-qt-client";
   version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "owncloud";
     repo = "libre-graph-api-cpp-qt-client";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-wbdamPi2XSLWeprrYZtBUDH1A2gdp6/5geFZv+ZqSWk=";
   };
 
-  sourceRoot = "${src.name}/client";
+  sourceRoot = "source/client";
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [ qt6.qtbase ];
@@ -26,9 +26,9 @@ stdenv.mkDerivation rec {
   meta = {
     description = "C++ Qt API for Libre Graph, a free API for cloud collaboration inspired by the MS Graph API";
     homepage = "https://owncloud.org";
-    maintainers = with lib.maintainers; [ hellwolf ];
+    maintainers = [ lib.maintainers.hellwolf lib.maintainers.timoteuszelle ];
     platforms = lib.platforms.unix;
     license = lib.licenses.asl20;
-    changelog = "https://github.com/owncloud/libre-graph-api-cpp-qt-client/releases/tag/v${version}";
+    changelog = "https://github.com/owncloud/libre-graph-api-cpp-qt-client/releases/tag/v${finalAttrs.version}";
   };
-}
+})
diff --git a/pkgs/by-name/st/stack-client/package.nix b/pkgs/by-name/st/stack-client/package.nix
new file mode 100644
index 000000000000..7425e02b9dc9
--- /dev/null
+++ b/pkgs/by-name/st/stack-client/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pkg-config,
+  extra-cmake-modules,
+  qt6,
+  qt6Packages,
+  zlib,
+  sqlite,
+  kdePackages,
+  kdsingleapplication,
+  libre-graph-api-cpp-qt-client,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stack-client";
+  version = "5.3.1-20240731";
+
+  # Use versioned source instead of unstable "latest" URL
+  # Date: 2024-07-31 - verified stable release tarball
+  src = fetchurl {
+    url = "https://filehosting-client.transip.nl/packages/stack/v${finalAttrs.version}/source/stack-v${finalAttrs.version}.tar.gz";
+    hash = "sha256-rGlpntsWGO8JTktkL+csh78V5lAmApSGvvUIJqdG4Zw=";
+  };
+
+  sourceRoot = "client";
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    qt6.wrapQtAppsHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qttools
+    qt6Packages.qtkeychain
+    kdsingleapplication
+    libre-graph-api-cpp-qt-client
+    zlib
+    sqlite
+    kdePackages.kcoreaddons
+  ];
+
+  meta = {
+    description = "Stack Client for TransIP";
+    homepage = "https://www.transip.nl/stack";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.timoteuszelle ];
+  };
+})

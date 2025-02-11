From: "Tim Oudesluijs-Zelle" <tim@oudesluijszelle.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] stack-client: formating
Date: Tue, 11 Feb 2025 20:28:09 +0000
Message-ID: <381270.patch.22c71db20cb8@nixpkgs.nixlore.dev>
In-Reply-To: <381270@nixpkgs.nixlore.dev>
References: <381270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381270/commits/22c71db20cb8a9d640bcabd5e6832e0b9120198e
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/stack-client/default.nix       | 80 +++++++++++++++++++
 .../stack-client/kdsingleapplication.nix      | 27 +++++++
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/applications/networking/stack-client/default.nix
 create mode 100644 pkgs/applications/networking/stack-client/kdsingleapplication.nix

diff --git a/pkgs/applications/networking/stack-client/default.nix b/pkgs/applications/networking/stack-client/default.nix
new file mode 100644
index 000000000000..38dc2f48b023
--- /dev/null
+++ b/pkgs/applications/networking/stack-client/default.nix
@@ -0,0 +1,80 @@
+{ lib, stdenv, fetchFromGitHub, fetchurl, cmake, pkg-config, extra-cmake-modules
+, qt6, zlib, sqlite, kdePackages, callPackage }:
+
+let
+  kdsingleapplication = callPackage ./kdsingleapplication.nix { };
+
+  libre-graph-api = stdenv.mkDerivation rec {
+    pname = "libre-graph-api-cpp-qt-client";
+    version = "1.0.4";
+
+    src = fetchFromGitHub {
+      owner = "owncloud";
+      repo = "libre-graph-api-cpp-qt-client";
+      rev = "v${version}";
+      sha256 = "wbdamPi2XSLWeprrYZtBUDH1A2gdp6/5geFZv+ZqSWk=";
+    };
+
+    preConfigure = "cd client";
+
+    nativeBuildInputs = [ cmake pkg-config qt6.wrapQtAppsHook ];
+
+    buildInputs = [ qt6.qtbase qt6.qttools ];
+
+    meta = with lib; {
+      description = "C++ Qt client library for Libre Graph API";
+      homepage = "https://github.com/owncloud/libre-graph-api-cpp-qt-client";
+      license = licenses.asl20;
+      platforms = platforms.linux;
+    };
+  };
+in stdenv.mkDerivation rec {
+  pname = "stack-client";
+  version = "5.3.1";
+
+  src = fetchurl {
+    url =
+      "https://filehosting-client.transip.nl/packages/stack-source-5.3.1.tar.gz";
+    sha256 = "ac69699edb1618ef094e4b642fe72c87bf15e65026029486bef50826a746e19c";
+  };
+
+  nativeBuildInputs =
+    [ cmake extra-cmake-modules qt6.qttools qt6.wrapQtAppsHook ];
+
+  buildInputs =
+    [ qt6.qtbase kdePackages.qtkeychain zlib sqlite libre-graph-api ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_PREFIX_PATH=${kdsingleapplication}"
+  ];
+
+  qtWrapperArgs = [
+    "--prefix QT_PLUGIN_PATH : ${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}"
+    "--prefix QML2_IMPORT_PATH : ${qt6.qtbase}/${qt6.qtbase.qtQmlPrefix}"
+  ];
+
+  meta = with lib; {
+    description = "Stack Client Application - A secure cloud storage solution";
+    longDescription = ''
+      Stack Client is a desktop application that provides secure cloud storage and file 
+      synchronization services by TransIP. It offers a robust set of features for both 
+      personal and business users:
+
+      Features:
+      * Secure file synchronization across devices
+      * Seamless desktop integration
+      * File sharing capabilities with granular permissions
+      * Automatic background synchronization
+      * Version control and file history
+      * Built-in security features
+      * Cross-platform support
+    '';
+    homepage = "https://www.transip.nl/stack/";
+    changelog = "https://www.transip.nl/stack/changelog/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ timoteuszelle ];
+    platforms = platforms.linux;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/applications/networking/stack-client/kdsingleapplication.nix b/pkgs/applications/networking/stack-client/kdsingleapplication.nix
new file mode 100644
index 000000000000..f43a4f7f26fd
--- /dev/null
+++ b/pkgs/applications/networking/stack-client/kdsingleapplication.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, fetchFromGitHub, cmake, extra-cmake-modules, qt6 }:
+
+stdenv.mkDerivation rec {
+  pname = "kdsingleapplication-qt6";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "KDAB";
+    repo = "KDSingleApplication";
+    rev = "v${version}";
+    sha256 = "sha256-Ymm+qOZMWULg7u5xEpGzcAfIrbWBQ3jsndnFSnh6/PA=";
+  };
+
+  nativeBuildInputs = [ cmake extra-cmake-modules qt6.wrapQtAppsHook ];
+  buildInputs = [ qt6.qtbase ];
+
+  cmakeFlags =
+    [ "-DKDSingleApplication_QT6=ON" "-DKDSingleApplication_EXAMPLES=OFF" ];
+
+  meta = with lib; {
+    description = "Single instance application library for Qt6";
+    homepage = "https://github.com/KDAB/KDSingleApplication";
+    license = licenses.mit;
+    platforms = platforms.unix;
+  };
+}
+

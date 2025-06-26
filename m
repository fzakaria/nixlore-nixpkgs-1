From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdmr: move to by-name
Date: Thu, 26 Jun 2025 18:52:47 +0000
Message-ID: <420315.patch.1c4aa0d63fe2@nixpkgs.nixlore.dev>
In-Reply-To: <420315@nixpkgs.nixlore.dev>
References: <420315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420315/commits/1c4aa0d63fe2e67453e43dbc9a71e8e437b29184
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/qdmr/default.nix | 74 ------------------------
 pkgs/by-name/qd/qdmr/package.nix         | 70 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 70 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/applications/radio/qdmr/default.nix
 create mode 100644 pkgs/by-name/qd/qdmr/package.nix

diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
deleted file mode 100644
index a9ea80e13e9a..000000000000
--- a/pkgs/applications/radio/qdmr/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  installShellFiles,
-  cmake,
-  libxslt,
-  docbook_xsl_ns,
-  wrapQtAppsHook,
-  libusb1,
-  qtlocation,
-  qtserialport,
-  qttools,
-  qtbase,
-  yaml-cpp,
-}:
-
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
-stdenv.mkDerivation rec {
-  pname = "qdmr";
-  version = "0.12.3";
-
-  src = fetchFromGitHub {
-    owner = "hmatuschek";
-    repo = "qdmr";
-    rev = "v${version}";
-    hash = "sha256-rb59zbYpIziqXWTjTApWXnkcpRiAUIqPiInEJdsYd48=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    libxslt
-    wrapQtAppsHook
-    installShellFiles
-  ];
-
-  buildInputs = [
-    libusb1
-    qtlocation
-    qtserialport
-    qttools
-    qtbase
-    yaml-cpp
-  ];
-
-  postPatch = lib.optionalString isLinux ''
-    substituteInPlace doc/docbook_man.debian.xsl \
-      --replace /usr/share/xml/docbook/stylesheet/docbook-xsl/manpages/docbook\.xsl ${docbook_xsl_ns}/xml/xsl/docbook/manpages/docbook.xsl
-  '';
-
-  cmakeFlags = [
-    "-DBUILD_MAN=ON"
-    "-DINSTALL_UDEV_RULES=OFF"
-  ];
-
-  postInstall = ''
-    installManPage doc/dmrconf.1 doc/qdmr.1
-    mkdir -p "$out/etc/udev/rules.d"
-    cp ${src}/dist/99-qdmr.rules $out/etc/udev/rules.d/
-  '';
-
-  doInstallCheck = true;
-
-  meta = {
-    description = "GUI application and command line tool for programming DMR radios";
-    homepage = "https://dm3mat.darc.de/qdmr/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ _0x4A6F ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/qd/qdmr/package.nix b/pkgs/by-name/qd/qdmr/package.nix
new file mode 100644
index 000000000000..9e5ac1f5ab56
--- /dev/null
+++ b/pkgs/by-name/qd/qdmr/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  cmake,
+  libxslt,
+  docbook_xsl_ns,
+  libsForQt5,
+  libusb1,
+  yaml-cpp,
+}:
+
+let
+  inherit (stdenv.hostPlatform) isLinux;
+in
+
+stdenv.mkDerivation rec {
+  pname = "qdmr";
+  version = "0.12.3";
+
+  src = fetchFromGitHub {
+    owner = "hmatuschek";
+    repo = "qdmr";
+    rev = "v${version}";
+    hash = "sha256-rb59zbYpIziqXWTjTApWXnkcpRiAUIqPiInEJdsYd48=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libxslt
+    libsForQt5.wrapQtAppsHook
+    installShellFiles
+  ];
+
+  buildInputs = [
+    libusb1
+    libsForQt5.qtlocation
+    libsForQt5.qtserialport
+    libsForQt5.qttools
+    libsForQt5.qtbase
+    yaml-cpp
+  ];
+
+  postPatch = lib.optionalString isLinux ''
+    substituteInPlace doc/docbook_man.debian.xsl \
+      --replace /usr/share/xml/docbook/stylesheet/docbook-xsl/manpages/docbook\.xsl ${docbook_xsl_ns}/xml/xsl/docbook/manpages/docbook.xsl
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_MAN=ON"
+    "-DINSTALL_UDEV_RULES=OFF"
+  ];
+
+  postInstall = ''
+    installManPage doc/dmrconf.1 doc/qdmr.1
+    mkdir -p "$out/etc/udev/rules.d"
+    cp ${src}/dist/99-qdmr.rules $out/etc/udev/rules.d/
+  '';
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "GUI application and command line tool for programming DMR radios";
+    homepage = "https://dm3mat.darc.de/qdmr/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ _0x4A6F ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09a5540fec3f..acebeaea9bd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -514,8 +514,6 @@ with pkgs;
     python3Packages = python311Packages;
   };
 
-  qdmr = libsForQt5.callPackage ../applications/radio/qdmr { };
-
   fetchbower = callPackage ../build-support/fetchbower { };
 
   fetchbzr = callPackage ../build-support/fetchbzr { };

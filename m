From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdeltachat: move to pkgs/by-name
Date: Wed, 14 May 2025 01:12:23 +0000
Message-ID: <406901.patch.986a41d57800@nixpkgs.nixlore.dev>
In-Reply-To: <406901@nixpkgs.nixlore.dev>
References: <406901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406901/commits/986a41d5780000af66776ecd2146a620606b1f29
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/kdeltachat/default.nix | 74 -----------------
 pkgs/by-name/kd/kdeltachat/package.nix        | 79 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 79 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/kdeltachat/default.nix
 create mode 100644 pkgs/by-name/kd/kdeltachat/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/kdeltachat/default.nix b/pkgs/applications/networking/instant-messengers/kdeltachat/default.nix
deleted file mode 100644
index 6584d64e94ba..000000000000
--- a/pkgs/applications/networking/instant-messengers/kdeltachat/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  fetchFromSourcehut,
-  cmake,
-  extra-cmake-modules,
-  pkg-config,
-  kirigami2,
-  libdeltachat,
-  qtbase,
-  qtimageformats,
-  qtmultimedia,
-  qtwebengine,
-  rustPlatform,
-}:
-
-let
-  libdeltachat' = libdeltachat.overrideAttrs rec {
-    version = "1.155.6";
-    src = fetchFromGitHub {
-      owner = "chatmail";
-      repo = "core";
-      tag = "v${version}";
-      hash = "sha256-d7EmmyLSJjFIZM1j6LP8f4WnXiptNTAqOdJD/oPL02Y=";
-    };
-    cargoDeps = rustPlatform.fetchCargoVendor {
-      pname = "deltachat-core-rust";
-      inherit version src;
-      hash = "sha256-E01aEzNi06LQntrlA+342a8Nl5API6v7HbdmuKpfajs=";
-    };
-  };
-in
-mkDerivation {
-  pname = "kdeltachat";
-  version = "unstable-2024-01-14";
-
-  src = fetchFromSourcehut {
-    owner = "~link2xt";
-    repo = "kdeltachat";
-    rev = "d61a01c2d6d5bdcc9ca500b466ed42689b2bd5c6";
-    hash = "sha256-KmL3ODXPi1c8C5z2ySHg0vA5Vg/dZumDZTbpxkzf7A4=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-  ];
-
-  buildInputs = [
-    kirigami2
-    libdeltachat'
-    qtimageformats
-    qtmultimedia
-    qtwebengine
-  ];
-
-  # needed for qmlplugindump to work
-  QT_PLUGIN_PATH = "${qtbase.bin}/${qtbase.qtPluginPrefix}";
-  QML2_IMPORT_PATH = lib.concatMapStringsSep ":" (lib: "${lib}/${qtbase.qtQmlPrefix}") [
-    kirigami2
-    qtmultimedia
-  ];
-
-  meta = with lib; {
-    description = "Delta Chat client using Kirigami framework";
-    mainProgram = "kdeltachat";
-    homepage = "https://git.sr.ht/~link2xt/kdeltachat";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dotlambda ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/kd/kdeltachat/package.nix b/pkgs/by-name/kd/kdeltachat/package.nix
new file mode 100644
index 000000000000..ff2ab0db040f
--- /dev/null
+++ b/pkgs/by-name/kd/kdeltachat/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchFromSourcehut,
+  cmake,
+  extra-cmake-modules,
+  pkg-config,
+  libdeltachat,
+  libsForQt5,
+  rustPlatform,
+  stdenv,
+}:
+
+let
+  libdeltachat' = libdeltachat.overrideAttrs rec {
+    version = "1.155.6";
+    src = fetchFromGitHub {
+      owner = "chatmail";
+      repo = "core";
+      tag = "v${version}";
+      hash = "sha256-d7EmmyLSJjFIZM1j6LP8f4WnXiptNTAqOdJD/oPL02Y=";
+    };
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      pname = "deltachat-core-rust";
+      inherit version src;
+      hash = "sha256-E01aEzNi06LQntrlA+342a8Nl5API6v7HbdmuKpfajs=";
+    };
+  };
+  inherit (libsForQt5)
+    kirigami2
+    qtbase
+    qtimageformats
+    qtmultimedia
+    qtwebengine
+    wrapQtAppsHook
+    ;
+in
+stdenv.mkDerivation {
+  pname = "kdeltachat";
+  version = "unstable-2024-01-14";
+
+  src = fetchFromSourcehut {
+    owner = "~link2xt";
+    repo = "kdeltachat";
+    rev = "d61a01c2d6d5bdcc9ca500b466ed42689b2bd5c6";
+    hash = "sha256-KmL3ODXPi1c8C5z2ySHg0vA5Vg/dZumDZTbpxkzf7A4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kirigami2
+    libdeltachat'
+    qtimageformats
+    qtmultimedia
+    qtwebengine
+  ];
+
+  # needed for qmlplugindump to work
+  QT_PLUGIN_PATH = "${qtbase.bin}/${qtbase.qtPluginPrefix}";
+  QML2_IMPORT_PATH = lib.concatMapStringsSep ":" (lib: "${lib}/${qtbase.qtQmlPrefix}") [
+    kirigami2
+    qtmultimedia
+  ];
+
+  meta = with lib; {
+    description = "Delta Chat client using Kirigami framework";
+    mainProgram = "kdeltachat";
+    homepage = "https://git.sr.ht/~link2xt/kdeltachat";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dotlambda ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4d72af0de67..85ec6cf9ea92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13019,8 +13019,6 @@ with pkgs;
 
   kaidan = kdePackages.callPackage ../applications/networking/instant-messengers/kaidan { };
 
-  kdeltachat = libsForQt5.callPackage ../applications/networking/instant-messengers/kdeltachat { };
-
   kexi = libsForQt5.callPackage ../applications/office/kexi { };
 
   kgraphviewer = libsForQt5.callPackage ../applications/graphics/kgraphviewer { };

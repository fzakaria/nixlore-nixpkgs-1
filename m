From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] librecad: adopt, modernize, migrate to by-name
Date: Sun, 05 Jan 2025 00:42:52 +0000
Message-ID: <371016.patch.0b07ca72c25e@nixpkgs.nixlore.dev>
In-Reply-To: <371016@nixpkgs.nixlore.dev>
References: <371016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371016/commits/0b07ca72c25ec9f89ad77bc02850df242dce7e45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/librecad/default.nix | 78 ---------------------
 pkgs/by-name/li/librecad/package.nix        | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 72 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/applications/misc/librecad/default.nix
 create mode 100644 pkgs/by-name/li/librecad/package.nix

diff --git a/pkgs/applications/misc/librecad/default.nix b/pkgs/applications/misc/librecad/default.nix
deleted file mode 100644
index b65d8a6f7d9a..000000000000
--- a/pkgs/applications/misc/librecad/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  boost,
-  fetchFromGitHub,
-  installShellFiles,
-  mkDerivation,
-  muparser,
-  pkg-config,
-  qmake,
-  qtbase,
-  qtsvg,
-  qttools,
-  runtimeShell,
-}:
-
-mkDerivation rec {
-  pname = "librecad";
-  version = "2.2.1";
-
-  src = fetchFromGitHub {
-    owner = "LibreCAD";
-    repo = "LibreCAD";
-    rev = version;
-    sha256 = "sha256-GBn4lduzaKWEWzeTNjC9TpioSouVj+jVl32PLjc8FBc=";
-  };
-
-  buildInputs = [
-    boost
-    muparser
-    qtbase
-    qtsvg
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-    pkg-config
-    qmake
-    qttools
-  ];
-
-  qmakeFlags = [
-    "MUPARSER_DIR=${muparser}"
-    "BOOST_DIR=${boost.dev}"
-  ];
-
-  postPatch = ''
-    substituteInPlace scripts/postprocess-unix.sh \
-      --replace /bin/sh ${runtimeShell}
-
-    substituteInPlace librecad/src/main/qc_applicationwindow.cpp \
-      --replace __DATE__ 0
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 -t $out/bin                unix/{librecad,ttf2lff}
-    install -Dm444 -t $out/share/applications desktop/librecad.desktop
-    install -Dm644 -t $out/share/pixmaps      librecad/res/main/librecad.png
-    install -Dm444 desktop/librecad.sharedmimeinfo $out/share/mime/packages/librecad.xml
-    install -Dm444 desktop/graphics_icons_and_splash/Icon\ LibreCAD/Icon_Librecad.svg \
-      $out/share/icons/hicolor/scalable/apps/librecad.svg
-
-    installManPage desktop/librecad.?
-
-    cp -R unix/resources $out/share/librecad
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "2D CAD package based on Qt";
-    homepage = "https://librecad.org";
-    license = licenses.gpl2Only;
-    maintainers = [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/li/librecad/package.nix b/pkgs/by-name/li/librecad/package.nix
new file mode 100644
index 000000000000..0271f26f7a61
--- /dev/null
+++ b/pkgs/by-name/li/librecad/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  boost,
+  fetchFromGitHub,
+  installShellFiles,
+  muparser,
+  pkg-config,
+  qt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "librecad";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "LibreCAD";
+    repo = "LibreCAD";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GBn4lduzaKWEWzeTNjC9TpioSouVj+jVl32PLjc8FBc=";
+  };
+
+  buildInputs = [
+    boost
+    muparser
+    qt5.qtbase
+    qt5.qtsvg
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+    qt5.qmake
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
+
+  qmakeFlags = [
+    "MUPARSER_DIR=${muparser}"
+    "BOOST_DIR=${boost.dev}"
+  ];
+
+  postPatch = ''
+    substituteInPlace librecad/src/main/qc_applicationwindow.cpp \
+      --replace-warn __DATE__ 0
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 -t $out/bin                unix/{librecad,ttf2lff}
+    install -Dm444 -t $out/share/applications desktop/librecad.desktop
+    install -Dm644 -t $out/share/pixmaps      librecad/res/main/librecad.png
+    install -Dm444 desktop/librecad.sharedmimeinfo $out/share/mime/packages/librecad.xml
+    install -Dm444 desktop/graphics_icons_and_splash/Icon\ LibreCAD/Icon_Librecad.svg \
+      $out/share/icons/hicolor/scalable/apps/librecad.svg
+
+    installManPage desktop/librecad.?
+
+    cp -R unix/resources $out/share/librecad
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "2D CAD package based on Qt";
+    homepage = "https://librecad.org";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6673f2f0f2df..da09af2b79f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14272,8 +14272,6 @@ with pkgs;
 
   libkiwix = callPackage ../applications/misc/kiwix/lib.nix { };
 
-  librecad = libsForQt5.callPackage ../applications/misc/librecad { };
-
   libreoffice-bin = callPackage ../applications/office/libreoffice/darwin { };
 
   libreoffice = hiPrio libreoffice-still;

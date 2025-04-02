From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zint: move to by-name
Date: Wed, 02 Apr 2025 22:40:53 +0000
Message-ID: <395614.patch.767cfab0859b@nixpkgs.nixlore.dev>
In-Reply-To: <395614@nixpkgs.nixlore.dev>
References: <395614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395614/commits/767cfab0859b8583c6ed72a8ca8e170a2b714686
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zint/package.nix            | 81 ++++++++++++++++++++
 pkgs/development/libraries/zint/default.nix | 84 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 81 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/by-name/zi/zint/package.nix
 delete mode 100644 pkgs/development/libraries/zint/default.nix

diff --git a/pkgs/by-name/zi/zint/package.nix b/pkgs/by-name/zi/zint/package.nix
new file mode 100644
index 000000000000..f38c6277bf56
--- /dev/null
+++ b/pkgs/by-name/zi/zint/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  libpng,
+  qt6,
+  versionCheckHook,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zint";
+  version = "2.15.0";
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "zint";
+    repo = "zint";
+    tag = finalAttrs.version;
+    hash = "sha256-+dXIU66HIS2mE0pa99UemMMFBGCYjupUX8P7q3G7Nis=";
+  };
+
+  postPatch = ''
+    # Fix cmake file installation
+    # https://github.com/zint/zint/pull/8
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'DESTINATION "''${CMAKE_INSTALL_DATADIR}/zint"' 'DESTINATION lib/cmake/zint'
+    substituteInPlace backend/CMakeLists.txt \
+      --replace-fail 'DESTINATION "''${CMAKE_INSTALL_DATADIR}/zint"' 'DESTINATION lib/cmake/zint'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qttools
+  ];
+
+  propagatedBuildInputs = [
+    libpng
+    zlib
+  ];
+
+  cmakeFlags = [ (lib.cmakeBool "ZINT_QT6" true) ];
+
+  doInstallCheck = true;
+  nativeCheckInputs = [ versionCheckHook ];
+
+  postInstall = ''
+    install -Dm644 -t $out/share/applications $src/zint-qt.desktop
+    install -Dm644 -t $out/share/pixmaps $src/zint-qt.png
+    install -Dm644 -t $out/share/icons/hicolor/scalable/apps $src/frontend_qt/images/scalable/zint-qt.svg
+  '';
+
+  meta = with lib; {
+    description = "Barcode generating tool and library";
+    longDescription = ''
+      The Zint project aims to provide a complete cross-platform open source
+      barcode generating solution. The package currently consists of a Qt based
+      GUI, a CLI command line executable and a library with an API to allow
+      developers access to the capabilities of Zint.
+    '';
+    homepage = "https://www.zint.org.uk";
+    changelog = "https://github.com/zint/zint/blob/${finalAttrs.src.rev}/ChangeLog";
+    license = licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.azahi ];
+    platforms = platforms.all;
+    mainProgram = "zint";
+  };
+})
diff --git a/pkgs/development/libraries/zint/default.nix b/pkgs/development/libraries/zint/default.nix
deleted file mode 100644
index 2b5e89f38c33..000000000000
--- a/pkgs/development/libraries/zint/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  ninja,
-  libpng,
-  qtbase,
-  qtsvg,
-  qttools,
-  versionCheckHook,
-  wrapQtAppsHook,
-  zlib,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zint";
-  version = "2.15.0";
-
-  outputs = [
-    "out"
-    "lib"
-    "dev"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "zint";
-    repo = "zint";
-    tag = finalAttrs.version;
-    hash = "sha256-+dXIU66HIS2mE0pa99UemMMFBGCYjupUX8P7q3G7Nis=";
-  };
-
-  postPatch = ''
-    # Fix cmake file installation
-    # https://github.com/zint/zint/pull/8
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'DESTINATION "''${CMAKE_INSTALL_DATADIR}/zint"' 'DESTINATION lib/cmake/zint'
-    substituteInPlace backend/CMakeLists.txt \
-      --replace-fail 'DESTINATION "''${CMAKE_INSTALL_DATADIR}/zint"' 'DESTINATION lib/cmake/zint'
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtsvg
-    qttools
-  ];
-
-  propagatedBuildInputs = [
-    libpng
-    zlib
-  ];
-
-  cmakeFlags = [ (lib.cmakeBool "ZINT_QT6" true) ];
-
-  doInstallCheck = true;
-  nativeCheckInputs = [ versionCheckHook ];
-
-  postInstall = ''
-    install -Dm644 -t $out/share/applications $src/zint-qt.desktop
-    install -Dm644 -t $out/share/pixmaps $src/zint-qt.png
-    install -Dm644 -t $out/share/icons/hicolor/scalable/apps $src/frontend_qt/images/scalable/zint-qt.svg
-  '';
-
-  meta = with lib; {
-    description = "Barcode generating tool and library";
-    longDescription = ''
-      The Zint project aims to provide a complete cross-platform open source
-      barcode generating solution. The package currently consists of a Qt based
-      GUI, a CLI command line executable and a library with an API to allow
-      developers access to the capabilities of Zint.
-    '';
-    homepage = "https://www.zint.org.uk";
-    changelog = "https://github.com/zint/zint/blob/${finalAttrs.src.rev}/ChangeLog";
-    license = licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.azahi ];
-    platforms = platforms.all;
-    mainProgram = "zint";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01cee5c744ab..e85c168d4f72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5765,8 +5765,6 @@ with pkgs;
   zpaq = callPackage ../tools/archivers/zpaq { };
   zpaqd = callPackage ../tools/archivers/zpaq/zpaqd.nix { };
 
-  zint = qt6Packages.callPackage ../development/libraries/zint { };
-
   zstd = callPackage ../tools/compression/zstd {
     cmake = buildPackages.cmakeMinimal;
   };

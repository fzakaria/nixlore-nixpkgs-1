From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yacreader: fix darwin build
Date: Thu, 22 May 2025 08:45:38 +0000
Message-ID: <409676.patch.615f70340349@nixpkgs.nixlore.dev>
In-Reply-To: <409676@nixpkgs.nixlore.dev>
References: <409676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409676/commits/615f70340349d16468896db9a9647c057c46a089
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 032bd9d01319b8d340c9b003a75e77a09f5e0d3a)
---
 .../darwin-unarr-use-pkg-config.patch         | 13 ++++
 .../graphics/yacreader/default.nix            | 72 ++++++++++++++-----
 2 files changed, 66 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/applications/graphics/yacreader/darwin-unarr-use-pkg-config.patch

diff --git a/pkgs/applications/graphics/yacreader/darwin-unarr-use-pkg-config.patch b/pkgs/applications/graphics/yacreader/darwin-unarr-use-pkg-config.patch
new file mode 100644
index 000000000000..dff2b69df514
--- /dev/null
+++ b/pkgs/applications/graphics/yacreader/darwin-unarr-use-pkg-config.patch
@@ -0,0 +1,13 @@
+diff --git a/compressed_archive/unarr/unarr-wrapper.pri b/compressed_archive/unarr/unarr-wrapper.pri
+index 0115267..5d3d6f5 100644
+--- a/compressed_archive/unarr/unarr-wrapper.pri
++++ b/compressed_archive/unarr/unarr-wrapper.pri
+@@ -6,7 +6,7 @@ HEADERS += $$PWD/extract_delegate.h \
+ 
+ SOURCES += $$PWD/compressed_archive.cpp
+ 
+-if(mingw|unix):!macx:!contains(QT_CONFIG, no-pkg-config):packagesExist(libunarr) {
++if(mingw|unix):!contains(QT_CONFIG, no-pkg-config):packagesExist(libunarr) {
+   message(Using system provided unarr installation found by pkg-config.)
+   CONFIG += link_pkgconfig
+   PKGCONFIG += libunarr
diff --git a/pkgs/applications/graphics/yacreader/default.nix b/pkgs/applications/graphics/yacreader/default.nix
index 33a06d30ec71..f47f5a0a022f 100644
--- a/pkgs/applications/graphics/yacreader/default.nix
+++ b/pkgs/applications/graphics/yacreader/default.nix
@@ -2,11 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  libGLU,
+  libunarr,
   libsForQt5,
-  poppler,
   pkg-config,
-  libunarr,
-  libGLU,
 }:
 
 stdenv.mkDerivation rec {
@@ -15,28 +14,63 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "YACReader";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-5vCjr8WRwa7Q/84Itgg07K1CJKGnWA1z53et2IxxReE=";
+    repo = "yacreader";
+    tag = version;
+    hash = "sha256-5vCjr8WRwa7Q/84Itgg07K1CJKGnWA1z53et2IxxReE=";
   };
 
+  patches = [
+    # make the unarr backend logic use pkg-config even on Darwin
+    ./darwin-unarr-use-pkg-config.patch
+  ];
+
+  qmakeFlags = [
+    # force unarr backend on all platforms
+    "CONFIG+=unarr"
+  ];
+
   nativeBuildInputs = [
     libsForQt5.qmake
-    pkg-config
+    libsForQt5.qttools # for translations
     libsForQt5.wrapQtAppsHook
+    pkg-config
   ];
-  buildInputs = [
-    libunarr
-    libGLU
-    libsForQt5.poppler
-    libsForQt5.qtmultimedia
-    libsForQt5.qtscript
-  ];
-  propagatedBuildInputs = [
-    libsForQt5.qtquickcontrols2
-    libsForQt5.qtgraphicaleffects
-    libsForQt5.qtdeclarative
-  ];
+
+  buildInputs =
+    [
+      libGLU
+      libsForQt5.poppler
+      libsForQt5.qtgraphicaleffects # imported, but not declared as a dependency
+      libsForQt5.qtmultimedia
+      libsForQt5.qtquickcontrols2
+      libunarr
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libsForQt5.qtmacextras # can be removed when using qt6
+    ];
+
+  # custom Darwin install instructions taken from the upsteam compileOSX.sh script
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+
+    mkdir -p "$out"/Applications
+
+    cp -r YACReader/YACReader.app "$out"/Applications/
+    cp -r YACReaderLibrary/YACReaderLibrary.app "$out"/Applications/
+    cp -r YACReaderLibraryServer/YACReaderLibraryServer.app "$out"/Applications/
+
+    cp -r release/server "$out"/Applications/YACReaderLibrary.app/Contents/MacOS/
+    cp -r release/server "$out"/Applications/YACReaderLibraryServer.app/Contents/MacOS/
+    cp -r release/languages "$out"/Applications/YACReader.app/Contents/MacOS/
+    cp -r release/languages "$out"/Applications/YACReaderLibrary.app/Contents/MacOS/
+    cp -r release/languages "$out"/Applications/YACReaderLibraryServer.app/Contents/MacOS/
+
+    makeWrapper "$out"/Applications/YACReader.app/Contents/MacOS/YACReader "$out/bin/YACReader"
+    makeWrapper "$out"/Applications/YACReaderLibrary.app/Contents/MacOS/YACReaderLibrary "$out/bin/YACReaderLibrary"
+    makeWrapper "$out"/Applications/YACReaderLibraryServer.app/Contents/MacOS/YACReaderLibraryServer "$out/bin/YACReaderLibraryServer"
+
+    runHook postInstall
+  '';
 
   meta = {
     description = "Comic reader for cross-platform reading and managing your digital comic collection";

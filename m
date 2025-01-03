From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] rstudio: format with nixfmt
Date: Fri, 03 Jan 2025 23:55:25 +0000
Message-ID: <370755.patch.e7ff77d1264a@nixpkgs.nixlore.dev>
In-Reply-To: <370755@nixpkgs.nixlore.dev>
References: <370755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370755/commits/e7ff77d1264a41febd148c9a9120e6bc53536acd
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix | 274 ++++++++++--------
 1 file changed, 159 insertions(+), 115 deletions(-)

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index ff0c468fc509..4ef6e6951298 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -1,38 +1,39 @@
-{ lib
-, stdenv
-, mkDerivation
-, fetchurl
-, fetchFromGitHub
-, makeDesktopItem
-, copyDesktopItems
-, cmake
-, boost183
-, zlib
-, openssl
-, R
-, qtbase
-, qtxmlpatterns
-, qtsensors
-, qtwebengine
-, qtwebchannel
-, quarto
-, libuuid
-, hunspellDicts
-, unzip
-, ant
-, jdk
-, gnumake
-, pandoc
-, llvmPackages
-, yaml-cpp
-, soci
-, postgresql
-, nodejs
-, qmake
-, server ? false # build server version
-, sqlite
-, pam
-, nixosTests
+{
+  lib,
+  stdenv,
+  mkDerivation,
+  fetchurl,
+  fetchFromGitHub,
+  makeDesktopItem,
+  copyDesktopItems,
+  cmake,
+  boost183,
+  zlib,
+  openssl,
+  R,
+  qtbase,
+  qtxmlpatterns,
+  qtsensors,
+  qtwebengine,
+  qtwebchannel,
+  quarto,
+  libuuid,
+  hunspellDicts,
+  unzip,
+  ant,
+  jdk,
+  gnumake,
+  pandoc,
+  llvmPackages,
+  yaml-cpp,
+  soci,
+  postgresql,
+  nodejs,
+  qmake,
+  server ? false, # build server version
+  sqlite,
+  pam,
+  nixosTests,
 }:
 
 let
@@ -41,9 +42,7 @@ let
   RSTUDIO_VERSION_MAJOR = lib.versions.major version;
   RSTUDIO_VERSION_MINOR = lib.versions.minor version;
   RSTUDIO_VERSION_PATCH = lib.versions.patch version;
-  RSTUDIO_VERSION_SUFFIX = "+" + toString (
-    lib.tail (lib.splitString "+" version)
-  );
+  RSTUDIO_VERSION_SUFFIX = "+" + toString (lib.tail (lib.splitString "+" version));
 
   src = fetchFromGitHub {
     owner = "rstudio";
@@ -75,54 +74,73 @@ let
 
   description = "Set of integrated tools for the R language";
 in
-(if server then stdenv.mkDerivation else mkDerivation)
-  (rec {
-    inherit pname version src RSTUDIO_VERSION_MAJOR RSTUDIO_VERSION_MINOR RSTUDIO_VERSION_PATCH RSTUDIO_VERSION_SUFFIX;
-
-    nativeBuildInputs = [
-      cmake
-      unzip
-      ant
-      jdk
-      pandoc
-      nodejs
-    ] ++ lib.optionals (!server) [
-      copyDesktopItems
-    ];
+(if server then stdenv.mkDerivation else mkDerivation) (
+  rec {
+    inherit
+      pname
+      version
+      src
+      RSTUDIO_VERSION_MAJOR
+      RSTUDIO_VERSION_MINOR
+      RSTUDIO_VERSION_PATCH
+      RSTUDIO_VERSION_SUFFIX
+      ;
 
-    buildInputs = [
-      boost183
-      zlib
-      openssl
-      R
-      libuuid
-      yaml-cpp
-      soci
-      postgresql
-      quarto
-    ] ++ (if server then [
-      sqlite.dev
-      pam
-    ] else [
-      qtbase
-      qtxmlpatterns
-      qtsensors
-      qtwebengine
-      qtwebchannel
-    ]);
-
-    cmakeFlags = [
-      "-DRSTUDIO_TARGET=${if server then "Server" else "Desktop"}"
-      "-DRSTUDIO_USE_SYSTEM_SOCI=ON"
-      "-DRSTUDIO_USE_SYSTEM_BOOST=ON"
-      "-DRSTUDIO_USE_SYSTEM_YAML_CPP=ON"
-      "-DRSTUDIO_DISABLE_CHECK_FOR_UPDATES=ON"
-      "-DQUARTO_ENABLED=TRUE"
-      "-DPANDOC_VERSION=${pandoc.version}"
-      "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/lib/rstudio"
-    ] ++ lib.optionals (!server) [
-      "-DQT_QMAKE_EXECUTABLE=${qmake}/bin/qmake"
-    ];
+    nativeBuildInputs =
+      [
+        cmake
+        unzip
+        ant
+        jdk
+        pandoc
+        nodejs
+      ]
+      ++ lib.optionals (!server) [
+        copyDesktopItems
+      ];
+
+    buildInputs =
+      [
+        boost183
+        zlib
+        openssl
+        R
+        libuuid
+        yaml-cpp
+        soci
+        postgresql
+        quarto
+      ]
+      ++ (
+        if server then
+          [
+            sqlite.dev
+            pam
+          ]
+        else
+          [
+            qtbase
+            qtxmlpatterns
+            qtsensors
+            qtwebengine
+            qtwebchannel
+          ]
+      );
+
+    cmakeFlags =
+      [
+        "-DRSTUDIO_TARGET=${if server then "Server" else "Desktop"}"
+        "-DRSTUDIO_USE_SYSTEM_SOCI=ON"
+        "-DRSTUDIO_USE_SYSTEM_BOOST=ON"
+        "-DRSTUDIO_USE_SYSTEM_YAML_CPP=ON"
+        "-DRSTUDIO_DISABLE_CHECK_FOR_UPDATES=ON"
+        "-DQUARTO_ENABLED=TRUE"
+        "-DPANDOC_VERSION=${pandoc.version}"
+        "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/lib/rstudio"
+      ]
+      ++ lib.optionals (!server) [
+        "-DQT_QMAKE_EXECUTABLE=${qmake}/bin/qmake"
+      ];
 
     # Hack RStudio to only use the input R and provided libclang.
     patches = [
@@ -162,32 +180,31 @@ in
     # These dicts contain identically-named dict files, so we only keep the
     # -large versions in case of clashes
     largeDicts = lib.filter (d: lib.hasInfix "-large-wordlist" d.name) hunspellDictionaries;
-    otherDicts = lib.filter
-      (d: !(lib.hasAttr "dictFileName" d &&
-        lib.elem d.dictFileName (map (d: d.dictFileName) largeDicts)))
-      hunspellDictionaries;
+    otherDicts = lib.filter (
+      d: !(lib.hasAttr "dictFileName" d && lib.elem d.dictFileName (map (d: d.dictFileName) largeDicts))
+    ) hunspellDictionaries;
     dictionaries = largeDicts ++ otherDicts;
 
     preConfigure = ''
-      mkdir dependencies/dictionaries
-      for dict in ${builtins.concatStringsSep " " dictionaries}; do
-        for i in "$dict/share/hunspell/"*; do
-          ln -s $i dependencies/dictionaries/
-        done
-      done
+       mkdir dependencies/dictionaries
+       for dict in ${builtins.concatStringsSep " " dictionaries}; do
+         for i in "$dict/share/hunspell/"*; do
+           ln -s $i dependencies/dictionaries/
+         done
+       done
 
-      unzip -q ${mathJaxSrc} -d dependencies/mathjax-27
+       unzip -q ${mathJaxSrc} -d dependencies/mathjax-27
 
-     # As of Chocolate Cosmos, node 18.20.3 is used for runtime
-     # 18.18.2 is still used for build
-     # see https://github.com/rstudio/rstudio/commit/facb5cf1ab38fe77813aaf36590804e4f865d780
-     mkdir -p dependencies/common/node/18.20.3
+      # As of Chocolate Cosmos, node 18.20.3 is used for runtime
+      # 18.18.2 is still used for build
+      # see https://github.com/rstudio/rstudio/commit/facb5cf1ab38fe77813aaf36590804e4f865d780
+      mkdir -p dependencies/common/node/18.20.3
 
-      mkdir -p dependencies/pandoc/${pandoc.version}
-      cp ${pandoc}/bin/pandoc dependencies/pandoc/${pandoc.version}/pandoc
+       mkdir -p dependencies/pandoc/${pandoc.version}
+       cp ${pandoc}/bin/pandoc dependencies/pandoc/${pandoc.version}/pandoc
 
-      cp -r ${rsconnectSrc} dependencies/rsconnect
-      ( cd dependencies && ${R}/bin/R CMD build -d --no-build-vignettes rsconnect )
+       cp -r ${rsconnectSrc} dependencies/rsconnect
+       ( cd dependencies && ${R}/bin/R CMD build -d --no-build-vignettes rsconnect )
     '';
 
     postInstall = ''
@@ -198,9 +215,12 @@ in
         ln $out/lib/rstudio/rstudio.png $out/share/icons/hicolor/48x48/apps
       ''}
 
-      for f in {${if server
-        then "crash-handler-proxy,postback,r-ldpath,rpostback,rserver,rserver-pam,rsession,rstudio-server"
-        else "diagnostics,rpostback,rstudio"}}; do
+      for f in {${
+        if server then
+          "crash-handler-proxy,postback,r-ldpath,rpostback,rserver,rserver-pam,rsession,rstudio-server"
+        else
+          "diagnostics,rpostback,rstudio"
+      }}; do
         ln -s $out/lib/rstudio/bin/$f $out/bin
       done
 
@@ -216,16 +236,22 @@ in
       inherit description;
       homepage = "https://www.rstudio.com/";
       license = lib.licenses.agpl3Only;
-      maintainers = with lib.maintainers; [ ciil cfhammill ];
+      maintainers = with lib.maintainers; [
+        ciil
+        cfhammill
+      ];
       mainProgram = "rstudio" + lib.optionalString server "-server";
       platforms = lib.platforms.linux;
     };
 
     passthru = {
       inherit server;
-      tests = { inherit (nixosTests) rstudio-server; };
+      tests = {
+        inherit (nixosTests) rstudio-server;
+      };
     };
-  } // lib.optionalAttrs (!server) {
+  }
+  // lib.optionalAttrs (!server) {
     qtWrapperArgs = [
       "--suffix PATH : ${lib.makeBinPath [ gnumake ]}"
     ];
@@ -240,11 +266,29 @@ in
         comment = description;
         categories = [ "Development" ];
         mimeTypes = [
-          "text/x-r-source" "text/x-r" "text/x-R" "text/x-r-doc" "text/x-r-sweave" "text/x-r-markdown"
-          "text/x-r-html" "text/x-r-presentation" "application/x-r-data" "application/x-r-project"
-          "text/x-r-history" "text/x-r-profile" "text/x-tex" "text/x-markdown" "text/html"
-          "text/css" "text/javascript" "text/x-chdr" "text/x-csrc" "text/x-c++hdr" "text/x-c++src"
+          "text/x-r-source"
+          "text/x-r"
+          "text/x-R"
+          "text/x-r-doc"
+          "text/x-r-sweave"
+          "text/x-r-markdown"
+          "text/x-r-html"
+          "text/x-r-presentation"
+          "application/x-r-data"
+          "application/x-r-project"
+          "text/x-r-history"
+          "text/x-r-profile"
+          "text/x-tex"
+          "text/x-markdown"
+          "text/html"
+          "text/css"
+          "text/javascript"
+          "text/x-chdr"
+          "text/x-csrc"
+          "text/x-c++hdr"
+          "text/x-c++src"
         ];
       })
     ];
-  })
+  }
+)

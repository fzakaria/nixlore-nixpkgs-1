From: "SirYwell" <hannesgreule@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] format
Date: Sun, 13 Oct 2024 09:42:18 +0000
Message-ID: <348225.patch.03a7f5da16a8@nixpkgs.nixlore.dev>
In-Reply-To: <348225@nixpkgs.nixlore.dev>
References: <348225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348225/commits/03a7f5da16a89bef061babdefaf1eeadfc6ea0d0
X-GitHub-Login: SirYwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/23.nix     | 266 ++++++++++--------
 .../compilers/openjdk/openjfx/23/default.nix  |  75 +++--
 pkgs/development/compilers/zulu/23.nix        |  84 +++---
 3 files changed, 237 insertions(+), 188 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/23.nix b/pkgs/development/compilers/openjdk/23.nix
index bf6915eade1c..1c6db78cb5d7 100644
--- a/pkgs/development/compilers/openjdk/23.nix
+++ b/pkgs/development/compilers/openjdk/23.nix
@@ -1,48 +1,49 @@
-{ stdenv
-, lib
-, fetchurl
-, fetchpatch
-, fetchFromGitHub
-, pkg-config
-, autoconf
-, cpio
-, file
-, which
-, unzip
-, zip
-, perl
-, cups
-, freetype
-, alsa-lib
-, libjpeg
-, giflib
-, libpng
-, zlib
-, lcms2
-, libX11
-, libICE
-, libXrender
-, libXext
-, libXt
-, libXtst
-, libXi
-, libXinerama
-, libXcursor
-, libXrandr
-, fontconfig
-, openjdk23-bootstrap
-, ensureNewerSourcesForZipFilesHook
-, setJavaClassPath
+{
+  stdenv,
+  lib,
+  fetchurl,
+  fetchpatch,
+  fetchFromGitHub,
+  pkg-config,
+  autoconf,
+  cpio,
+  file,
+  which,
+  unzip,
+  zip,
+  perl,
+  cups,
+  freetype,
+  alsa-lib,
+  libjpeg,
+  giflib,
+  libpng,
+  zlib,
+  lcms2,
+  libX11,
+  libICE,
+  libXrender,
+  libXext,
+  libXt,
+  libXtst,
+  libXi,
+  libXinerama,
+  libXcursor,
+  libXrandr,
+  fontconfig,
+  openjdk23-bootstrap,
+  ensureNewerSourcesForZipFilesHook,
+  setJavaClassPath,
   # TODO(@sternenseemann): gtk3 fails to evaluate in pkgsCross.ghcjs.buildPackages
   # which should be fixable, this is a no-rebuild workaround for GHC.
-, headless ? stdenv.targetPlatform.isGhcjs
-, enableJavaFX ? false
-, openjfx
-, enableGtk ? true
-, gtk3
-, glib
-, writeShellScript
-, versionCheckHook
+  headless ? stdenv.targetPlatform.isGhcjs,
+  enableJavaFX ? false,
+  openjfx,
+  enableGtk ? true,
+  gtk3,
+  glib,
+  writeShellScript,
+  versionCheckHook,
 }:
 
 let
@@ -71,56 +72,65 @@ stdenv.mkDerivation (finalAttrs: {
     hash = info.hash;
   };
 
-  nativeBuildInputs = [ pkg-config autoconf unzip ensureNewerSourcesForZipFilesHook ];
-  buildInputs = [
-    cpio
-    file
-    which
-    zip
-    perl
-    zlib
-    cups
-    freetype
-    alsa-lib
-    libjpeg
-    giflib
-    libpng
-    zlib
-    lcms2
-    libX11
-    libICE
-    libXrender
-    libXext
-    libXtst
-    libXt
-    libXtst
-    libXi
-    libXinerama
-    libXcursor
-    libXrandr
-    fontconfig
-    openjdk-bootstrap
-  ] ++ lib.optionals (!headless && enableGtk) [
-    gtk3
-    glib
-  ];
-
-  patches = [
-    ./fix-java-home-jdk21.patch
-    ./read-truststore-from-env-jdk10.patch
-    ./increase-javadoc-heap-jdk13.patch
-    ./ignore-LegalNoticeFilePlugin-jdk18.patch
-
-    # Fix build for gnumake-4.4.1:
-    #   https://github.com/openjdk/jdk/pull/12992
-    (fetchpatch {
-      name = "gnumake-4.4.1";
-      url = "https://github.com/openjdk/jdk/commit/9341d135b855cc208d48e47d30cd90aafa354c36.patch";
-      hash = "sha256-Qcm3ZmGCOYLZcskNjj7DYR85R4v07vYvvavrVOYL8vg=";
-    })
-  ] ++ lib.optionals (!headless && enableGtk) [
-    ./swing-use-gtk-jdk13.patch
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    unzip
+    ensureNewerSourcesForZipFilesHook
   ];
+  buildInputs =
+    [
+      cpio
+      file
+      which
+      zip
+      perl
+      zlib
+      cups
+      freetype
+      alsa-lib
+      libjpeg
+      giflib
+      libpng
+      zlib
+      lcms2
+      libX11
+      libICE
+      libXrender
+      libXext
+      libXtst
+      libXt
+      libXtst
+      libXi
+      libXinerama
+      libXcursor
+      libXrandr
+      fontconfig
+      openjdk-bootstrap
+    ]
+    ++ lib.optionals (!headless && enableGtk) [
+      gtk3
+      glib
+    ];
+
+  patches =
+    [
+      ./fix-java-home-jdk21.patch
+      ./read-truststore-from-env-jdk10.patch
+      ./increase-javadoc-heap-jdk13.patch
+      ./ignore-LegalNoticeFilePlugin-jdk18.patch
+
+      # Fix build for gnumake-4.4.1:
+      #   https://github.com/openjdk/jdk/pull/12992
+      (fetchpatch {
+        name = "gnumake-4.4.1";
+        url = "https://github.com/openjdk/jdk/commit/9341d135b855cc208d48e47d30cd90aafa354c36.patch";
+        hash = "sha256-Qcm3ZmGCOYLZcskNjj7DYR85R4v07vYvvavrVOYL8vg=";
+      })
+    ]
+    ++ lib.optionals (!headless && enableGtk) [
+      ./swing-use-gtk-jdk13.patch
+    ];
 
   postPatch = ''
     chmod +x configure
@@ -130,46 +140,52 @@ stdenv.mkDerivation (finalAttrs: {
   # JDK's build system attempts to specifically detect
   # and special-case WSL, and we don't want it to do that,
   # so pass the correct platform names explicitly
-  configurePlatforms = [ "build" "host" ];
-
+  configurePlatforms = [
+    "build"
+    "host"
+  ];
 
   # https://openjdk.org/groups/build/doc/building.html
-  configureFlags = [
-    "--with-boot-jdk=${openjdk-bootstrap.home}"
-    "--with-version-string=${version}"
-    "--with-vendor-version-string=(nix)"
-    "--enable-unlimited-crypto"
-    "--with-native-debug-symbols=internal"
-    "--with-libjpeg=system"
-    "--with-giflib=system"
-    "--with-libpng=system"
-    "--with-zlib=system"
-    "--with-lcms=system"
-    "--with-stdc++lib=dynamic"
-  ]
-  ++ lib.optionals stdenv.cc.isClang [
-    "--with-toolchain-type=clang"
-    # Explicitly tell Clang to compile C++ files as C++, see
-    # https://github.com/NixOS/nixpkgs/issues/150655#issuecomment-1935304859
-    "--with-extra-cxxflags=-xc++"
-  ]
-  ++ lib.optional headless "--enable-headless-only"
-  ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx}";
+  configureFlags =
+    [
+      "--with-boot-jdk=${openjdk-bootstrap.home}"
+      "--with-version-string=${version}"
+      "--with-vendor-version-string=(nix)"
+      "--enable-unlimited-crypto"
+      "--with-native-debug-symbols=internal"
+      "--with-libjpeg=system"
+      "--with-giflib=system"
+      "--with-libpng=system"
+      "--with-zlib=system"
+      "--with-lcms=system"
+      "--with-stdc++lib=dynamic"
+    ]
+    ++ lib.optionals stdenv.cc.isClang [
+      "--with-toolchain-type=clang"
+      # Explicitly tell Clang to compile C++ files as C++, see
+      # https://github.com/NixOS/nixpkgs/issues/150655#issuecomment-1935304859
+      "--with-extra-cxxflags=-xc++"
+    ]
+    ++ lib.optional headless "--enable-headless-only"
+    ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx}";
 
   separateDebugInfo = true;
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
 
-  NIX_LDFLAGS = toString (lib.optionals (!headless) [
-    "-lfontconfig"
-    "-lcups"
-    "-lXinerama"
-    "-lXrandr"
-    "-lmagic"
-  ] ++ lib.optionals (!headless && enableGtk) [
-    "-lgtk-3"
-    "-lgio-2.0"
-  ]);
+  NIX_LDFLAGS = toString (
+    lib.optionals (!headless) [
+      "-lfontconfig"
+      "-lcups"
+      "-lXinerama"
+      "-lXrandr"
+      "-lmagic"
+    ]
+    ++ lib.optionals (!headless && enableGtk) [
+      "-lgtk-3"
+      "-lgio-2.0"
+    ]
+  );
 
   # -j flag is explicitly rejected by the build system:
   #     Error: 'make -jN' is not supported, use 'make JOBS=N'
diff --git a/pkgs/development/compilers/openjdk/openjfx/23/default.nix b/pkgs/development/compilers/openjdk/openjfx/23/default.nix
index 0b62ad9b0cda..c4333fadd9c5 100644
--- a/pkgs/development/compilers/openjdk/openjfx/23/default.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/23/default.nix
@@ -1,26 +1,27 @@
-{ stdenv
-, lib
-, pkgs
-, fetchFromGitHub
-, fetchpatch2
-, writeText
-, openjdk21_headless
-, gradle
-, pkg-config
-, perl
-, cmake
-, gperf
-, gtk2
-, gtk3
-, libXtst
-, libXxf86vm
-, glib
-, alsa-lib
-, ffmpeg_7
-, python3
-, ruby
-, withMedia ? true
-, withWebKit ? false
+{
+  stdenv,
+  lib,
+  pkgs,
+  fetchFromGitHub,
+  fetchpatch2,
+  writeText,
+  openjdk21_headless,
+  gradle,
+  pkg-config,
+  perl,
+  cmake,
+  gperf,
+  gtk2,
+  gtk3,
+  libXtst,
+  libXxf86vm,
+  glib,
+  alsa-lib,
+  ffmpeg_7,
+  python3,
+  ruby,
+  withMedia ? true,
+  withWebKit ? false,
 }:
 
 let
@@ -31,7 +32,8 @@ let
   repover = "${major}${update}${build}";
   jdk = openjdk21_headless;
 
-in stdenv.mkDerivation {
+in
+stdenv.mkDerivation {
   inherit pname;
   version = "${major}${update}${build}";
 
@@ -51,8 +53,24 @@ in stdenv.mkDerivation {
     })
   ];
 
-  buildInputs = [ gtk2 gtk3 libXtst libXxf86vm glib alsa-lib ffmpeg_7 ];
-  nativeBuildInputs = [ gradle perl pkg-config cmake gperf python3 ruby ];
+  buildInputs = [
+    gtk2
+    gtk3
+    libXtst
+    libXxf86vm
+    glib
+    alsa-lib
+    ffmpeg_7
+  ];
+  nativeBuildInputs = [
+    gradle
+    perl
+    pkg-config
+    cmake
+    gperf
+    python3
+    ruby
+  ];
 
   dontUseCmakeConfigure = true;
 
@@ -99,7 +117,10 @@ in stdenv.mkDerivation {
     done
   '';
 
-  disallowedReferences = [ jdk gradle.jdk ];
+  disallowedReferences = [
+    jdk
+    gradle.jdk
+  ];
 
   meta = with lib; {
     homepage = "https://openjdk.org/projects/openjfx/";
diff --git a/pkgs/development/compilers/zulu/23.nix b/pkgs/development/compilers/zulu/23.nix
index 83619ddee425..df4af6a93468 100644
--- a/pkgs/development/compilers/zulu/23.nix
+++ b/pkgs/development/compilers/zulu/23.nix
@@ -1,42 +1,54 @@
-{ callPackage
-, enableJavaFX ? false
-, ...
+{
+  callPackage,
+  enableJavaFX ? false,
+  ...
 }@args:
 
-callPackage ./common.nix ({
-  # Details from https://www.azul.com/downloads/?version=java-23&package=jdk
-  # Note that the latest build may differ by platform
-  dists = {
-    x86_64-linux = {
-      zuluVersion = "23.28.85";
-      jdkVersion = "23.0.0";
-      hash =
-        if enableJavaFX then "sha256-TfkuAYcj+D9P3lZKYcQMah8Y/gfNVnB4kaYyQQNdWkc="
-        else "sha256-byvonJmkVVPwPLuqDPV5FX2A+KKoWn/9hYh+xpHckaI=";
-    };
+callPackage ./common.nix (
+  {
+    # Details from https://www.azul.com/downloads/?version=java-23&package=jdk
+    # Note that the latest build may differ by platform
+    dists = {
+      x86_64-linux = {
+        zuluVersion = "23.28.85";
+        jdkVersion = "23.0.0";
+        hash =
+          if enableJavaFX then
+            "sha256-TfkuAYcj+D9P3lZKYcQMah8Y/gfNVnB4kaYyQQNdWkc="
+          else
+            "sha256-byvonJmkVVPwPLuqDPV5FX2A+KKoWn/9hYh+xpHckaI=";
+      };
 
-    aarch64-linux = {
-      zuluVersion = "23.28.85";
-      jdkVersion = "23.0.0";
-      hash =
-        if enableJavaFX then "sha256-4SQmkt8v2cC4qpDP4I1N/0BXHaEru9Tb1NGFYZRF+rc="
-        else "sha256-7Jc1N3rdawWQ13leYEwN5+GvQCFuGtKzWuL7+dEMnDU=";
-    };
+      aarch64-linux = {
+        zuluVersion = "23.28.85";
+        jdkVersion = "23.0.0";
+        hash =
+          if enableJavaFX then
+            "sha256-4SQmkt8v2cC4qpDP4I1N/0BXHaEru9Tb1NGFYZRF+rc="
+          else
+            "sha256-7Jc1N3rdawWQ13leYEwN5+GvQCFuGtKzWuL7+dEMnDU=";
+      };
 
-    x86_64-darwin = {
-      zuluVersion = "23.28.85";
-      jdkVersion = "23.0.0";
-      hash =
-        if enableJavaFX then "sha256-yVAkX2uDZPe1Jf+tPkal9OBEREsC3xhuPEqXZqmKiLk="
-        else "sha256-R5fB74KPaKaJamjL1LpDGSWn4Qb7K1Z3bldYpa513FY=";
-    };
+      x86_64-darwin = {
+        zuluVersion = "23.28.85";
+        jdkVersion = "23.0.0";
+        hash =
+          if enableJavaFX then
+            "sha256-yVAkX2uDZPe1Jf+tPkal9OBEREsC3xhuPEqXZqmKiLk="
+          else
+            "sha256-R5fB74KPaKaJamjL1LpDGSWn4Qb7K1Z3bldYpa513FY=";
+      };
 
-    aarch64-darwin = {
-      zuluVersion = "23.28.85";
-      jdkVersion = "23.0.0";
-      hash =
-        if enableJavaFX then "sha256-opQSE1QmxsilIlZMKaqzU1b8+m8P8/NrLJXNxlcxQTM="
-        else "sha256-C510C53ijwDjgBDyY9eQ2at6BN9I6HqoNd2jxAlSmv8=";
+      aarch64-darwin = {
+        zuluVersion = "23.28.85";
+        jdkVersion = "23.0.0";
+        hash =
+          if enableJavaFX then
+            "sha256-opQSE1QmxsilIlZMKaqzU1b8+m8P8/NrLJXNxlcxQTM="
+          else
+            "sha256-C510C53ijwDjgBDyY9eQ2at6BN9I6HqoNd2jxAlSmv8=";
+      };
     };
-  };
-} // builtins.removeAttrs args [ "callPackage" ])
+  }
+  // builtins.removeAttrs args [ "callPackage" ]
+)

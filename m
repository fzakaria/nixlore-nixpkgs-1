From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] volk: rename to libvolk
Date: Wed, 20 Dec 2023 15:40:42 +0000
Message-ID: <275668.patch.7175f8ed232e@nixpkgs.nixlore.dev>
In-Reply-To: <275668@nixpkgs.nixlore.dev>
References: <275668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275668/commits/7175f8ed232eb769874cd9de0e931474b89c7bca
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/3.8.nix      | 10 ++--
 pkgs/applications/radio/gnuradio/3.9.nix      |  6 +-
 pkgs/applications/radio/gnuradio/default.nix  |  6 +-
 pkgs/development/libraries/libvolk/2.5.0.nix  | 60 +++++++++++++++++++
 .../development/libraries/libvolk/default.nix | 58 ++++++++++++++++++
 pkgs/development/libraries/volk/2.5.0.nix     | 60 -------------------
 pkgs/development/libraries/volk/default.nix   | 58 ------------------
 pkgs/top-level/all-packages.nix               | 12 ++--
 pkgs/top-level/gnuradio-packages.nix          |  2 +-
 9 files changed, 136 insertions(+), 136 deletions(-)
 create mode 100644 pkgs/development/libraries/libvolk/2.5.0.nix
 create mode 100644 pkgs/development/libraries/libvolk/default.nix
 delete mode 100644 pkgs/development/libraries/volk/2.5.0.nix
 delete mode 100644 pkgs/development/libraries/volk/default.nix

diff --git a/pkgs/applications/radio/gnuradio/3.8.nix b/pkgs/applications/radio/gnuradio/3.8.nix
index 3113915bce8d..06718268be81 100644
--- a/pkgs/applications/radio/gnuradio/3.8.nix
+++ b/pkgs/applications/radio/gnuradio/3.8.nix
@@ -5,7 +5,7 @@
 # Remove gcc and python references
 , removeReferencesTo
 , pkg-config
-, volk
+, libvolk
 , cppunit
 , swig
 , orc
@@ -66,10 +66,10 @@ let
         six
       ];
     };
-    volk = {
+    libvolk = {
       cmakeEnableFlag = "VOLK";
       runtime = [
-        volk
+        libvolk
       ];
     };
     doxygen = {
@@ -258,7 +258,7 @@ stdenv.mkDerivation (finalAttrs: (shared // {
     # Deps that are potentially overridden and are used inside GR plugins - the same version must
     inherit
       boost
-      volk
+      libvolk
     ;
     # Used by many gnuradio modules, the same attribute is present in
     # gnuradio3.10 where there it's spdlog.
@@ -285,7 +285,7 @@ stdenv.mkDerivation (finalAttrs: (shared // {
       "-DLIBGSM_LIBRARIES=${gsm}/lib/libgsm${stdenv.hostPlatform.extensions.sharedLibrary}"
       "-DLIBGSM_INCLUDE_DIRS=${gsm}/include/gsm"
     ]
-    ++ lib.optionals (hasFeature "volk" && volk != null) [
+    ++ lib.optionals (hasFeature "libvolk" && libvolk != null) [
       "-DENABLE_INTERNAL_VOLK=OFF"
     ]
   ;
diff --git a/pkgs/applications/radio/gnuradio/3.9.nix b/pkgs/applications/radio/gnuradio/3.9.nix
index 4d10851b7e13..45b56c8762ed 100644
--- a/pkgs/applications/radio/gnuradio/3.9.nix
+++ b/pkgs/applications/radio/gnuradio/3.9.nix
@@ -4,7 +4,7 @@
 # Remove gcc and python references
 , removeReferencesTo
 , pkg-config
-, volk
+, libvolk
 , cppunit
 , orc
 , boost
@@ -56,7 +56,7 @@ let
         orc
       ];
       runtime = [
-        volk
+        libvolk
         boost
         log4cpp
         mpir
@@ -282,7 +282,7 @@ stdenv.mkDerivation (finalAttrs: (shared // {
     # Deps that are potentially overridden and are used inside GR plugins - the same version must
     inherit
       boost
-      volk
+      libvolk
     ;
     # Used by many gnuradio modules, the same attribute is present in
     # gnuradio3.10 where there it's spdlog.
diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index d1f0a3fd6fb6..312833b5f7d5 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -5,7 +5,7 @@
 # Remove gcc and python references
 , removeReferencesTo
 , pkg-config
-, volk
+, libvolk
 , cppunit
 , orc
 , boost
@@ -59,7 +59,7 @@ let
         orc
       ];
       runtime = [
-        volk
+        libvolk
         boost
         spdlog
         mpir
@@ -302,7 +302,7 @@ stdenv.mkDerivation (finalAttrs: (shared // {
     # Deps that are potentially overridden and are used inside GR plugins - the same version must
     inherit
       boost
-      volk
+      libvolk
     ;
     # Used by many gnuradio modules, the same attribute is present in
     # previous gnuradio versions where there it's log4cpp.
diff --git a/pkgs/development/libraries/libvolk/2.5.0.nix b/pkgs/development/libraries/libvolk/2.5.0.nix
new file mode 100644
index 000000000000..35216cb7e31c
--- /dev/null
+++ b/pkgs/development/libraries/libvolk/2.5.0.nix
@@ -0,0 +1,60 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, python3
+, enableModTool ? true
+, removeReferencesTo
+, fetchpatch
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "volk";
+  # Version 2.5.1 seems to cause a build issue for aarch64-darwin, see:
+  # https://github.com/NixOS/nixpkgs/pull/160152#issuecomment-1043380478A
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "gnuradio";
+    repo = "volk";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-XvX6emv30bSB29EFm6aC+j8NGOxWqHCNv0Hxtdrq/jc=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/macports/macports-ports/e83a55ef196d4283be438c052295b2fc44f3df5b/science/volk/files/patch-cpu_features-add-support-for-ARM64.diff";
+      sha256 = "sha256-MNUntVvKZC4zuQsxGQCItaUaaQ1d31re2qjyPFbySmI=";
+      extraPrefix = "";
+    })
+  ];
+
+  cmakeFlags = lib.optionals (!enableModTool) [
+    "-DENABLE_MODTOOL=OFF"
+  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+    # offset 14335 in1: -1.03372 in2: -1.03371 tolerance was: 1e-05
+    # volk_32f_log2_32f: fail on arch neon
+    "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;qa_volk_32f_log2_32f"
+  ];
+
+  postInstall = lib.optionalString (!stdenv.isDarwin) ''
+    ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libvolk.so)
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    python3
+    python3.pkgs.mako
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "http://libvolk.org/";
+    description = "The Vector Optimized Library of Kernels";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ doronbehar ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/libvolk/default.nix b/pkgs/development/libraries/libvolk/default.nix
new file mode 100644
index 000000000000..02240ac1febf
--- /dev/null
+++ b/pkgs/development/libraries/libvolk/default.nix
@@ -0,0 +1,58 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, python3
+, enableModTool ? true
+, removeReferencesTo
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "volk";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "gnuradio";
+    repo = "volk";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-kI4IuO6TLplo5lLAGIPWQWtePcjIEWB9XaJDA6WlqSg=";
+    fetchSubmodules = true;
+  };
+  patches = [
+    # Remove a failing test
+    (fetchpatch {
+      url = "https://github.com/gnuradio/volk/commit/fe2e4a73480bf2ac2e566052ea682817dddaf61f.patch";
+      hash = "sha256-Vko/Plk7u6UAr32lieU+T9G34Dkg9EW3Noi/NArpRL4=";
+    })
+  ];
+
+  cmakeFlags = lib.optionals (!enableModTool) [
+    "-DENABLE_MODTOOL=OFF"
+  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+    "-DVOLK_CPU_FEATURES=OFF"
+    # offset 17912 in1: -0.0366274 in2: -0.0366173 tolerance was: 1e-05
+    # volk_32f_log2_32f: fail on arch neon
+    "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;qa_volk_32f_log2_32f"
+  ];
+
+  postInstall = lib.optionalString (!stdenv.isDarwin) ''
+    ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libvolk.so)
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    python3
+    python3.pkgs.mako
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "http://libvolk.org/";
+    description = "The Vector Optimized Library of Kernels";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ doronbehar ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/volk/2.5.0.nix b/pkgs/development/libraries/volk/2.5.0.nix
deleted file mode 100644
index 35216cb7e31c..000000000000
--- a/pkgs/development/libraries/volk/2.5.0.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, cmake
-, python3
-, enableModTool ? true
-, removeReferencesTo
-, fetchpatch
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "volk";
-  # Version 2.5.1 seems to cause a build issue for aarch64-darwin, see:
-  # https://github.com/NixOS/nixpkgs/pull/160152#issuecomment-1043380478A
-  version = "2.5.0";
-
-  src = fetchFromGitHub {
-    owner = "gnuradio";
-    repo = "volk";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-XvX6emv30bSB29EFm6aC+j8NGOxWqHCNv0Hxtdrq/jc=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/macports/macports-ports/e83a55ef196d4283be438c052295b2fc44f3df5b/science/volk/files/patch-cpu_features-add-support-for-ARM64.diff";
-      sha256 = "sha256-MNUntVvKZC4zuQsxGQCItaUaaQ1d31re2qjyPFbySmI=";
-      extraPrefix = "";
-    })
-  ];
-
-  cmakeFlags = lib.optionals (!enableModTool) [
-    "-DENABLE_MODTOOL=OFF"
-  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
-    # offset 14335 in1: -1.03372 in2: -1.03371 tolerance was: 1e-05
-    # volk_32f_log2_32f: fail on arch neon
-    "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;qa_volk_32f_log2_32f"
-  ];
-
-  postInstall = lib.optionalString (!stdenv.isDarwin) ''
-    ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libvolk.so)
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    python3
-    python3.pkgs.mako
-  ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    homepage = "http://libvolk.org/";
-    description = "The Vector Optimized Library of Kernels";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ doronbehar ];
-    platforms = platforms.all;
-  };
-})
diff --git a/pkgs/development/libraries/volk/default.nix b/pkgs/development/libraries/volk/default.nix
deleted file mode 100644
index 02240ac1febf..000000000000
--- a/pkgs/development/libraries/volk/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, fetchpatch
-, cmake
-, python3
-, enableModTool ? true
-, removeReferencesTo
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "volk";
-  version = "3.0.0";
-
-  src = fetchFromGitHub {
-    owner = "gnuradio";
-    repo = "volk";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-kI4IuO6TLplo5lLAGIPWQWtePcjIEWB9XaJDA6WlqSg=";
-    fetchSubmodules = true;
-  };
-  patches = [
-    # Remove a failing test
-    (fetchpatch {
-      url = "https://github.com/gnuradio/volk/commit/fe2e4a73480bf2ac2e566052ea682817dddaf61f.patch";
-      hash = "sha256-Vko/Plk7u6UAr32lieU+T9G34Dkg9EW3Noi/NArpRL4=";
-    })
-  ];
-
-  cmakeFlags = lib.optionals (!enableModTool) [
-    "-DENABLE_MODTOOL=OFF"
-  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
-    "-DVOLK_CPU_FEATURES=OFF"
-    # offset 17912 in1: -0.0366274 in2: -0.0366173 tolerance was: 1e-05
-    # volk_32f_log2_32f: fail on arch neon
-    "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;qa_volk_32f_log2_32f"
-  ];
-
-  postInstall = lib.optionalString (!stdenv.isDarwin) ''
-    ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libvolk.so)
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    python3
-    python3.pkgs.mako
-  ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    homepage = "http://libvolk.org/";
-    description = "The Vector Optimized Library of Kernels";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ doronbehar ];
-    platforms = platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5b786d8e828..597802bcffeb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7888,10 +7888,10 @@ with pkgs;
 
   volctl = callPackage ../tools/audio/volctl { };
 
-  volk = if (stdenv.isDarwin && stdenv.isAarch64) then
-    (callPackage ../development/libraries/volk/2.5.0.nix { })
+  libvolk = if (stdenv.isDarwin && stdenv.isAarch64) then
+    (callPackage ../development/libraries/libvolk/2.5.0.nix { })
   else
-    (callPackage ../development/libraries/volk { })
+    (callPackage ../development/libraries/libvolk { })
   ;
 
   vorta = libsForQt5.callPackage ../applications/backup/vorta { };
@@ -31731,7 +31731,7 @@ with pkgs;
   gnuradioMinimal = gnuradio.override {
     doWrap = false;
     unwrapped = gnuradio.unwrapped.override {
-      volk = volk.override {
+      libvolk = libvolk.override {
         # So it will not reference python
         enableModTool = false;
       };
@@ -31764,7 +31764,7 @@ with pkgs;
   gnuradio3_9Minimal = gnuradio.override {
     doWrap = false;
     unwrapped = gnuradio.unwrapped.override {
-      volk = volk.override {
+      libvolk = libvolk.override {
         # So it will not reference python
         enableModTool = false;
       };
@@ -31797,7 +31797,7 @@ with pkgs;
   gnuradio3_8Minimal = gnuradio3_8.override {
     doWrap = false;
     unwrapped = gnuradio3_8.unwrapped.override {
-      volk = volk.override {
+      libvolk = libvolk.override {
         enableModTool = false;
       };
       uhd = uhdMinimal;
diff --git a/pkgs/top-level/gnuradio-packages.nix b/pkgs/top-level/gnuradio-packages.nix
index 08cc25980240..ae1b1af587d9 100644
--- a/pkgs/top-level/gnuradio-packages.nix
+++ b/pkgs/top-level/gnuradio-packages.nix
@@ -18,7 +18,7 @@ let
     inherit (gnuradio)
       # Packages that are potentially overridden and used as deps here.
       boost
-      volk
+      libvolk
       logLib
       python
     ;

From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] lpcnet: Rename from LPCNet
Date: Mon, 05 May 2025 10:54:53 +0000
Message-ID: <404338.patch.4b745cb5ddc1@nixpkgs.nixlore.dev>
In-Reply-To: <404338@nixpkgs.nixlore.dev>
References: <404338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404338/commits/4b745cb5ddc1a31f3cbd587520806fdc0f942584
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codec2/package.nix  |  4 +-
 pkgs/by-name/fr/freedv/package.nix  |  4 +-
 pkgs/by-name/lp/LPCNet/darwin.patch | 13 ------
 pkgs/by-name/lp/LPCNet/package.nix  | 61 -----------------------------
 pkgs/by-name/lp/lpcnet/darwin.patch | 13 ++++++
 pkgs/by-name/lp/lpcnet/package.nix  | 61 +++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix          |  1 +
 7 files changed, 79 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/by-name/lp/LPCNet/darwin.patch
 delete mode 100644 pkgs/by-name/lp/LPCNet/package.nix
 create mode 100644 pkgs/by-name/lp/lpcnet/darwin.patch
 create mode 100644 pkgs/by-name/lp/lpcnet/package.nix

diff --git a/pkgs/by-name/co/codec2/package.nix b/pkgs/by-name/co/codec2/package.nix
index 67c2698fbcce..b7c29445a81c 100644
--- a/pkgs/by-name/co/codec2/package.nix
+++ b/pkgs/by-name/co/codec2/package.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   cmake,
   freedvSupport ? false,
-  LPCNet,
+  lpcnet,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = lib.optionals freedvSupport [
-    LPCNet
+    lpcnet
   ];
 
   # we need to unset these variables from stdenv here and then set their equivalents in the cmake flags
diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
index 30740d3c1f7d..ff04378f9f7e 100644
--- a/pkgs/by-name/fr/freedv/package.nix
+++ b/pkgs/by-name/fr/freedv/package.nix
@@ -11,7 +11,7 @@
   libpulseaudio,
   libsamplerate,
   libsndfile,
-  LPCNet,
+  lpcnet,
   portaudio,
   speexdsp,
   hamlib_4,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     codec2
     libsamplerate
     libsndfile
-    LPCNet
+    lpcnet
     speexdsp
     hamlib_4
     wxGTK32
diff --git a/pkgs/by-name/lp/LPCNet/darwin.patch b/pkgs/by-name/lp/LPCNet/darwin.patch
deleted file mode 100644
index a82ac9b330d5..000000000000
--- a/pkgs/by-name/lp/LPCNet/darwin.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 1600871..1536c55 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -158,7 +158,7 @@ elseif(${SSE} AND (${SSE_PRESENT} OR ${SSE_PRESENT} GREATER 0))
- # AVX and AVX2 machines will also match on SSE
-     message(STATUS "sse processor flags found or enabled.")
-     set(LPCNET_C_PROC_FLAGS -msse4.1)
--elseif(${NEON} AND (${NEON_PRESENT} OR ${NEON_PRESENT} GREATER 0))
-+elseif(${NEON} AND (${NEON_PRESENT} OR ${NEON_PRESENT} GREATER 0) AND NOT APPLE)
-     # RPi / ARM 32bit
-     message(STATUS "neon processor flags found or enabled.")
-     set(LPCNET_C_PROC_FLAGS -mfpu=neon -march=armv8-a -mtune=cortex-a53)
diff --git a/pkgs/by-name/lp/LPCNet/package.nix b/pkgs/by-name/lp/LPCNet/package.nix
deleted file mode 100644
index 3737bec91de2..000000000000
--- a/pkgs/by-name/lp/LPCNet/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  cmake,
-  codec2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "LPCNet";
-  version = "0.5-unstable-2025-01-19";
-
-  src = fetchFromGitHub {
-    owner = "drowe67";
-    repo = "LPCNet";
-    rev = "c8e51ac5e2fe674849cb53e7da44689b572cc246";
-    sha256 = "sha256-0Knoym+deTuFAyJrrD55MijVh6DlhJp3lss66BJUHiA=";
-  };
-
-  patches = [
-    # extracted from https://github.com/drowe67/LPCNet/pull/59
-    ./darwin.patch
-  ];
-
-  passthru = {
-    # Prebuilt neural network model that is needed during the build - can be overwritten
-    nnmodel = fetchurl {
-      url = "http://rowetel.com/downloads/deep/lpcnet_191005_v1.0.tgz";
-      hash = "sha256-UJRAkkdR/dh/+qVoPuPd3ZN69cgzuRBMzOZdUWFJJsg=";
-    };
-  };
-
-  preConfigure = ''
-    mkdir build
-    cp \
-      ${finalAttrs.finalPackage.passthru.nnmodel} \
-      build/${finalAttrs.finalPackage.passthru.nnmodel.name}
-  '';
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    codec2
-  ];
-
-  doCheck = true;
-
-  meta = {
-    description = "Experimental Neural Net speech coding for FreeDV";
-    homepage = "https://github.com/drowe67/LPCNet";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      doronbehar
-      mvs
-    ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/lp/lpcnet/darwin.patch b/pkgs/by-name/lp/lpcnet/darwin.patch
new file mode 100644
index 000000000000..a82ac9b330d5
--- /dev/null
+++ b/pkgs/by-name/lp/lpcnet/darwin.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 1600871..1536c55 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -158,7 +158,7 @@ elseif(${SSE} AND (${SSE_PRESENT} OR ${SSE_PRESENT} GREATER 0))
+ # AVX and AVX2 machines will also match on SSE
+     message(STATUS "sse processor flags found or enabled.")
+     set(LPCNET_C_PROC_FLAGS -msse4.1)
+-elseif(${NEON} AND (${NEON_PRESENT} OR ${NEON_PRESENT} GREATER 0))
++elseif(${NEON} AND (${NEON_PRESENT} OR ${NEON_PRESENT} GREATER 0) AND NOT APPLE)
+     # RPi / ARM 32bit
+     message(STATUS "neon processor flags found or enabled.")
+     set(LPCNET_C_PROC_FLAGS -mfpu=neon -march=armv8-a -mtune=cortex-a53)
diff --git a/pkgs/by-name/lp/lpcnet/package.nix b/pkgs/by-name/lp/lpcnet/package.nix
new file mode 100644
index 000000000000..3737bec91de2
--- /dev/null
+++ b/pkgs/by-name/lp/lpcnet/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  cmake,
+  codec2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "LPCNet";
+  version = "0.5-unstable-2025-01-19";
+
+  src = fetchFromGitHub {
+    owner = "drowe67";
+    repo = "LPCNet";
+    rev = "c8e51ac5e2fe674849cb53e7da44689b572cc246";
+    sha256 = "sha256-0Knoym+deTuFAyJrrD55MijVh6DlhJp3lss66BJUHiA=";
+  };
+
+  patches = [
+    # extracted from https://github.com/drowe67/LPCNet/pull/59
+    ./darwin.patch
+  ];
+
+  passthru = {
+    # Prebuilt neural network model that is needed during the build - can be overwritten
+    nnmodel = fetchurl {
+      url = "http://rowetel.com/downloads/deep/lpcnet_191005_v1.0.tgz";
+      hash = "sha256-UJRAkkdR/dh/+qVoPuPd3ZN69cgzuRBMzOZdUWFJJsg=";
+    };
+  };
+
+  preConfigure = ''
+    mkdir build
+    cp \
+      ${finalAttrs.finalPackage.passthru.nnmodel} \
+      build/${finalAttrs.finalPackage.passthru.nnmodel.name}
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    codec2
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Experimental Neural Net speech coding for FreeDV";
+    homepage = "https://github.com/drowe67/LPCNet";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      doronbehar
+      mvs
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 912d37223ef7..5a6d5dcf9a22 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1809,6 +1809,7 @@ mapAliases {
     prefix = "lib";
   }) libtransmission_3; # Added 2024-06-10
   lpcnetfreedv = throw "lpcnetfreedv was removed in favor of LPCNet"; # Added 2025-05-05
+  LPCNet = lpcnet; # Added 2025-05-05
   tracker = lib.warnOnInstantiate "tracker has been renamed to tinysparql" tinysparql; # Added 2024-09-30
   tracker-miners = lib.warnOnInstantiate "tracker-miners has been renamed to localsearch" localsearch; # Added 2024-09-30
   transcode = throw "transcode has been removed as it is unmaintained"; # Added 2024-12-11

From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] lpcnetfreedv: remove
Date: Mon, 05 May 2025 10:54:52 +0000
Message-ID: <404338.patch.35c32dcda420@nixpkgs.nixlore.dev>
In-Reply-To: <404338@nixpkgs.nixlore.dev>
References: <404338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404338/commits/35c32dcda42058095ef5b99786977e18cf6e0567
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codec2/package.nix        |  4 +-
 pkgs/by-name/fr/freedv/package.nix        |  4 +-
 pkgs/by-name/lp/lpcnetfreedv/darwin.patch | 13 ------
 pkgs/by-name/lp/lpcnetfreedv/package.nix  | 51 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 5 files changed, 5 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/lp/lpcnetfreedv/darwin.patch
 delete mode 100644 pkgs/by-name/lp/lpcnetfreedv/package.nix

diff --git a/pkgs/by-name/co/codec2/package.nix b/pkgs/by-name/co/codec2/package.nix
index 5eef7e5c577b..67c2698fbcce 100644
--- a/pkgs/by-name/co/codec2/package.nix
+++ b/pkgs/by-name/co/codec2/package.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   cmake,
   freedvSupport ? false,
-  lpcnetfreedv,
+  LPCNet,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = lib.optionals freedvSupport [
-    lpcnetfreedv
+    LPCNet
   ];
 
   # we need to unset these variables from stdenv here and then set their equivalents in the cmake flags
diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
index 7a01ca62e4c6..30740d3c1f7d 100644
--- a/pkgs/by-name/fr/freedv/package.nix
+++ b/pkgs/by-name/fr/freedv/package.nix
@@ -11,7 +11,7 @@
   libpulseaudio,
   libsamplerate,
   libsndfile,
-  lpcnetfreedv,
+  LPCNet,
   portaudio,
   speexdsp,
   hamlib_4,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     codec2
     libsamplerate
     libsndfile
-    lpcnetfreedv
+    LPCNet
     speexdsp
     hamlib_4
     wxGTK32
diff --git a/pkgs/by-name/lp/lpcnetfreedv/darwin.patch b/pkgs/by-name/lp/lpcnetfreedv/darwin.patch
deleted file mode 100644
index a82ac9b330d5..000000000000
--- a/pkgs/by-name/lp/lpcnetfreedv/darwin.patch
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
diff --git a/pkgs/by-name/lp/lpcnetfreedv/package.nix b/pkgs/by-name/lp/lpcnetfreedv/package.nix
deleted file mode 100644
index bfc773ad47cd..000000000000
--- a/pkgs/by-name/lp/lpcnetfreedv/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  cmake,
-  nix-update-script,
-}:
-
-let
-  dataVersion = "191005_v1.0";
-  data = fetchurl {
-    url = "http://rowetel.com/downloads/deep/lpcnet_${dataVersion}.tgz";
-    sha256 = "sha256-UJRAkkdR/dh/+qVoPuPd3ZN69cgzuRBMzOZdUWFJJsg=";
-  };
-in
-stdenv.mkDerivation {
-  pname = "lpcnetfreedv";
-  version = "0.5-unstable-2025-01-19";
-
-  src = fetchFromGitHub {
-    owner = "drowe67";
-    repo = "LPCNet";
-    rev = "c8e51ac5e2fe674849cb53e7da44689b572cc246";
-    sha256 = "sha256-0Knoym+deTuFAyJrrD55MijVh6DlhJp3lss66BJUHiA=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  patches = [
-    # extracted from https://github.com/drowe67/LPCNet/pull/59
-    ./darwin.patch
-  ];
-
-  postPatch = ''
-    mkdir build
-    ln -s ${data} build/lpcnet_${dataVersion}.tgz
-  '';
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
-
-  meta = {
-    homepage = "https://freedv.org/";
-    description = "Experimental Neural Net speech coding for FreeDV";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ mvs ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bbc45db63605..912d37223ef7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1808,6 +1808,7 @@ mapAliases {
   libtransmission = lib.warnOnInstantiate (transmission3Warning {
     prefix = "lib";
   }) libtransmission_3; # Added 2024-06-10
+  lpcnetfreedv = throw "lpcnetfreedv was removed in favor of LPCNet"; # Added 2025-05-05
   tracker = lib.warnOnInstantiate "tracker has been renamed to tinysparql" tinysparql; # Added 2024-09-30
   tracker-miners = lib.warnOnInstantiate "tracker-miners has been renamed to localsearch" localsearch; # Added 2024-09-30
   transcode = throw "transcode has been removed as it is unmaintained"; # Added 2024-12-11

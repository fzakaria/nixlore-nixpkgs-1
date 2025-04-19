From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmstream: disable celt support on non-x86_64
Date: Sat, 19 Apr 2025 07:10:08 +0000
Message-ID: <399984.patch.2711554868c1@nixpkgs.nixlore.dev>
In-Reply-To: <399984@nixpkgs.nixlore.dev>
References: <399984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399984/commits/2711554868c1a5985fa890a91a267f40ae4b6cb9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes build on aarch64-linux.

Due to code rot in the versions of celt required, the vendored autotools
cannot handle aarch64, and nixos is presently unable to regenerate it.
It currently happens to work on x86_64-linux, so disable it everywhere
else.
---
 pkgs/by-name/vg/vgmstream/package.nix | 54 +++++++++++++++------------
 1 file changed, 31 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/vg/vgmstream/package.nix b/pkgs/by-name/vg/vgmstream/package.nix
index 2e0e84274dcc..f6901368baae 100644
--- a/pkgs/by-name/vg/vgmstream/package.nix
+++ b/pkgs/by-name/vg/vgmstream/package.nix
@@ -15,17 +15,7 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "vgmstream";
-  version = "1980";
-
-  src = fetchFromGitHub {
-    owner = "vgmstream";
-    repo = "vgmstream";
-    tag = "r${version}";
-    hash = "sha256-TmaWC04XbtFfBYhmTO4ouh3NoByio1BCpDJGJy3r0NY=";
-  };
-
+let
   # https://github.com/vgmstream/vgmstream/blob/1b6a7915bf98ca14a71a0d44bef7a2c6a75c686d/cmake/dependencies/atrac9.cmake
   atrac9-src = fetchFromGitHub {
     owner = "Thealexbarney";
@@ -43,6 +33,18 @@ stdenv.mkDerivation rec {
     url = "https://downloads.xiph.org/releases/celt/celt-0.11.0.tar.gz";
     hash = "sha256-JI3b44iCxQ29bqJGNH/L18pEuWiTFZ2132ceaqe8U0E=";
   };
+in
+
+stdenv.mkDerivation rec {
+  pname = "vgmstream";
+  version = "1980";
+
+  src = fetchFromGitHub {
+    owner = "vgmstream";
+    repo = "vgmstream";
+    tag = "r${version}";
+    hash = "sha256-TmaWC04XbtFfBYhmTO4ouh3NoByio1BCpDJGJy3r0NY=";
+  };
 
   passthru.updateScript = nix-update-script {
     attrPath = "vgmstream";
@@ -80,28 +82,34 @@ stdenv.mkDerivation rec {
     +
       # cmake/dependencies/celt.cmake uses configure_file to modify ${CELT_0110_PATH}/libcelt/ecintrin.h.
       # Therefore, CELT_0110_PATH needs to point to a mutable directory.
-      ''
+      lib.optionalString (stdenv.system == "x86_64-linux") ''
         mkdir -p dependencies/celt-0.11.0/
         cp -r ${celt-0_11_0-src}/* dependencies/celt-0.11.0/
         chmod -R +w dependencies/celt-0.11.0/
       '';
 
-  cmakeFlags = [
-    "-DATRAC9_PATH=${atrac9-src}"
-    "-DCELT_0061_PATH=${celt-0_6_1-src}"
-    "-DCELT_0110_PATH=../dependencies/celt-0.11.0"
-    # libg719_decode omitted because it doesn't have a free software license
-  ];
+  cmakeFlags =
+    [
+      "-DATRAC9_PATH=${atrac9-src}"
+    ]
+    # Only supported on x86_64-linux
+    ++ lib.optionals (stdenv.system == "x86_64-linux") [
+      "-DCELT_0061_PATH=${celt-0_6_1-src}"
+      "-DCELT_0110_PATH=../dependencies/celt-0.11.0"
+      # libg719_decode omitted because it doesn't have a free software license
+    ];
 
   meta = with lib; {
     description = "Library for playback of various streamed audio formats used in video games";
     homepage = "https://vgmstream.org";
     maintainers = with maintainers; [ zane ];
-    license = with licenses; [
-      isc # vgmstream itself
-      mit # atrac9
-      bsd2 # celt
-    ];
+    license =
+      with licenses;
+      [
+        isc # vgmstream itself
+        mit # atrac9
+      ]
+      ++ optional (stdenv.system == "x86_64-linux") bsd2;
     platforms = with platforms; unix;
   };
 }

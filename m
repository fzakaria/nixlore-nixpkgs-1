From: =?utf-8?q?Francis_Gagn=C3=A9?= <fragag1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vgmstream: Download dependencies with Nix
Date: Thu, 17 Apr 2025 05:33:51 +0000
Message-ID: <399389.patch.607c4f0a8663@nixpkgs.nixlore.dev>
In-Reply-To: <399389@nixpkgs.nixlore.dev>
References: <399389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399389/commits/607c4f0a866323485856f335d78b6e3466d8baf2
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vgmstream's build system tries to download dependencies, but Nix doesn't
allow that. However, we can download them with Nix and provide the path
to each dependency via CMake variables.

Before this change, these dependencies were disabled, now they are
enabled.
---
 pkgs/by-name/vg/vgmstream/package.nix | 48 +++++++++++++++++++++++----
 1 file changed, 41 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vg/vgmstream/package.nix b/pkgs/by-name/vg/vgmstream/package.nix
index e74ce1f5436f..2e0e84274dcc 100644
--- a/pkgs/by-name/vg/vgmstream/package.nix
+++ b/pkgs/by-name/vg/vgmstream/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  fetchzip,
   fetchFromGitHub,
   cmake,
   pkg-config,
@@ -25,6 +26,24 @@ stdenv.mkDerivation rec {
     hash = "sha256-TmaWC04XbtFfBYhmTO4ouh3NoByio1BCpDJGJy3r0NY=";
   };
 
+  # https://github.com/vgmstream/vgmstream/blob/1b6a7915bf98ca14a71a0d44bef7a2c6a75c686d/cmake/dependencies/atrac9.cmake
+  atrac9-src = fetchFromGitHub {
+    owner = "Thealexbarney";
+    repo = "LibAtrac9";
+    rev = "6a9e00f6c7abd74d037fd210b6670d3cdb313049";
+    hash = "sha256-n47CzIbh8NxJ4GzKLjZQeS27k2lGx08trC1m4AOzVZc=";
+  };
+
+  # https://github.com/vgmstream/vgmstream/blob/1b6a7915bf98ca14a71a0d44bef7a2c6a75c686d/cmake/dependencies/celt.cmake
+  celt-0_6_1-src = fetchzip {
+    url = "https://downloads.xiph.org/releases/celt/celt-0.6.1.tar.gz";
+    hash = "sha256-DI1z10mTDQOn/R1FssaegmOa6ZNx3bXNiWHwLnytJWw=";
+  };
+  celt-0_11_0-src = fetchzip {
+    url = "https://downloads.xiph.org/releases/celt/celt-0.11.0.tar.gz";
+    hash = "sha256-JI3b44iCxQ29bqJGNH/L18pEuWiTFZ2132ceaqe8U0E=";
+  };
+
   passthru.updateScript = nix-update-script {
     attrPath = "vgmstream";
     extraArgs = [
@@ -53,21 +72,36 @@ stdenv.mkDerivation rec {
     audacious-bare
   ];
 
-  preConfigure = ''
-    substituteInPlace cmake/dependencies/audacious.cmake \
-      --replace "pkg_get_variable(AUDACIOUS_PLUGIN_DIR audacious plugin_dir)" "set(AUDACIOUS_PLUGIN_DIR \"$audacious/lib/audacious\")"
-  '';
+  preConfigure =
+    ''
+      substituteInPlace cmake/dependencies/audacious.cmake \
+        --replace-fail "pkg_get_variable(AUDACIOUS_PLUGIN_DIR audacious plugin_dir)" "set(AUDACIOUS_PLUGIN_DIR \"$audacious/lib/audacious\")"
+    ''
+    +
+      # cmake/dependencies/celt.cmake uses configure_file to modify ${CELT_0110_PATH}/libcelt/ecintrin.h.
+      # Therefore, CELT_0110_PATH needs to point to a mutable directory.
+      ''
+        mkdir -p dependencies/celt-0.11.0/
+        cp -r ${celt-0_11_0-src}/* dependencies/celt-0.11.0/
+        chmod -R +w dependencies/celt-0.11.0/
+      '';
 
   cmakeFlags = [
-    # It always tries to download it, no option to use the system one
-    "-DUSE_CELT=OFF"
+    "-DATRAC9_PATH=${atrac9-src}"
+    "-DCELT_0061_PATH=${celt-0_6_1-src}"
+    "-DCELT_0110_PATH=../dependencies/celt-0.11.0"
+    # libg719_decode omitted because it doesn't have a free software license
   ];
 
   meta = with lib; {
     description = "Library for playback of various streamed audio formats used in video games";
     homepage = "https://vgmstream.org";
     maintainers = with maintainers; [ zane ];
-    license = with licenses; isc;
+    license = with licenses; [
+      isc # vgmstream itself
+      mit # atrac9
+      bsd2 # celt
+    ];
     platforms = with platforms; unix;
   };
 }

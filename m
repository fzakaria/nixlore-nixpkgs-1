From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tinyemu: rework
Date: Mon, 05 Aug 2024 13:20:22 +0000
Message-ID: <332482.patch.dc7494cb63a4@nixpkgs.nixlore.dev>
In-Reply-To: <332482@nixpkgs.nixlore.dev>
References: <332482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332482/commits/dc7494cb63a4308a5f09cf2833ed6ac01056487c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs
- strictDeps
- no nested with
---
 .../emulators/tinyemu/default.nix             | 39 ++++++++++++++-----
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/emulators/tinyemu/default.nix b/pkgs/applications/emulators/tinyemu/default.nix
index 15a431adb633..f9591033a3d3 100644
--- a/pkgs/applications/emulators/tinyemu/default.nix
+++ b/pkgs/applications/emulators/tinyemu/default.nix
@@ -6,41 +6,62 @@
 , openssl
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tinyemu";
   version = "2019-12-21";
 
   src = fetchurl {
-    url = "https://bellard.org/tinyemu/${pname}-${version}.tar.gz";
+    url = "https://bellard.org/tinyemu/tinyemu-${finalAttrs.version}.tar.gz";
     hash = "sha256-voNR8hIYGbMXL87c5csYJvoSyH2ht+2Y8mnT6AKgVVU=";
   };
 
+  nativeBuildInputs = [
+    SDL
+  ];
+
   buildInputs = [
     SDL
     curl
     openssl
   ];
 
+  strictDeps = true;
+
   makeFlags = [
     "CC:=$(CC)"
     "STRIP:=$(STRIP)"
-    "DESTDIR=$(out)"
-    "bindir=/bin"
+    "bindir=$(out)/bin"
   ];
 
   preInstall = ''
     mkdir -p "$out/bin"
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://bellard.org/tinyemu/";
     description = "System emulator for the RISC-V and x86 architectures";
     longDescription = ''
       TinyEMU is a system emulator for the RISC-V and x86 architectures. Its
       purpose is to be small and simple while being complete.
+
+      Main features:
+
+      - RISC-V system emulator supporting the RV128IMAFDQC base ISA (user level
+        ISA version 2.2, priviledged architecture version 1.10) including:
+        - 32/64/128 bit integer registers
+        - 32/64/128 bit floating point instructions (using the SoftFP Library)
+        - Compressed instructions
+        - Dynamic XLEN change
+      - x86 system emulator based on KVM
+      - VirtIO console, network, block device, input and 9P filesystem
+      - Graphical display with SDL
+      - JSON configuration file
+      - Remote HTTP block device and filesystem
+      - Small code, easy to modify, few external dependancies
+      - Javascript version running Linux and Windows 2000.
     '';
-    license = with licenses; [ mit bsd2 ];
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.linux;
+    license = with lib.licenses; [ mit bsd2 ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
   };
-}
+})

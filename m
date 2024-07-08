From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pcsx2: fix expression
Date: Mon, 08 Jul 2024 15:15:52 +0000
Message-ID: <325562.patch.eb7ef344a0bc@nixpkgs.nixlore.dev>
In-Reply-To: <325562@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562/commits/eb7ef344a0bc542a39a17545728d162037e403c8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- lacks runHooks on installPhase
- remove nested with
---
 pkgs/by-name/pc/pcsx2/package.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
index ae85f85e5421..bc55d1f2647f 100644
--- a/pkgs/by-name/pc/pcsx2/package.nix
+++ b/pkgs/by-name/pc/pcsx2/package.nix
@@ -95,6 +95,7 @@ llvmPackages_17.stdenv.mkDerivation (finalAttrs: {
   ] ++ cubeb.passthru.backendLibs;
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     cp -a bin/pcsx2-qt bin/resources $out/bin/
 
@@ -103,6 +104,7 @@ llvmPackages_17.stdenv.mkDerivation (finalAttrs: {
 
     zip -jq $out/bin/resources/patches.zip ${pcsx2_patches}/patches/*
     strip-nondeterminism $out/bin/resources/patches.zip
+    runHook postInstall
   '';
 
   qtWrapperArgs =
@@ -125,27 +127,28 @@ llvmPackages_17.stdenv.mkDerivation (finalAttrs: {
       --run 'if [[ -z $I_WANT_A_BROKEN_WAYLAND_UI ]]; then export QT_QPA_PLATFORM=xcb; fi'
   '';
 
-  meta = with lib; {
+  meta = {
+    homepage = "https://pcsx2.net";
     description = "Playstation 2 emulator";
     longDescription = ''
-      PCSX2 is an open-source PlayStation 2 (AKA PS2) emulator. Its purpose
-      is to emulate the PS2 hardware, using a combination of MIPS CPU
-      Interpreters, Recompilers and a Virtual Machine which manages hardware
-      states and PS2 system memory. This allows you to play PS2 games on your
-      PC, with many additional features and benefits.
+      PCSX2 is an open-source PlayStation 2 (AKA PS2) emulator. Its purpose is
+      to emulate the PS2 hardware, using a combination of MIPS CPU Interpreters,
+      Recompilers and a Virtual Machine which manages hardware states and PS2
+      system memory. This allows you to play PS2 games on your PC, with many
+      additional features and benefits.
     '';
-    hydraPlatforms = platforms.linux;
-    homepage = "https://pcsx2.net";
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl3Plus
       lgpl3Plus
     ];
     mainProgram = "pcsx2-qt";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       hrdinka
       govanify
       matteopacini
     ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = lib.systems.inspect.patternLogicalAnd
+      lib.systems.inspect.patterns.isLinux
+      lib.systems.inspect.patterns.isx86_64;
   };
 })

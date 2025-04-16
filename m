From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bandwidth: refactor
Date: Wed, 16 Apr 2025 02:20:36 +0000
Message-ID: <399043.patch.af6ffa606cbf@nixpkgs.nixlore.dev>
In-Reply-To: <399043@nixpkgs.nixlore.dev>
References: <399043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399043/commits/af6ffa606cbff55bf77114188c680fcec3573475
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bandwidth/package.nix | 30 ++++++++++++++-------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ba/bandwidth/package.nix b/pkgs/by-name/ba/bandwidth/package.nix
index b6471d2d7597..8f0965b2ea27 100644
--- a/pkgs/by-name/ba/bandwidth/package.nix
+++ b/pkgs/by-name/ba/bandwidth/package.nix
@@ -1,20 +1,20 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  requireFile,
   nasm,
 }:
 
 let
-  inherit (stdenv.hostPlatform.parsed.cpu) bits;
-  arch = "bandwidth${toString bits}";
+  arch = "bandwidth${toString stdenv.hostPlatform.parsed.cpu.bits}";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bandwidth";
   version = "1.11.2d";
 
-  src = fetchurl {
-    url = "https://zsmith.co/archives/bandwidth-${version}.tar.gz";
+  src = requireFile {
+    message = "This file does not have a valid url.";
+    name = "bandwidth-${finalAttrs.version}.tar.gz";
     hash = "sha256-7IrNiCXKf1vyRGl73Ccu3aYMqPVc4PpEr6lnSqIa4Q8=";
   };
 
@@ -48,16 +48,18 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp ${arch} $out/bin/bandwidth
+    runHook preInstall
+
+    install -Dm755 ${arch} $out/bin/bandwidth
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
-    homepage = "https://zsmith.co/bandwidth.html";
+  meta = {
     description = "Artificial benchmark for identifying weaknesses in the memory subsystem";
-    license = licenses.gpl2Plus;
-    platforms = platforms.x86 ++ platforms.arm ++ platforms.aarch64;
-    maintainers = with maintainers; [ r-burns ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.x86 ++ lib.platforms.arm ++ lib.platforms.aarch64;
+    maintainers = with lib.maintainers; [ r-burns ];
     mainProgram = "bandwidth";
   };
-}
+})

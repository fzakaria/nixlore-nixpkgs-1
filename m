From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] srb2kart: add desktop item
Date: Sat, 16 Mar 2024 10:24:35 +0000
Message-ID: <296382.patch.8f4f53815c4c@nixpkgs.nixlore.dev>
In-Reply-To: <296382@nixpkgs.nixlore.dev>
References: <296382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296382/commits/8f4f53815c4c1ce04b56779765790c7c2d298855
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srb2kart/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/sr/srb2kart/package.nix b/pkgs/by-name/sr/srb2kart/package.nix
index 7021298b41ad..9601d99263ac 100644
--- a/pkgs/by-name/sr/srb2kart/package.nix
+++ b/pkgs/by-name/sr/srb2kart/package.nix
@@ -11,6 +11,8 @@
 , SDL2_mixer
 , zlib
 , makeWrapper
+, makeDesktopItem
+, copyDesktopItems
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -48,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     nasm
     makeWrapper
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -66,6 +69,19 @@ stdenv.mkDerivation (finalAttrs: {
     "-DSDL2_INCLUDE_DIR=${lib.getDev SDL2}/include/SDL2"
   ];
 
+  desktopItems = [
+    (makeDesktopItem rec {
+      name = "Sonic Robo Blast 2 Kart";
+      exec = finalAttrs.pname;
+      icon = finalAttrs.pname;
+      comment = "Kart racing mod based on SRB2";
+      desktopName = name;
+      genericName = name;
+      startupWMClass = ".srb2kart-wrapped";
+      categories = [ "Game" ];
+    })
+  ];
+
   installPhase = ''
     runHook preInstall
 

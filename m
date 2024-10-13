From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] craftos-pc: install headers to $dev
Date: Sun, 13 Oct 2024 22:19:11 +0000
Message-ID: <348367.patch.1a9b73f3df14@nixpkgs.nixlore.dev>
In-Reply-To: <348367@nixpkgs.nixlore.dev>
References: <348367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348367/commits/1a9b73f3df1429bcf350a7322ab58975f4d6ad34
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the closure slightly smaller.

Works towards #346758
---
 pkgs/by-name/cr/craftos-pc/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/craftos-pc/package.nix b/pkgs/by-name/cr/craftos-pc/package.nix
index 591d9a0742a6..7d0bf551a38d 100644
--- a/pkgs/by-name/cr/craftos-pc/package.nix
+++ b/pkgs/by-name/cr/craftos-pc/package.nix
@@ -64,6 +64,11 @@ stdenv.mkDerivation rec {
   ];
   strictDeps = true;
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   preBuild = ''
     cp -R ${craftos2-lua}/* ./craftos2-lua/
     chmod -R u+w ./craftos2-lua
@@ -85,7 +90,7 @@ stdenv.mkDerivation rec {
   dontStrip = true;
 
   installPhase = ''
-    mkdir -p $out/bin $out/lib $out/share/craftos $out/include
+    mkdir -p $out/bin $out/lib $out/share/craftos $dev/include
     DESTDIR=$out/bin make install
     cp ./craftos2-lua/src/liblua${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
     ${lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -95,7 +100,7 @@ stdenv.mkDerivation rec {
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
       patchelf --replace-needed craftos2-lua/src/liblua${stdenv.hostPlatform.extensions.sharedLibrary} liblua${stdenv.hostPlatform.extensions.sharedLibrary} $out/bin/craftos
     ''}
-    cp -R api $out/include/CraftOS-PC
+    cp -R api $dev/include/CraftOS-PC
     cp -R ${craftos2-rom}/* $out/share/craftos
 
     ${lib.optionalString stdenv.hostPlatform.isLinux ''

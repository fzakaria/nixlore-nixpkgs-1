From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alt-tab-macos: refactor into a FOD
Date: Wed, 20 Dec 2023 23:39:39 +0000
Message-ID: <275742.patch.750f25590edb@nixpkgs.nixlore.dev>
In-Reply-To: <275742@nixpkgs.nixlore.dev>
References: <275742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275742/commits/750f25590edbdfa0e0d940783c3dac367ce1ad30
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids unpacking a new copy to the nixpkgs cache every time stdenvNoCC is touched
---
 pkgs/by-name/al/alt-tab-macos/package.nix | 29 ++++++++---------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index d63dd91c05db..261daa86b08d 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -1,29 +1,20 @@
 { lib
-, stdenvNoCC
-, fetchurl
-, unzip
+, fetchzip
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+fetchzip rec {
   pname = "alt-tab-macos";
   version = "6.61.0";
 
-  src = fetchurl {
-    url = "https://github.com/lwouis/alt-tab-macos/releases/download/v${finalAttrs.version}/AltTab-${finalAttrs.version}.zip";
-    hash = "sha256-crmeYVeSmu5avNSd3dCbEeGnuqonh1HC5NnEOz8OB2U=";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase = ''
-    runHook preInstall
+  url = "https://github.com/lwouis/alt-tab-macos/releases/download/v${version}/AltTab-${version}.zip";
+  hash = "sha256-rPp3kCdfzm7WcVogPtaYy/ArGqRbYEEHB2bSgwQ4vp0=";
 
-    mkdir -p $out/Applications
-    cp -r *.app $out/Applications
+  stripRoot = false;
 
-    runHook postInstall
+  postFetch = ''
+    shopt -s extglob
+    mkdir $out/Applications
+    mv $out/!(Applications) $out/Applications
   '';
 
   meta = with lib; {
@@ -34,4 +25,4 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [ emilytrau Enzime ];
     platforms = platforms.darwin;
   };
-})
+}

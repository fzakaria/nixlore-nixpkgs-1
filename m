From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chip-ota-provider-app: address review comments
Date: Thu, 30 Jan 2025 06:21:10 +0000
Message-ID: <377902.patch.a027db8654ae@nixpkgs.nixlore.dev>
In-Reply-To: <377902@nixpkgs.nixlore.dev>
References: <377902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377902/commits/a027db8654ae9df7e2b048155c32ddf99130abdb
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ch/chip-ota-provider-app/package.nix      | 31 +++++++++++++------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ch/chip-ota-provider-app/package.nix b/pkgs/by-name/ch/chip-ota-provider-app/package.nix
index f05f33b6d0ef..93aedcb33f2d 100644
--- a/pkgs/by-name/ch/chip-ota-provider-app/package.nix
+++ b/pkgs/by-name/ch/chip-ota-provider-app/package.nix
@@ -1,23 +1,36 @@
-{ stdenv, fetchurl, libnl, autoPatchelfHook, lib }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  libnl,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "chip-ota-provider-app";
   version = "2024.7.2";
 
   src = fetchurl {
-    url = "https://github.com/home-assistant-libs/matter-linux-ota-provider/releases/download/${version}/chip-ota-provider-app-x86-64";
-    sha256 = "sha256-Ao4szcdhur79+ANIjQ9dPi7NLDnbAEUw/ISO2qc7mhc=";
+    url = "https://github.com/home-assistant-libs/matter-linux-ota-provider/releases/download/${finalAttrs.version}/chip-ota-provider-app-x86-64";
+    hash = "sha256-Ao4szcdhur79+ANIjQ9dPi7NLDnbAEUw/ISO2qc7mhc=";
   };
 
   dontUnpack = true;
   dontBuild = true;
 
-  nativeBuildInputs = [ libnl autoPatchelfHook stdenv.cc.cc.lib ];
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [
+    libnl
+    stdenv.cc.cc.lib
+  ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp $src $out/bin/chip-ota-provider-app
-    chmod u+wx $out/bin/chip-ota-provider-app
+    runHook preInstall
+
+    install -Dm755 $src $out/bin/chip-ota-provider-app
+
+    runHook postInstall
   '';
 
   meta = {
@@ -27,4 +40,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.imalison ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})

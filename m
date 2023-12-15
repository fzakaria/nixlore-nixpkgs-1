From: "Stephen Andary" <stephen@jamminmusic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] update etcher version - will update to electron v25
Date: Fri, 15 Dec 2023 14:44:49 +0000
Message-ID: <274476.patch.2290db4b1da4@nixpkgs.nixlore.dev>
In-Reply-To: <274476@nixpkgs.nixlore.dev>
References: <274476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274476/commits/2290db4b1da44fb6b80ad2d7bda7644fb76e6ce8
X-GitHub-Login: andar1an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/etcher/default.nix | 32 +++++++++++++++---------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
index af9d5d6470d2..1bafbffa9aac 100644
--- a/pkgs/tools/misc/etcher/default.nix
+++ b/pkgs/tools/misc/etcher/default.nix
@@ -1,22 +1,22 @@
-{ lib
-, stdenv
-, fetchurl
-, bash
-, util-linux
-, autoPatchelfHook
-, dpkg
-, makeWrapper
-, udev
-, electron
+{
+  lib,
+  stdenv,
+  fetchurl,
+  bash,
+  util-linux,
+  autoPatchelfHook,
+  dpkg,
+  makeWrapper,
+  udev,
+  electron,
 }:
-
 stdenv.mkDerivation rec {
   pname = "etcher";
-  version = "1.18.12";
+  version = "1.18.13";
 
   src = fetchurl {
     url = "https://github.com/balena-io/etcher/releases/download/v${version}/balena-etcher_${version}_amd64.deb";
-    hash = "sha256-Ucs187xTpbRJ7P32hCl8cHPxO3HCs44ZneAas043FXk=";
+    hash = "sha512-84RlIwhcWLSE84JFvfUVINPdL3uVrfnySMmXGGeFe6P0/wRaFD5GNyPyLNV3PvUL7srzl9bHeFwaQBcP+uZwng==";
   };
 
   # sudo-prompt has hardcoded binary paths on Linux and we patch them here
@@ -65,8 +65,8 @@ stdenv.mkDerivation rec {
     homepage = "https://etcher.io/";
     license = licenses.asl20;
     mainProgram = pname;
-    maintainers = with maintainers; [ wegank ];
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [wegank];
+    platforms = ["x86_64-linux"];
+    sourceProvenance = with sourceTypes; [binaryNativeCode];
   };
 }

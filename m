From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] ngrok: format using nixfmt-rfc-style
Date: Sun, 21 Jul 2024 12:29:44 +0000
Message-ID: <328897.patch.e6b9088b3fa1@nixpkgs.nixlore.dev>
In-Reply-To: <328897@nixpkgs.nixlore.dev>
References: <328897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328897/commits/e6b9088b3fa1e60f959b272b1cc722153882dc74
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/package.nix | 46 +++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ng/ngrok/package.nix b/pkgs/by-name/ng/ngrok/package.nix
index fccf5c841e95..62f85f104044 100644
--- a/pkgs/by-name/ng/ngrok/package.nix
+++ b/pkgs/by-name/ng/ngrok/package.nix
@@ -1,16 +1,31 @@
-{ lib, stdenv, fetchurl }:
-
-let versions = lib.importJSON ./versions.json;
-    arch = if stdenv.isi686 then "386"
-           else if stdenv.isx86_64 then "amd64"
-           else if stdenv.isAarch32 then "arm"
-           else if stdenv.isAarch64 then "arm64"
-           else throw "Unsupported architecture";
-    os = if stdenv.isLinux then "linux"
-         else if stdenv.isDarwin then "darwin"
-         else throw "Unsupported os";
-    versionInfo = versions."${os}-${arch}";
-    inherit (versionInfo) version sha256 url;
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+let
+  versions = lib.importJSON ./versions.json;
+  arch =
+    if stdenv.isi686 then
+      "386"
+    else if stdenv.isx86_64 then
+      "amd64"
+    else if stdenv.isAarch32 then
+      "arm"
+    else if stdenv.isAarch64 then
+      "arm64"
+    else
+      throw "Unsupported architecture";
+  os =
+    if stdenv.isLinux then
+      "linux"
+    else if stdenv.isDarwin then
+      "darwin"
+    else
+      throw "Unsupported os";
+  versionInfo = versions."${os}-${arch}";
+  inherit (versionInfo) version sha256 url;
 
 in
 stdenv.mkDerivation {
@@ -51,7 +66,10 @@ stdenv.mkDerivation {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     platforms = lib.platforms.unix;
-    maintainers = with maintainers; [ bobvanderlinden brodes ];
+    maintainers = with maintainers; [
+      bobvanderlinden
+      brodes
+    ];
     mainProgram = "ngrok";
   };
 }

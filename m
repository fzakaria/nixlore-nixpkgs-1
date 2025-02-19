From: "Emmanuel Rosa" <emmanuelrosa@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bisq2: add coreutils and tor to PATH
Date: Wed, 19 Feb 2025 01:21:02 +0000
Message-ID: <383224.patch.3d2139bae77a@nixpkgs.nixlore.dev>
In-Reply-To: <383224@nixpkgs.nixlore.dev>
References: <383224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383224/commits/3d2139bae77a3ff48f37a1a90e77e8e0a4d60491
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bisq2/package.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
index 3ec5030e9266..96a7d15f070c 100644
--- a/pkgs/by-name/bi/bisq2/package.nix
+++ b/pkgs/by-name/bi/bisq2/package.nix
@@ -1,7 +1,7 @@
 {
   stdenvNoCC,
   lib,
-  makeWrapper,
+  makeBinaryWrapper,
   runtimeShell,
   fetchurl,
   makeDesktopItem,
@@ -14,6 +14,7 @@
   tor,
   zip,
   gnupg,
+  coreutils,
 }:
 
 let
@@ -24,11 +25,6 @@ let
   bisq-launcher =
     args:
     writeShellScript "bisq-launcher" ''
-      # This is just a comment to convince Nix that Tor is a
-      # runtime dependency; The Tor binary is in a *.jar file,
-      # whereas Nix only scans for hashes in uncompressed text.
-      # ${lib.getExe' tor "tor"}
-
       rm -fR $HOME/.local/share/Bisq2/tor
 
       exec "${lib.getExe jdk}" -Djpackage.app-version=@version@ -classpath @out@/lib/app/desktop-app-launcher.jar:@out@/lib/app/* ${args} bisq.desktop_app_launcher.DesktopAppLauncher "$@"
@@ -89,10 +85,9 @@ stdenvNoCC.mkDerivation rec {
     copyDesktopItems
     dpkg
     imagemagick
-    makeWrapper
+    makeBinaryWrapper
     zip
     gnupg
-    makeWrapper
   ];
 
   desktopItems = [
@@ -142,9 +137,21 @@ stdenvNoCC.mkDerivation rec {
 
     install -D -m 777 ${bisq-launcher ""} $out/bin/bisq2
     substituteAllInPlace $out/bin/bisq2
+    wrapProgram $out/bin/bisq2 --prefix PATH : ${
+      lib.makeBinPath [
+        coreutils
+        tor
+      ]
+    }
 
     install -D -m 777 ${bisq-launcher "-Dglass.gtk.uiScale=2.0"} $out/bin/bisq2-hidpi
     substituteAllInPlace $out/bin/bisq2-hidpi
+    wrapProgram $out/bin/bisq2-hidpi --prefix PATH : ${
+      lib.makeBinPath [
+        coreutils
+        tor
+      ]
+    }
 
     for n in 16 24 32 48 64 96 128 256; do
       size=$n"x"$n

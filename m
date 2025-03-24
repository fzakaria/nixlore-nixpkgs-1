From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] insomnia: add aarch64-darwin support
Date: Mon, 24 Mar 2025 22:55:19 +0000
Message-ID: <392900.patch.deb897bc431e@nixpkgs.nixlore.dev>
In-Reply-To: <392900@nixpkgs.nixlore.dev>
References: <392900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392900/commits/deb897bc431ebd94479931814c7c778b1217adca
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Rowland <michael@mikansystems.com>
---
 pkgs/by-name/in/insomnia/package.nix | 24 +++++++-----------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/in/insomnia/package.nix b/pkgs/by-name/in/insomnia/package.nix
index fac2531739aa..f7c7ecf4537e 100644
--- a/pkgs/by-name/in/insomnia/package.nix
+++ b/pkgs/by-name/in/insomnia/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   appimageTools,
+  undmg,
 }:
 let
   pname = "insomnia";
@@ -11,6 +12,10 @@ let
   src =
     fetchurl
       {
+        aarch64-darwin = {
+          url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.dmg";
+          hash = "sha256-3LjQYFCIIrjEQ+J0m7Xau3qcHMRR3xU078QOVgoBat4=";
+        };
         x86_64-darwin = {
           url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.dmg";
           hash = "sha256-3LjQYFCIIrjEQ+J0m7Xau3qcHMRR3xU078QOVgoBat4=";
@@ -29,6 +34,7 @@ let
     changelog = "https://github.com/Kong/insomnia/releases/tag/core@${version}";
     license = licenses.asl20;
     platforms = [
+      "aarch64-darwin"
       "x86_64-linux"
       "x86_64-darwin"
     ];
@@ -49,23 +55,7 @@ if stdenv.hostPlatform.isDarwin then
       ;
     sourceRoot = ".";
 
-    unpackCmd = ''
-      echo "Creating temp directory"
-      mnt=$(TMPDIR=/tmp mktemp -d -t nix-XXXXXXXXXX)
-      function finish {
-        echo "Ejecting temp directory"
-        /usr/bin/hdiutil detach $mnt -force
-        rm -rf $mnt
-      }
-      # Detach volume when receiving SIG "0"
-      trap finish EXIT
-      # Mount DMG file
-      echo "Mounting DMG file into \"$mnt\""
-      /usr/bin/hdiutil attach -nobrowse -mountpoint $mnt $curSrc
-      # Copy content to local dir for later use
-      echo 'Copying extracted content into "sourceRoot"'
-      cp -a $mnt/Insomnia.app $PWD/
-    '';
+    nativeBuildInputs = [ undmg ];
 
     installPhase = ''
       runHook preInstall

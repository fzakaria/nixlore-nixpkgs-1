From: "Michael Rowland" <michael@mikansystems.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insomnia: add aarch64-darwin build, sandbox builds
Date: Thu, 20 Feb 2025 02:07:32 +0000
Message-ID: <383533.patch.cbde330c9c16@nixpkgs.nixlore.dev>
In-Reply-To: <383533@nixpkgs.nixlore.dev>
References: <383533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383533/commits/cbde330c9c169f3e36000102d4d660e7d4c7960d
X-GitHub-Login: mikansoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Insomnia has been supported on apple silicon since 2022, so nixpkgs should
support it too.

Switch to using undmg to unpack the upstream .dmg so sandboxed builds
complete successfully on macos.
---
 pkgs/by-name/in/insomnia/package.nix | 24 +++++++-----------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/in/insomnia/package.nix b/pkgs/by-name/in/insomnia/package.nix
index a182994ddc9b..7bdd4b490552 100644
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
+          hash = "sha256-Yny5Rwt8XHTM77DH4AXmY8VtZ92F7jAdNW+polPePJk=";
+        };
         x86_64-darwin = {
           url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.dmg";
           hash = "sha256-Yny5Rwt8XHTM77DH4AXmY8VtZ92F7jAdNW+polPePJk=";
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

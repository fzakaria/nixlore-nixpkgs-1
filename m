From: "NTBBloodbath" <bloodbathalchemist@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] penpot-desktop: 0.13.1 -> 0.14.0
Date: Thu, 15 May 2025 12:03:48 +0000
Message-ID: <407337.patch.6b812882afcd@nixpkgs.nixlore.dev>
In-Reply-To: <407337@nixpkgs.nixlore.dev>
References: <407337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407337/commits/6b812882afcd139c3da7bd7017d5ba4b96758a44
X-GitHub-Login: NTBBloodbath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/penpot-desktop/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pe/penpot-desktop/package.nix b/pkgs/by-name/pe/penpot-desktop/package.nix
index ea24c174e939..8bef3a950f55 100644
--- a/pkgs/by-name/pe/penpot-desktop/package.nix
+++ b/pkgs/by-name/pe/penpot-desktop/package.nix
@@ -2,12 +2,13 @@
   lib,
   buildNpmPackage,
   copyDesktopItems,
-  electron_35,
+  electron_36,
   fetchFromGitHub,
   jq,
   makeDesktopItem,
   makeWrapper,
   nodejs_22,
+  docker,
   stdenv,
 }:
 
@@ -15,17 +16,17 @@ let
   description = "Unofficial desktop application for the open-source design tool, Penpot";
   icon = "penpot";
   nodejs = nodejs_22;
-  electron = electron_35;
+  electron = electron_36;
 in
 buildNpmPackage rec {
   pname = "penpot-desktop";
-  version = "0.13.1";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "author-more";
     repo = "penpot-desktop";
     tag = "v${version}";
-    hash = "sha256-ztvwabsy7PiT8m0+DDehvwV8oclJCb1BymEpkjTPtZ8=";
+    hash = "sha256-50WKvKBzyrMPkeMDFO6JNgpZanlGfzSPTW3lxH7TGuA=";
   };
 
   makeCacheWritable = true;
@@ -33,7 +34,7 @@ buildNpmPackage rec {
     "--engine-strict"
     "--legacy-peer-deps"
   ];
-  npmDepsHash = "sha256-aRdqq0tMuNXkSy/NYdwir+LfwAr466dLi2b4vO/yjdg=";
+  npmDepsHash = "sha256-FbUG+DJhlN0uKHhAHfdqdDHqQBOFiJ0x3IL9diYnvCw=";
   # Do not run the default build script as it leads to errors caused by the electron-builder configuration
   dontNpmBuild = true;
 
@@ -85,6 +86,16 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
+  # Required for being able to self-host penpot
+  postFixup = ''
+    wrapProgram $out/bin/penpot-desktop \
+      --set PATH ${
+        lib.makeBinPath [
+          docker
+        ]
+      }
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "Penpot";

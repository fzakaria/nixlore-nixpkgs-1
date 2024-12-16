From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gamescope: 3.15.15 -> 3.16.1
Date: Mon, 16 Dec 2024 21:49:29 +0000
Message-ID: <365703.patch.08daba9d2f13@nixpkgs.nixlore.dev>
In-Reply-To: <365703@nixpkgs.nixlore.dev>
References: <365703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365703/commits/08daba9d2f1321783b0a2f6699ed8e7ffa35bde9
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamescope/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index f03a165109d0..7c341c948208 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -32,6 +32,7 @@
   libdecor,
   lcms,
   lib,
+  luajit,
   makeBinaryWrapper,
   nix-update-script,
   enableExecutable ? true,
@@ -47,14 +48,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gamescope";
-  version = "3.15.15";
+  version = "3.16.1";
 
   src = fetchFromGitHub {
     owner = "ValveSoftware";
     repo = "gamescope";
-    rev = "refs/tags/${finalAttrs.version}";
+    tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-FiPSGzfA3YH9TED8E5hpfpd+IQGthvwsxAFXZuqVZ4Q=";
+    hash = "sha256-+0QGt4UADJmZok2LzvL+GBad0t4vVL4HXq27399zH3Y=";
   };
 
   patches = [
@@ -72,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs subprojects/libdisplay-info/tool/gen-search-table.py
     # Replace gamescopereeaper with absolute path
     substituteInPlace src/Utils/Process.cpp --subst-var-by "gamescopereaper" "$out/bin/gamescopereaper"
+    patchShebangs default_scripts_install.sh
   '';
 
   mesonFlags = [
@@ -118,6 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
       wayland-protocols
       vulkan-loader
       glm
+      luajit
     ]
     ++ lib.optionals enableWsi [
       vulkan-headers

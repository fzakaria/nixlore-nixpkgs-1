From: "imxyy_soope_" <3516554684@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmcl: 3.5.8 -> 3.5.9 hmcl: add missing glib dependency
Date: Sun, 04 Aug 2024 13:45:22 +0000
Message-ID: <332246.patch.3e3b4c910c50@nixpkgs.nixlore.dev>
In-Reply-To: <332246@nixpkgs.nixlore.dev>
References: <332246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332246/commits/3e3b4c910c50d30045f0d24684477a309d71e4d6
X-GitHub-Login: imxyy1soope1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/hmcl/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/hmcl/default.nix b/pkgs/games/hmcl/default.nix
index 3ac7b9a96cda..69b546183406 100644
--- a/pkgs/games/hmcl/default.nix
+++ b/pkgs/games/hmcl/default.nix
@@ -7,6 +7,7 @@
 , imagemagick
 , jre
 , xorg
+, glib
 , libGL
 , glfw
 , openal
@@ -18,7 +19,7 @@
 }:
 
 let
-  version = "3.5.8";
+  version = "3.5.9";
   icon = fetchurl {
     url = "https://github.com/huanghongxun/HMCL/raw/release-${version}/HMCLauncher/HMCL/HMCL.ico";
     hash = "sha256-+EYL33VAzKHOMp9iXoJaSGZfv+ymDDYIx6i/1o47Dmc=";
@@ -30,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/huanghongxun/HMCL/releases/download/release-${version}/HMCL-${version}.jar";
-    hash = "sha256-HRTXJhKtRB+pANMAZ9R1kNsSbl/Rr6a8wMhfaPeD/40=";
+    hash = "sha256-iaOg0OiGEdS0E7UTanZkciWDHqeZoAdBM3ghH10Wbd8=";
   };
 
   dontUnpack = true;
@@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
         libpath = lib.makeLibraryPath ([
           libGL
           glfw
+          glib
           openal
           libglvnd
         ] ++ lib.optionals stdenv.isLinux [

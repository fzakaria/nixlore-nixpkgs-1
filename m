From: "erkingoksuu" <erkingoksuu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcpelauncher-{client,ui-qt}: 1.3.0-qt6 -> 1.4.0-qt6
Date: Wed, 25 Jun 2025 18:19:46 +0000
Message-ID: <419990.patch.306fe99696fb@nixpkgs.nixlore.dev>
In-Reply-To: <419990@nixpkgs.nixlore.dev>
References: <419990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419990/commits/306fe99696fbe499b589dd35417ba4844a2db1ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3281dca57b9eb13f2b447738e8be6abc05046640)
---
 pkgs/by-name/mc/mcpelauncher-client/package.nix | 6 ++++--
 pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix  | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
index c43a563a7e2f..bf09a4ab8ee8 100644
--- a/pkgs/by-name/mc/mcpelauncher-client/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-client/package.nix
@@ -20,12 +20,13 @@
   fetchzip,
   zenity,
   xdg-utils,
+  sdl3,
 }:
 
 # Bionic libc part doesn't compile with GCC
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "mcpelauncher-client";
-  version = "1.3.0-qt6";
+  version = "1.4.0-qt6";
 
   # NOTE: check mcpelauncher-ui-qt when updating
   src = fetchFromGitHub {
@@ -33,7 +34,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     repo = "mcpelauncher-manifest";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-/I6hCnRSFHX30Gd0jErx5Uy/o8JCdYexsMRDKMUOWWI=";
+    hash = "sha256-2YmsxcR4EipnBIBqoM8g6hOCCh1WKooukqXhP/1X6tU=";
   };
 
   patches = [ ./dont_download_glfw_client.patch ];
@@ -73,6 +74,7 @@ clangStdenv.mkDerivation (finalAttrs: {
       curl
       pulseaudio
       glfw
+      sdl3
     ]
     ++ lib.optionals (withQtWebview || withQtErrorWindow) [
       qt6.qtbase
diff --git a/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix b/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
index 39ccb25196d6..ee83e179fe40 100644
--- a/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "mcpelauncher-ui-manifest";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-OvzdXr2Q7PHonaQ+y3VeAODCCVWBwuSCgUW3GghA1Ys=";
+    hash = "sha256-W97PIb2NTfmqLsIQgrJkOb+8n3fDzlE91sDvgJbNFwY=";
   };
 
   patches = [

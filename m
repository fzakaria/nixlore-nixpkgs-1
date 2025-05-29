From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wleave: add wrapGAppsHook4 to fix svg icons
Date: Thu, 29 May 2025 20:42:15 +0000
Message-ID: <412170.patch.a41c27b2895b@nixpkgs.nixlore.dev>
In-Reply-To: <412170@nixpkgs.nixlore.dev>
References: <412170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412170/commits/a41c27b2895b7154ed35025763fc35747cc63227
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wleave/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wl/wleave/package.nix b/pkgs/by-name/wl/wleave/package.nix
index f29345c0afca..02c53a0591bc 100644
--- a/pkgs/by-name/wl/wleave/package.nix
+++ b/pkgs/by-name/wl/wleave/package.nix
@@ -2,13 +2,14 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  at-spi2-atk,
+  installShellFiles,
   pkg-config,
+  scdoc,
+  wrapGAppsHook4,
+  at-spi2-atk,
   glib,
   gtk4,
   gtk4-layer-shell,
-  installShellFiles,
-  scdoc,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "wleave";
@@ -25,16 +26,17 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-csnArsVk/Ifhi3aO3bSG0mkSA81KACxR/xC1L8JJfmc=";
 
   nativeBuildInputs = [
-    pkg-config
     installShellFiles
+    pkg-config
     scdoc
+    wrapGAppsHook4
   ];
 
   buildInputs = [
     at-spi2-atk
+    glib
     gtk4
     gtk4-layer-shell
-    glib
   ];
 
   postPatch = ''

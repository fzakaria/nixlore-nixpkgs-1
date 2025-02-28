From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-diagnostic: fix by removing dangling symlink
Date: Fri, 28 Feb 2025 15:37:51 +0000
Message-ID: <385820.patch.c2601d1118b6@nixpkgs.nixlore.dev>
In-Reply-To: <385820@nixpkgs.nixlore.dev>
References: <385820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385820/commits/c2601d1118b68a54894b7a6a2599c8fa2c32d444
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-diagnostic/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coc-diagnostic/package.nix b/pkgs/by-name/co/coc-diagnostic/package.nix
index 6c67d2cb0149..c829dbbf415c 100644
--- a/pkgs/by-name/co/coc-diagnostic/package.nix
+++ b/pkgs/by-name/co/coc-diagnostic/package.nix
@@ -9,7 +9,7 @@
   npmHooks,
   nix-update-script,
 }:
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "coc-diagnostic";
   version = "0.24.1";
 
@@ -22,7 +22,7 @@ stdenvNoCC.mkDerivation rec {
   };
 
   yarnOfflineCache = fetchYarnDeps {
-    yarnLock = "${src}/yarn.lock";
+    yarnLock = "${finalAttrs.src}/yarn.lock";
     hash = "sha256-/WBOZKIIE2ERKuGwG+unXyam2JavPOuUeSIwZQ9RiHY=";
   };
 
@@ -33,6 +33,11 @@ stdenvNoCC.mkDerivation rec {
     npmHooks.npmInstallHook
   ];
 
+  # ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
+  postFixup = ''
+    unlink $out/lib/node_modules/coc-diagnostic/node_modules/.bin/node-which
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -41,4 +46,4 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pyrox0 ];
   };
-}
+})

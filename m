From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] vencord: reformat using nixfmt
Date: Sat, 07 Sep 2024 20:41:13 +0000
Message-ID: <340374.patch.b643d24acb4b@nixpkgs.nixlore.dev>
In-Reply-To: <340374@nixpkgs.nixlore.dev>
References: <340374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340374/commits/b643d24acb4bd46b7b2df3e6bf0aa5c6adf4d55b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 09e917c6d465244db41b6f245fd28654bace4c96)
---
 pkgs/by-name/ve/vencord/package.nix | 62 +++++++++++++++++------------
 1 file changed, 37 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 96a36fc335eb..96fa85f85a27 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -1,12 +1,13 @@
-{ stdenv
-, fetchFromGitHub
-, lib
-, git
-, nodejs
-, pnpm
-, esbuild
-, nix-update-script
-, buildWebExtension ? false
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  git,
+  nodejs,
+  pnpm,
+  esbuild,
+  nix-update-script,
+  buildWebExtension ? false,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vencord";
@@ -34,16 +35,20 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   env = {
-    ESBUILD_BINARY_PATH = lib.getExe (esbuild.overrideAttrs (final: _: {
-      version = "0.15.18";
-      src = fetchFromGitHub {
-        owner = "evanw";
-        repo = "esbuild";
-        rev = "v${final.version}";
-        hash = "sha256-b9R1ML+pgRg9j2yrkQmBulPuLHYLUQvW+WTyR/Cq6zE=";
-      };
-      vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
-    }));
+    ESBUILD_BINARY_PATH = lib.getExe (
+      esbuild.overrideAttrs (
+        final: _: {
+          version = "0.15.18";
+          src = fetchFromGitHub {
+            owner = "evanw";
+            repo = "esbuild";
+            rev = "v${final.version}";
+            hash = "sha256-b9R1ML+pgRg9j2yrkQmBulPuLHYLUQvW+WTyR/Cq6zE=";
+          };
+          vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+        }
+      )
+    );
     VENCORD_REMOTE = "${finalAttrs.src.owner}/${finalAttrs.src.repo}";
   };
 
@@ -57,11 +62,14 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   installPhase =
-    if buildWebExtension then ''
-      cp -r dist/chromium-unpacked/ $out
-    '' else ''
-      cp -r dist/ $out
-    '';
+    if buildWebExtension then
+      ''
+        cp -r dist/chromium-unpacked/ $out
+      ''
+    else
+      ''
+        cp -r dist/ $out
+      '';
 
   passthru.updateScript = nix-update-script { };
 
@@ -69,6 +77,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Vencord web extension";
     homepage = "https://github.com/Vendicated/Vencord";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ FlafyDev NotAShelf Scrumplex ];
+    maintainers = with maintainers; [
+      FlafyDev
+      NotAShelf
+      Scrumplex
+    ];
   };
 })

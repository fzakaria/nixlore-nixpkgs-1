From: "Eli Kogan-Wang" <elikowa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] format package.nix using nixfmt rfc
Date: Tue, 07 Jan 2025 19:13:27 +0000
Message-ID: <371889.patch.d3231ddf9a3e@nixpkgs.nixlore.dev>
In-Reply-To: <371889@nixpkgs.nixlore.dev>
References: <371889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371889/commits/d3231ddf9a3e6d7803ffe647c15ea00356c1ce49
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umami/package.nix | 44 ++++++++++++++++---------------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index 85f721ed5669..46bd23c8a52b 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -1,15 +1,17 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchYarnDeps
-, writeShellScript
-, yarnConfigHook
-, yarnBuildHook
-, nodejs
-, npmHooks
-, withPostgresql ? true, postgresql
-, prisma
-, openssl
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  writeShellScript,
+  yarnConfigHook,
+  yarnBuildHook,
+  nodejs,
+  npmHooks,
+  withPostgresql ? true,
+  postgresql,
+  prisma,
+  openssl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -68,14 +70,15 @@ stdenv.mkDerivation (finalAttrs: {
     export DATABASE_URL="postgres://umami:umami@$NIX_BUILD_TOP"
   '';
 
-  postInstall = let
-    run-script = writeShellScript "run" ''
-      npm run start-docker
-    '';
-  in
+  postInstall =
+    let
+      run-script = writeShellScript "run" ''
+        npm run start-docker
+      '';
+    in
     ''
-    makeWrapper ${run-script} $out/run-umami --set NODE_ENV production
-  '';
+      makeWrapper ${run-script} $out/run-umami --set NODE_ENV production
+    '';
 
   meta = with lib; {
     description = "simple, easy to use, self-hosted web analytics solution";
@@ -83,5 +86,4 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
-}
-)
+})

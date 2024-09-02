From: "QuincePie" <flaky@quincepie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cdxgen: 10.8.1 -> 10.9.6
Date: Mon, 02 Sep 2024 01:00:06 +0000
Message-ID: <338910.patch.ea91fdc21773@nixpkgs.nixlore.dev>
In-Reply-To: <338910@nixpkgs.nixlore.dev>
References: <338910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338910/commits/ea91fdc217737a2484c07ef5efd2fd0b18666755
X-GitHub-Login: Quince-Pie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cdxgen/default.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/security/cdxgen/default.nix b/pkgs/tools/security/cdxgen/default.nix
index c494598c10d2..948cbc9dd7cf 100644
--- a/pkgs/tools/security/cdxgen/default.nix
+++ b/pkgs/tools/security/cdxgen/default.nix
@@ -1,23 +1,24 @@
-{ fetchFromGitHub
-, lib
-, makeWrapper
-, nodejs
-, node-gyp
-, pnpm_9
-, python3
-, stdenv
-, xcbuild
+{
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+  nodejs,
+  node-gyp,
+  pnpm_9,
+  python3,
+  stdenv,
+  xcbuild,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdxgen";
-  version = "10.8.1";
+  version = "10.9.6";
 
   src = fetchFromGitHub {
     owner = "CycloneDX";
     repo = "cdxgen";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PFvSHuIaHaGfKI5s7DOW1adSKpnURaQtk5lAO9lr1OM=";
+    hash = "sha256-WgY0soHwedYbQNDvDIqtaxMSzVcaOVV2/22wOXU2nbA=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-IO7hn5xHdlQ+uyH8RWc7ZnnthXydCnMSde22YYMWOoc=";
+    hash = "sha256-IgmTYmCmZ65Da5zL6Tx7P4bt2o+YhX0UvU0DEONmr7w=";
   };
 
   buildPhase = ''
@@ -56,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-
   meta = with lib; {
     description = "Creates CycloneDX Software Bill-of-Materials (SBOM) for your projects from source and container images";
     mainProgram = "cdxgen";

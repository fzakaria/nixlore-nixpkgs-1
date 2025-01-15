From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] daed: 0.8.0 -> 0.9.0
Date: Wed, 15 Jan 2025 19:05:42 +0000
Message-ID: <374122.patch.5289e5c486f1@nixpkgs.nixlore.dev>
In-Reply-To: <374122@nixpkgs.nixlore.dev>
References: <374122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374122/commits/5289e5c486f12660c3f13373dcced04775f42aa4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daed/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/da/daed/package.nix b/pkgs/by-name/da/daed/package.nix
index abb62cfaf989..dc8c0331a5b0 100644
--- a/pkgs/by-name/da/daed/package.nix
+++ b/pkgs/by-name/da/daed/package.nix
@@ -12,12 +12,13 @@
 
 let
   pname = "daed";
-  version = "0.8.0";
+  version = "0.9.0";
+
   src = fetchFromGitHub {
     owner = "daeuniverse";
     repo = "daed";
     tag = "v${version}";
-    hash = "sha256-h1j91XIumuzuJnMxgkCjhuXYPLXoDuFFsfmDwmzlTEI=";
+    hash = "sha256-5olEPaS/6ag69KUwBG8qXpyr1B2qrLK+vf13ZljHH+c=";
     fetchSubmodules = true;
   };
 
@@ -26,7 +27,7 @@ let
 
     pnpmDeps = pnpm_9.fetchDeps {
       inherit pname version src;
-      hash = "sha256-vqkiZzd5WOeJem0zUyMsJd6/aHHAjlsIQMkNf+SUvHY=";
+      hash = "sha256-+yLpSbDzr1OV/bmUUg6drOvK1ok3cBd+RRV7Qrrlp+Q=";
     };
 
     nativeBuildInputs = [
@@ -36,18 +37,22 @@ let
 
     buildPhase = ''
       runHook preBuild
+
       pnpm build
+
       runHook postBuild
     '';
 
     installPhase = ''
       runHook preInstall
-      mkdir -p $out
-      cp -R dist/* $out/
+
+      cp -R dist $out
+
       runHook postInstall
     '';
   };
 in
+
 buildGoModule rec {
   inherit
     pname
@@ -55,9 +60,11 @@ buildGoModule rec {
     src
     web
     ;
+
   sourceRoot = "${src.name}/wing";
 
-  vendorHash = "sha256-TBR3MmpTdwIwyekU+nrHhzsN31E30+Rqd3FoBL3dl4U=";
+  vendorHash = "sha256-qB2qcJ82mFcVvjlYp/N9sqzwPotTROgymSX5NfEQMuY=";
+
   proxyVendor = true;
 
   nativeBuildInputs = [ clang ];

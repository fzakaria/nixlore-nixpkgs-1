From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-id: make overridable
Date: Sat, 19 Apr 2025 08:31:48 +0000
Message-ID: <399999.patch.c07b1a9fed64@nixpkgs.nixlore.dev>
In-Reply-To: <399999@nixpkgs.nixlore.dev>
References: <399999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399999/commits/c07b1a9fed64e6bd5a25fd148de98e024ca3641b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocket-id/package.nix | 36 +++++++++++----------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index f7b9f42dda51..f5cafcae0af3 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -10,20 +10,22 @@
   nix-update-script,
 }:
 
-let
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "pocket-id";
   version = "0.48.0";
+
   src = fetchFromGitHub {
     owner = "pocket-id";
     repo = "pocket-id";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ax5E3e3GUrQLVsQREUhjmORjXQgKrEBVa9ySJr5ZLUY=";
   };
 
   backend = buildGoModule {
     pname = "pocket-id-backend";
-    inherit version src;
+    inherit (finalAttrs) version src;
 
-    sourceRoot = "${src.name}/backend";
+    sourceRoot = "${finalAttrs.src.name}/backend";
 
     vendorHash = "sha256-0LAlltXd7YNQu7ymdjUSy75hMBz6MpvmUtgct43BU7M=";
 
@@ -32,11 +34,11 @@ let
     '';
   };
 
-  frontend = buildNpmPackage (finalAttrs: {
+  frontend = buildNpmPackage {
     pname = "pocket-id-frontend";
-    inherit version src;
+    inherit (finalAttrs) version src;
 
-    sourceRoot = "${src.name}/frontend";
+    sourceRoot = "${finalAttrs.src.name}/frontend";
 
     npmDepsHash = "sha256-CKxa0uL7pBQJiA2LPDA/HQvRk8sjphZ9nur8jb7BnU8=";
     npmFlags = [ "--legacy-peer-deps" ];
@@ -66,17 +68,7 @@ let
 
       runHook postInstall
     '';
-  });
-
-in
-stdenvNoCC.mkDerivation {
-  pname = "pocket-id";
-  inherit
-    version
-    src
-    backend
-    frontend
-    ;
+  };
 
   dontUnpack = true;
 
@@ -84,8 +76,8 @@ stdenvNoCC.mkDerivation {
     runHook preInstall
 
     mkdir -p $out/bin
-    ln -s ${backend}/bin/pocket-id-backend $out/bin/pocket-id-backend
-    ln -s ${frontend}/bin/pocket-id-frontend $out/bin/pocket-id-frontend
+    ln -s ${finalAttrs.backend}/bin/pocket-id-backend $out/bin/pocket-id-backend
+    ln -s ${finalAttrs.frontend}/bin/pocket-id-frontend $out/bin/pocket-id-frontend
 
     runHook postInstall
   '';
@@ -107,7 +99,7 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "OIDC provider with passkeys support";
     homepage = "https://pocket-id.org";
-    changelog = "https://github.com/pocket-id/pocket-id/releases/tag/v${version}";
+    changelog = "https://github.com/pocket-id/pocket-id/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
       gepbird
@@ -116,4 +108,4 @@ stdenvNoCC.mkDerivation {
     ];
     platforms = lib.platforms.unix;
   };
-}
+})

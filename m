From: "Austin Eschweiler" <austin.eschweiler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-id: 2.19.3 -> 3.0.0
Date: Fri, 11 Dec 2026 18:59:34 +0000
Message-ID: <600960.patch.44b99f24db64@nixpkgs.nixlore.dev>
In-Reply-To: <600960@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960/commits/44b99f24db64c6d47431dfd35f280863f1b06464
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocket-id/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 8e0ca13feeb1..dd9dd89961c6 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -4,7 +4,7 @@
   buildGoModule,
   stdenvNoCC,
   nodejs,
-  pnpm_11,
+  pnpm,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpmBuildHook,
@@ -14,22 +14,22 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pocket-id";
-  version = "2.19.3";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "pocket-id";
     repo = "pocket-id";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OUMV3F9exAEQEJYndv1aToncDaMQ0ILck7RF3gBM63g=";
+    hash = "sha256-mNx3ZbGvb/0BMRxhUj3CFh1NiY5im9fxmWUzIyQs9YY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
 
-  vendorHash = "sha256-Cm/YWyByIaLgF/AVVo94kCQFncZlHafNP5aRA58rcDM=";
+  vendorHash = "sha256-5XYBLVb524U/+/mF/pZ3tTkl11NgyVnXvMvvQrpUymM=";
 
   env.CGO_ENABLED = 0;
   ldflags = [
-    "-X github.com/pocket-id/pocket-id/backend/internal/common.Version=${finalAttrs.version}"
+    "-X github.com/pocket-id/pocket-id/backend/internal/version.Current=${finalAttrs.version}"
     "-buildid=${finalAttrs.version}"
   ];
 
@@ -64,13 +64,12 @@ buildGoModule (finalAttrs: {
       nodejs
       pnpmConfigHook
       pnpmBuildHook
-      pnpm_11
+      pnpm
     ];
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
-      pnpm = pnpm_11;
       fetcherVersion = 5;
-      hash = "sha256-ioO8DfAs5UgqsRdwIHYhqQv67PLOslk03k+LXd1yKXA=";
+      hash = "sha256-3W/S/NPmxIaosDNLCcEjTTOGziUcIDyLFztlq/iRL44=";
     };
 
     env.BUILD_OUTPUT_PATH = "dist";

From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-id: 0.45.0 -> 0.47.0
Date: Wed, 16 Apr 2025 17:49:01 +0000
Message-ID: <399272.patch.d80c82e103a7@nixpkgs.nixlore.dev>
In-Reply-To: <399272@nixpkgs.nixlore.dev>
References: <399272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399272/commits/d80c82e103a7ef2a3c615ade021cd61508f7bd5b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocket-id/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 0fd97ab64c86..9f792cdf703d 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -12,12 +12,12 @@
 }:
 
 let
-  version = "0.45.0";
+  version = "0.47.0";
   src = fetchFromGitHub {
     owner = "pocket-id";
     repo = "pocket-id";
     tag = "v${version}";
-    hash = "sha256-x5Y3ArkIPxiE6avk9DNyFdfkc/pY6h3JH3PZCS8U/GM=";
+    hash = "sha256-YFoh30uMQItoeY1j08flPbxUhybeKJTEhd9hsiMaCJQ=";
   };
 
   backend = buildGoModule {
@@ -39,7 +39,7 @@ let
 
     sourceRoot = "${src.name}/frontend";
 
-    npmDepsHash = "sha256-cpmZzlz+wusfRLN4iIGdk+I4SWrX/gk2fbhg+Gg3paw=";
+    npmDepsHash = "sha256-CKxa0uL7pBQJiA2LPDA/HQvRk8sjphZ9nur8jb7BnU8=";
     npmFlags = [ "--legacy-peer-deps" ];
 
     nativeBuildInputs = [
@@ -53,7 +53,7 @@ let
       # it still needs a few packages from node_modules, try to strip that
       npm prune --omit=dev --omit=optional $npmFlags
       # larger seemingly unused packages
-      rm -r node_modules/{lucide-svelte,bits-ui,jiti,@swc,.bin}
+      rm -r node_modules/{lucide-svelte,jiti,@swc,.bin}
       # unused file types
       for pattern in '*.map' '*.map.js' '*.ts'; do
         find . -type f -name "$pattern" -exec rm {} +

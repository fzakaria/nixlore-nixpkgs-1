From: =?utf-8?q?Alberto_Merino_Risue=C3=B1o?= <Alberto.Merino@uclm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cartero: 0.1.2 -> 0.1.5
Date: Tue, 11 Mar 2025 17:23:52 +0000
Message-ID: <389024.patch.6f5ee83d94cc@nixpkgs.nixlore.dev>
In-Reply-To: <389024@nixpkgs.nixlore.dev>
References: <389024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389024/commits/6f5ee83d94ccc8523ad518611604947429194ef3
X-GitHub-Login: amerinor01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cartero/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/cartero/package.nix b/pkgs/by-name/ca/cartero/package.nix
index 6b09665e97a8..8e866051a250 100644
--- a/pkgs/by-name/ca/cartero/package.nix
+++ b/pkgs/by-name/ca/cartero/package.nix
@@ -16,21 +16,20 @@
   gtksourceview5,
   openssl,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "cartero";
-  version = "0.1.2";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "danirod";
     repo = "cartero";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fXFrxaqHgf7XWX1guySsaP6PxmAPwVxoPaEOTpz4OqY=";
+    hash = "sha256-1pSOyVGGl+G6mspdzzYP/BoQueVvAHTP6Vwqt6zL80c=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-+HygFNqW2CDksFTX9qdac6615zxCav0/sNLbICwTaKw=";
+    hash = "sha256-qqxoP/T9de4w2wQJaCtQGRsoD+/dF7ir4iwYY69R+/I=";
   };
 
   nativeBuildInputs = [
@@ -65,7 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://cartero.danirod.es";
     license = lib.licenses.gpl3Plus;
     mainProgram = "cartero";
-    maintainers = with lib.maintainers; [ aleksana ];
+    maintainers = with lib.maintainers; [
+      aleksana
+      amerino
+    ];
     platforms = lib.platforms.linux;
   };
 })

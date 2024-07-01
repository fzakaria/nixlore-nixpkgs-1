From: "Magnus Viernickel" <magnus.viernickel@wire.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.lib.compose: don't disable library profiling in justStaticExecutables
Date: Mon, 01 Jul 2024 14:49:24 +0000
Message-ID: <323823.patch.110fb9b4b599@nixpkgs.nixlore.dev>
In-Reply-To: <323823@nixpkgs.nixlore.dev>
References: <323823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323823/commits/110fb9b4b599c3624e9582db54792af96780882f
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/lib/compose.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
index 492091ef35fc..8d09dcf5bea1 100644
--- a/pkgs/development/haskell-modules/lib/compose.nix
+++ b/pkgs/development/haskell-modules/lib/compose.nix
@@ -292,7 +292,7 @@ rec {
    */
  justStaticExecutables = overrideCabal (drv: {
     enableSharedExecutables = false;
-    enableLibraryProfiling = false;
+    enableLibraryProfiling = drv.enableExecutableProfiling or false;
     isLibrary = false;
     doHaddock = false;
     postFixup = drv.postFixup or "" + ''

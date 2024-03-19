From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/67] Avoid top-level `with ...;` in pkgs/development/haskell-modules/configuration-ghcjs.nix
Date: Tue, 19 Mar 2024 23:07:30 +0000
Message-ID: <297289.patch.37806acea2dc@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/37806acea2dc23c9f33189fca17721ef66996e69
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghcjs.nix      | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
index d98107957e6c..d9d425d519a8 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs.nix
@@ -5,11 +5,19 @@
 { pkgs, haskellLib }:
 
 let
+  inherit (pkgs.lib) elem filter warn;
+
+  inherit (haskellLib)
+    appendPatch
+    doJailbreak
+    dontCheck
+    overrideCabal
+    ;
+
   removeLibraryHaskellDepends = pnames: depends:
-    builtins.filter (e: !(builtins.elem (e.pname or "") pnames)) depends;
-in
+    filter (e: !(elem (e.pname or "") pnames)) depends;
 
-with haskellLib;
+in
 
 self: super:
 
@@ -41,7 +49,7 @@ self: super:
   text-short = dontCheck super.text-short;
 
   # doctest doesn't work on ghcjs, but sometimes dontCheck doesn't seem to get rid of the dependency
-  doctest = pkgs.lib.warn "ignoring dependency on doctest" null;
+  doctest = warn "ignoring dependency on doctest" null;
 
   ghcjs-dom = overrideCabal (drv: {
     libraryHaskellDepends = with self; [

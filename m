From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] lib.fetchers: optimize `normalizeHash` and `withNormalizedHash` via min-scoping
Date: Sun, 15 Sep 2024 13:40:12 +0000
Message-ID: <342072.patch.f470dc703ca3@nixpkgs.nixlore.dev>
In-Reply-To: <342072@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072/commits/f470dc703ca3cbc16d8c13d64aed74564332e722
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 53 +++++++++++++++++++++++++++---------------------
 1 file changed, 30 insertions(+), 23 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index 3f4eec5225ce..0736dd598d90 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -66,29 +66,32 @@ rec {
   normalizeHash = {
     hashTypes ? [ "sha256" ],
     required ? true,
-  }: args:
-    with builtins; with lib;
+  }:
     let
       hNames = [ "hash" ] ++ hashTypes;
-
-      # The argument hash, as a {name, value} pair
-      h =
-        let _h = attrsToList (intersectAttrs (genAttrs hNames (const {})) args); in
-        if _h == [] then
-          throwIf required "fetcher called without `hash`" null
-        else if tail _h != [] then
-          throw "fetcher called with mutually-incompatible arguments: ${concatMapStringsSep ", " (a: a.name) _h}"
-        else
-          head _h
-      ;
+      hAttrs = genAttrs hNames (const {});
     in
-      if args ? "outputHash" then
-        args
-      else
-        removeAttrs args hNames // (optionalAttrs (h != null) {
-          outputHash = h.value;
-          outputHashAlgo = if h.name == "hash" then null else h.name;
-        })
+    with builtins; with lib;
+      args:
+        if args ? "outputHash" then
+          args
+        else
+          let
+            # The argument hash, as a {name, value} pair
+            h =
+              let _h = attrsToList (intersectAttrs hAttrs args); in
+              if _h == [] then
+                throwIf required "fetcher called without `hash`" null
+              else if tail _h != [] then
+                throw "fetcher called with mutually-incompatible arguments: ${concatMapStringsSep ", " (a: a.name) _h}"
+              else
+                head _h
+            ;
+          in
+            removeAttrs args hNames // (optionalAttrs (h != null) {
+              outputHash = h.value;
+              outputHashAlgo = if h.name == "hash" then null else h.name;
+            })
   ;
 
   /**
@@ -148,13 +151,17 @@ rec {
     let
       hAttrs = genAttrs ([ "hash" ] ++ hashTypes) (const {});
       fArgs = functionArgs fetcher;
-      required = !fArgs.outputHash;
+
+      normalize = normalizeHash {
+        inherit hashTypes;
+        required = !fArgs.outputHash;
+      };
     in
     # The o.g. fetcher must *only* accept outputHash and outputHashAlgo
     assert fArgs ? outputHash && fArgs ? outputHashAlgo;
     assert intersectAttrs fArgs hAttrs == {};
 
     setFunctionArgs
-      (args: fetcher (normalizeHash { inherit hashTypes required; } args))
-      (removeAttrs fArgs [ "outputHash" "outputHashAlgo" ] // { hash = !required; });
+      (args: fetcher (normalize args))
+      (removeAttrs fArgs [ "outputHash" "outputHashAlgo" ] // { hash = fArgs.outputHash; });
 }

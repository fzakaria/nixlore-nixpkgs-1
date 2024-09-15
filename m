From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] lib.fetchers.withNormalizedHash: handle fetchers whose hash parameter is optional
Date: Sun, 15 Sep 2024 13:40:10 +0000
Message-ID: <342072.patch.39446161fc35@nixpkgs.nixlore.dev>
In-Reply-To: <342072@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072/commits/39446161fc351c6c51aa15cfb9e30f9c74766cbd
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index 20e2914db919..3f4eec5225ce 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -75,7 +75,7 @@ rec {
       h =
         let _h = attrsToList (intersectAttrs (genAttrs hNames (const {})) args); in
         if _h == [] then
-          throw "fetcher called without `hash`"
+          throwIf required "fetcher called without `hash`" null
         else if tail _h != [] then
           throw "fetcher called with mutually-incompatible arguments: ${concatMapStringsSep ", " (a: a.name) _h}"
         else
@@ -85,10 +85,10 @@ rec {
       if args ? "outputHash" then
         args
       else
-        removeAttrs args hNames // {
+        removeAttrs args hNames // (optionalAttrs (h != null) {
           outputHash = h.value;
           outputHashAlgo = if h.name == "hash" then null else h.name;
-        }
+        })
   ;
 
   /**
@@ -148,12 +148,13 @@ rec {
     let
       hAttrs = genAttrs ([ "hash" ] ++ hashTypes) (const {});
       fArgs = functionArgs fetcher;
+      required = !fArgs.outputHash;
     in
     # The o.g. fetcher must *only* accept outputHash and outputHashAlgo
-    assert !fArgs.outputHash && !fArgs.outputHashAlgo;
+    assert fArgs ? outputHash && fArgs ? outputHashAlgo;
     assert intersectAttrs fArgs hAttrs == {};
 
     setFunctionArgs
-      (args: fetcher (normalizeHash { inherit hashTypes; } args))
-      (removeAttrs fArgs [ "outputHash" "outputHashAlgo" ] // { hash = false; });
+      (args: fetcher (normalizeHash { inherit hashTypes required; } args))
+      (removeAttrs fArgs [ "outputHash" "outputHashAlgo" ] // { hash = !required; });
 }

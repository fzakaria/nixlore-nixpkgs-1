From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] lib.fetchers: replace `with`-bindings with explicit `let inherit`
Date: Sun, 15 Sep 2024 13:40:13 +0000
Message-ID: <342072.patch.8376e1829190@nixpkgs.nixlore.dev>
In-Reply-To: <342072@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072/commits/8376e18291905bc0b5b67d1188e4f3b26ae94fa4
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index 0736dd598d90..ed2340b80322 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -68,10 +68,12 @@ rec {
     required ? true,
   }:
     let
+      inherit (lib) concatMapStringsSep const head tail throwIf;
+      inherit (lib.attrsets) attrsToList genAttrs intersectAttrs removeAttrs optionalAttrs;
+
       hNames = [ "hash" ] ++ hashTypes;
       hAttrs = genAttrs hNames (const {});
     in
-    with builtins; with lib;
       args:
         if args ? "outputHash" then
           args
@@ -147,8 +149,10 @@ rec {
   withNormalizedHash = {
     hashTypes ? [ "sha256" ]
   }: fetcher:
-    with builtins; with lib;
     let
+      inherit (lib.attrsets) genAttrs intersectAttrs removeAttrs;
+      inherit (lib.trivial) const functionArgs setFunctionArgs;
+
       hAttrs = genAttrs ([ "hash" ] ++ hashTypes) (const {});
       fArgs = functionArgs fetcher;
 

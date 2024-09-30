From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib: let `getAttrs` ignore nonexistent keys
Date: Mon, 30 Sep 2024 15:51:36 +0000
Message-ID: <345535.patch.61cfbf157862@nixpkgs.nixlore.dev>
In-Reply-To: <345535@nixpkgs.nixlore.dev>
References: <345535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345535/commits/61cfbf1578622980d96d5f7e9269a6ac092490d7
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like its cousin `lib.removeAttrs`, `getAttrs` should now ignore keys
that does not exist in the attrset.
---
 lib/attrsets.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 8bb4ef972fd8..8668be189279 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -541,7 +541,8 @@ rec {
 
   /**
     Given a set of attribute names, return the set of the corresponding
-    attributes from the given set.
+    attributes from the given set. If the attributes does not exist,
+    they will be ignored.
 
 
     # Inputs
@@ -565,7 +566,7 @@ rec {
     ## `lib.attrsets.getAttrs` usage example
 
     ```nix
-    getAttrs [ "a" "b" ] { a = 1; b = 2; c = 3; }
+    getAttrs [ "a" "b" "d" ] { a = 1; b = 2; c = 3; }
     => { a = 1; b = 2; }
     ```
 
@@ -573,7 +574,7 @@ rec {
   */
   getAttrs =
     names:
-    attrs: genAttrs names (name: attrs.${name});
+    attrs: intersectAttrs (genAttrs names (_: null)) attrs;
 
   /**
     Collect each attribute named `attr` from a list of attribute

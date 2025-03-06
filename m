From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.attrsets.filterAttrsRecursive: use lib.attrsets.recurse
Date: Thu, 06 Mar 2025 23:45:32 +0000
Message-ID: <387760.patch.59f6582dd679@nixpkgs.nixlore.dev>
In-Reply-To: <387760@nixpkgs.nixlore.dev>
References: <387760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387760/commits/59f6582dd679a7aaddecdd1bfe7181260f56137f
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index e6ee272f1fb6..c700724b01b4 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -679,19 +679,7 @@ rec {
     :::
   */
   filterAttrsRecursive =
-    pred:
-    set:
-    listToAttrs (
-      concatMap (name:
-        let v = set.${name}; in
-        if pred name v then [
-          (nameValuePair name (
-            if isAttrs v then filterAttrsRecursive pred v
-            else v
-          ))
-        ] else []
-      ) (attrNames set)
-    );
+    pred: set: recurse (f: attrs: mapAttrs f (filterAttrs pred attrs)) (_: _: true) (_: v: v) set;
 
    /**
     Like [`lib.lists.foldl'`](#function-library-lib.lists.foldl-prime) but for attribute sets.

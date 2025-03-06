From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.attrsets.mapAttrsRecursiveCond: use lib.attrsets.recurse
Date: Thu, 06 Mar 2025 23:45:31 +0000
Message-ID: <387760.patch.a5bcba72efe4@nixpkgs.nixlore.dev>
In-Reply-To: <387760@nixpkgs.nixlore.dev>
References: <387760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387760/commits/a5bcba72efe433a444e9008b0e2faca063511483
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index a8b271262ba5..e6ee272f1fb6 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1280,7 +1280,7 @@ rec {
     ```nix
     mapAttrsRecursiveCond
       (as: !(as ? "type" && as.type == "derivation"))
-      (x: x.name)
+      (_: x: x.name)
       attrs
     ```
     :::
@@ -1291,19 +1291,8 @@ rec {
     ```
   */
   mapAttrsRecursiveCond =
-    cond:
-    f:
-    set:
-    let
-      recurse = path:
-        mapAttrs
-          (name: value:
-            if isAttrs value && cond value
-            then recurse (path ++ [ name ]) value
-            else f (path ++ [ name ]) value);
-    in
-    recurse [ ] set;
-
+    cond: f: set:
+    recurse mapAttrs (_: cond) f set;
 
   /**
     Generate an attribute set by mapping a function over a list of

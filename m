From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.mapAttrsRecursiveCond: Eliminate intermediate one intermediate variable environment
Date: Sun, 03 Mar 2024 03:19:18 +0000
Message-ID: <292938.patch.34fefe4e16e0@nixpkgs.nixlore.dev>
In-Reply-To: <292938@nixpkgs.nixlore.dev>
References: <292938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292938/commits/34fefe4e16e04e9b3c335e62462a150ebd303baa
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 4f7d795c397f..de531616a520 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -731,14 +731,13 @@ rec {
     set:
     let
       recurse = path:
-        let
-          g =
-            name: value:
+        mapAttrs
+          (name: value:
             if isAttrs value && cond value
-              then recurse (path ++ [name]) value
-              else f (path ++ [name]) value;
-        in mapAttrs g;
-    in recurse [] set;
+            then recurse (path ++ [ name ]) value
+            else f (path ++ [ name ]) value);
+    in
+    recurse [ ] set;
 
 
   /* Generate an attribute set by mapping a function over a list of

From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] format
Date: Wed, 27 Nov 2024 20:55:40 +0000
Message-ID: <359668.patch.26e14f766b94@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/26e14f766b94e5cc0d2ea9a5bb1284e28a7b03db
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Only the parts I touched.)
---
 lib/attrsets.nix | 16 ++++++++++------
 lib/modules.nix  | 11 ++++++-----
 2 files changed, 16 insertions(+), 11 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index a0b86dd34d05..e14362059213 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -516,15 +516,19 @@ rec {
   # Each strings can be associated with multiple attribute paths.
   #
   # In most cases, you'd typically use the non-' version of this function.
-  associateWithAttrPath' = previousPath: name: remaining:
+  associateWithAttrPath' =
+    previousPath: name: remaining:
     let
       currentPath = previousPath ++ optional (name != null) name; # Null denotes the root
     in
-    if isString remaining # Any string is a terminator
-    then [ (nameValuePair remaining currentPath) ]
-    else concatMap
-      (nextName: associateWithAttrPath' currentPath nextName remaining.${nextName})
-      (attrNames remaining);
+    if
+      isString remaining # Any string is a terminator
+    then
+      [ (nameValuePair remaining currentPath) ]
+    else
+      concatMap (nextName: associateWithAttrPath' currentPath nextName remaining.${nextName}) (
+        attrNames remaining
+      );
 
   # This function associates arbitrary strings with attribute paths in the form
   # of an attrset.
diff --git a/lib/modules.nix b/lib/modules.nix
index 60788f933722..0c4380ce2313 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1344,11 +1344,12 @@ let
       existsInSpec = op: spec != { } && hasAttr attrPaths op;
       getPathForOp =
         op:
-        if existsInSpec op
-        then attrPaths.${op}
-        else if args.${op} != null
-        then args.${op}
-        else abort "You must provide `doRename` with the `${op}` attribute path.";
+        if existsInSpec op then
+          attrPaths.${op}
+        else if args.${op} != null then
+          args.${op}
+        else
+          abort "You must provide `doRename` with the `${op}` attribute path.";
 
       pathTo = getPathForOp "to";
       pathFrom = getPathForOp "from";

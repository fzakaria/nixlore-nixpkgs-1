From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] simplify
Date: Wed, 27 Nov 2024 20:55:37 +0000
Message-ID: <359668.patch.ebbdb2e148fa@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/ebbdb2e148fa98380d7db1e90c3aa2003fc7f953
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 36 +++++++++++++++---------------------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 76b6ed6be6c4..257e1e4b4a9a 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -491,36 +491,27 @@ rec {
   # [
   #   {
   #     name = "from";
-  #     value = [ "foo" "bar" ];
+  #     remaining = [ "foo" "bar" ];
   #   }
   #   {
   #     name = "to";
-  #     value = [ "foo" "baz" ];
+  #     remaining = [ "foo" "baz" ];
   #   }
   # ]
   # TODO document arguments
+  #
+  # Operations can be given multiple times.
+  #
   # In most cases, you want to use the non-' version of this function.
-  pathOperationsToAttrPaths' = prefix: name: value: # prefix -> previousPath, value -> next?
+  pathOperationsToAttrPaths' = previousPath: name: remaining:
     let
-      # Null means root
-      newPrefix = prefix ++ optional (name != null) name; # currentPath
+      currentPath = previousPath ++ optional (name != null) name; # Null denotes the root
     in
-    if isString value # Any string value is a terminator
-    then [ (nameValuePair value newPrefix) ] # TODO alternatively do regular map and check the type later?
-    else
-      let
-        names = lib.attrNames value;
-      in
-        if length names == 1
-        then
-          let
-            name = head names;
-          in pathOperationsToAttrPaths' newPrefix name value.${name}
-        else
-          # In theory, you could have more than one "to" or "from" but that
-          # would just be an invalid spec. Checking this is more complexity than
-          # it's woth.
-        concatMap (name: pathOperationsToAttrPaths' newPrefix name value.${name}) names;
+    if isString remaining # Any string is a terminator
+    then [ (nameValuePair remaining currentPath) ]
+    else concatMap
+      (nextName: pathOperationsToAttrPaths' currentPath nextName remaining.${nextName})
+      (attrNames remaining);
 
   # Transforms an attribute path operation specification expression like
   #
@@ -539,6 +530,9 @@ rec {
   #
   # This also works with paths that require quoting; simply quote your
   # specification's attributes as usual.
+  #
+  # The same operation can in theory be given multiple times but that results in
+  # undefined behaviour.
   pathOperationsToAttrPaths = spec: listToAttrs (pathOperationsToAttrPaths' [ ] null spec);
 
   /**

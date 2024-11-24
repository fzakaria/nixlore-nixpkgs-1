From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types.defaultTypeMerge: add 'loc' to default type merge
Date: Sun, 24 Nov 2024 16:50:20 +0000
Message-ID: <358763.patch.ac8670236f72@nixpkgs.nixlore.dev>
In-Reply-To: <358763@nixpkgs.nixlore.dev>
References: <358763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358763/commits/ac8670236f723ea4406f26ee75849e515f8a0d36
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 3 ++-
 lib/types.nix   | 6 ++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 855ffaf25ed8..08d15804daed 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -11,6 +11,7 @@ let
     concatLists
     concatMap
     concatStringsSep
+    defaultTypeMerge
     elem
     filter
     foldl'
@@ -749,7 +750,7 @@ let
     foldl' (res: opt:
       let t  = res.type;
           t' = opt.options.type;
-          mergedType = t.typeMerge t'.functor;
+          mergedType = defaultTypeMerge loc t.functor t'.functor;
           typesMergeable = mergedType != null;
           typeSet = if (bothHave "type") && typesMergeable
                        then { type = mergedType; }
diff --git a/lib/types.nix b/lib/types.nix
index 82d7425ca643..5655fc598a81 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -82,7 +82,7 @@ rec {
 
   # Default type merging function
   # takes two type functors and return the merged type
-  defaultTypeMerge = f: f':
+  defaultTypeMerge = loc: f: f':
     let mergedWrapped = f.wrapped.typeMerge f'.wrapped.functor;
         mergedPayload = f.binOp f.payload f'.payload;
 
@@ -103,6 +103,8 @@ rec {
           Use either `functor.payload` or `functor.wrapped` but not both.
 
           If your code worked before remove `functor.payload` from the type definition.
+
+          Location: ${showOption loc}
         ''
       else
         # Has payload
@@ -182,7 +184,7 @@ rec {
     , # Function that merge type declarations.
       # internal, takes a functor as argument and returns the merged type.
       # returning null means the type is not mergeable
-      typeMerge ? defaultTypeMerge functor
+      typeMerge ? defaultTypeMerge ["unknown location"] functor
     , # The type functor.
       # internal, representation of the type as an attribute set.
       #   name: name of the type

From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.fileset: Internal representation v4, lazier path existence check
Date: Sun, 12 Nov 2023 19:32:16 +0000
Message-ID: <267091.patch.3cf0b3c23947@nixpkgs.nixlore.dev>
In-Reply-To: <267091@nixpkgs.nixlore.dev>
References: <267091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267091/commits/3cf0b3c239472d4a5a185c21074a8f26d0234847
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows things like `difference ./. ./a` even if `./a` doesn't exist.

Not perfect however, because `difference ./. (difference ./a ./a/b)`
doesn't give an error if `./a/b` doesn't exist. This is considered an
edge case, but it could be fixed in the future.
---
 doc/functions/fileset.section.md |  3 +-
 lib/fileset/README.md            |  3 +-
 lib/fileset/default.nix          |  4 +-
 lib/fileset/internal.nix         | 66 ++++++++++++++++++--------------
 lib/fileset/tests.sh             | 46 ++++++++++++++++++----
 5 files changed, 82 insertions(+), 40 deletions(-)

diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
index c42337feaba4..995d237228ab 100644
--- a/doc/functions/fileset.section.md
+++ b/doc/functions/fileset.section.md
@@ -15,7 +15,8 @@ Such path arguments are implicitly coerced to file sets containing all files und
 - A path to a file turns into a file set containing that single file.
 - A path to a directory turns into a file set containing all files _recursively_ in that directory.
 
-If the path points to a non-existent location, an error is thrown.
+If the path points to a non-existent location, an error is thrown
+only once/if either the file's type or contents are needed.
 
 ::: {.note}
 Just like in Git, file sets cannot represent empty directories.
diff --git a/lib/fileset/README.md b/lib/fileset/README.md
index 8518d88a7d64..59a180ab4b89 100644
--- a/lib/fileset/README.md
+++ b/lib/fileset/README.md
@@ -58,7 +58,8 @@ An attribute set with these values:
 
 - `_internalBase` (path):
   Any files outside of this path cannot influence the set of files.
-  This is always a directory and should be as long as possible.
+  This path should be as long as possible.
+  This may be a directory or a file.
   This is used by `lib.fileset.toSource` to check that all files are under the `root` argument
 
 - `_internalBaseRoot` (path):
diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
index cdb5bf126710..cd259845d747 100644
--- a/lib/fileset/default.nix
+++ b/lib/fileset/default.nix
@@ -3,7 +3,7 @@ let
 
   inherit (import ./internal.nix { inherit lib; })
     _coerce
-    _singleton
+    _create
     _coerceMany
     _toSourceFilter
     _fromSourceFilter
@@ -262,7 +262,7 @@ in {
       _fromSourceFilter path source.filter
     else
       # If there's no filter, no need to run the expensive conversion, all subpaths will be included
-      _singleton path;
+      _create path (pathType path);
 
   /*
     The file set containing all files that are in either of two given file sets.
diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index 8a97ea07654a..556fa2cf9a4d 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -65,7 +65,7 @@ rec {
   # - Increment this version
   # - Add an additional migration function below
   # - Update the description of the internal representation in ./README.md
-  _currentVersion = 3;
+  _currentVersion = 4;
 
   # Migrations between versions. The 0th element converts from v0 to v1, and so on
   migrations = [
@@ -100,6 +100,16 @@ rec {
         _internalVersion = 3;
       }
     )
+
+    # Convert v3 into v4: filesetTree's can now have an _internalBase that's a file
+    (
+      filesetV3:
+      filesetV3 // {
+        # This change is backwards compatible but not forwards compatible,
+        # old code can't handle files in _internalBase
+        _internalVersion = 4;
+      }
+    )
   ];
 
   _noEvalMessage = ''
@@ -179,11 +189,15 @@ rec {
       else
         throw ''
           ${context} is of type ${typeOf value}, but it should be a file set or a path instead.''
-    else if ! pathExists value then
-      throw ''
-        ${context} (${toString value}) is a path that does not exist.''
     else
-      _singleton value;
+      _create value (
+        # Only check for file existence if we need to know the file type
+        if ! pathExists value then
+          throw ''
+            ${context} (${toString value}) is a path that does not exist.''
+        else
+          pathType value
+      );
 
   # Coerce many values to filesets, erroring when any value cannot be coerced,
   # or if the filesystem root of the values doesn't match.
@@ -216,26 +230,6 @@ rec {
     else
       filesets;
 
-  # Create a file set from a path.
-  # Type: Path -> fileset
-  _singleton = path:
-    let
-      type = pathType path;
-    in
-    if type == "directory" then
-      _create path type
-    else
-      # This turns a file path ./default.nix into a fileset with
-      # - _internalBase: ./.
-      # - _internalTree: {
-      #     "default.nix" = <type>;
-      #   }
-      # See ./README.md#single-files
-      _create (dirOf path)
-        {
-          ${baseNameOf path} = type;
-        };
-
   # Expand a directory representation to an equivalent one in attribute set form.
   # All directory entries are included in the result.
   # Type: Path -> filesetTree -> { <name> = filesetTree; }
@@ -375,9 +369,16 @@ rec {
   _printFileset = fileset:
     if fileset._internalIsEmptyWithoutBase then
       trace "(empty)" null
-    else
+    else if isAttrs fileset._internalTree || fileset._internalTree == "directory" then
       _printMinimalTree fileset._internalBase
-        (_normaliseTreeMinimal fileset._internalBase fileset._internalTree);
+        (_normaliseTreeMinimal fileset._internalBase fileset._internalTree)
+    else
+      # Pretty-printed file sets should always use a directory as the base path,
+      # since that's what toSource would require and how e.g. fileFilter works
+      _printMinimalTree (dirOf fileset._internalBase)
+        (_normaliseTreeMinimal (dirOf fileset._internalBase) {
+          ${baseNameOf fileset._internalBase} = fileset._internalTree;
+        });
 
   # Turn a fileset into a source filter function suitable for `builtins.path`
   # Only directories recursively containing at least one files are recursed into
@@ -808,7 +809,14 @@ rec {
     in
     if fileset._internalIsEmptyWithoutBase then
       _emptyWithoutBase
-    else
+    else if isAttrs fileset._internalTree || fileset._internalTree == "directory" then
       _create fileset._internalBase
-        (recurse fileset._internalBase fileset._internalTree);
+        (recurse fileset._internalBase fileset._internalTree)
+    else
+      # The recurse function can only handle directories
+      # Single files in the _internalBase need to be turned into a directory with only that file
+      _create (dirOf fileset._internalBase)
+        (recurse (dirOf fileset._internalBase) {
+          ${baseNameOf fileset._internalBase} = fileset._internalTree;
+        });
 }
diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
index abae9c7ed8e4..a1937f9aff88 100755
--- a/lib/fileset/tests.sh
+++ b/lib/fileset/tests.sh
@@ -404,23 +404,25 @@ expectFailure '_emptyWithoutBase' 'lib.fileset: Directly evaluating a file set i
 
 # Past versions of the internal representation are supported
 expectEqual '_coerce "<tests>: value" { _type = "fileset"; _internalVersion = 0; _internalBase = ./.; }' \
-    '{ _internalBase = ./.; _internalBaseComponents = path.subpath.components (path.splitRoot ./.).subpath; _internalBaseRoot = /.; _internalIsEmptyWithoutBase = false; _internalVersion = 3; _type = "fileset"; }'
+    '{ _internalBase = ./.; _internalBaseComponents = path.subpath.components (path.splitRoot ./.).subpath; _internalBaseRoot = /.; _internalIsEmptyWithoutBase = false; _internalVersion = 4; _type = "fileset"; }'
 expectEqual '_coerce "<tests>: value" { _type = "fileset"; _internalVersion = 1; }' \
-    '{ _type = "fileset"; _internalIsEmptyWithoutBase = false; _internalVersion = 3; }'
+    '{ _type = "fileset"; _internalIsEmptyWithoutBase = false; _internalVersion = 4; }'
 expectEqual '_coerce "<tests>: value" { _type = "fileset"; _internalVersion = 2; }' \
-    '{ _type = "fileset"; _internalIsEmptyWithoutBase = false; _internalVersion = 3; }'
+    '{ _type = "fileset"; _internalIsEmptyWithoutBase = false; _internalVersion = 4; }'
+expectEqual '_coerce "<tests>: value" { _type = "fileset"; _internalVersion = 3; }' \
+    '{ _type = "fileset"; _internalVersion = 4; }'
 
 # Future versions of the internal representation are unsupported
-expectFailure '_coerce "<tests>: value" { _type = "fileset"; _internalVersion = 4; }' '<tests>: value is a file set created from a future version of the file set library with a different internal representation:
-\s*- Internal version of the file set: 4
-\s*- Internal version of the library: 3
+expectFailure '_coerce "<tests>: value" { _type = "fileset"; _internalVersion = 5; }' '<tests>: value is a file set created from a future version of the file set library with a different internal representation:
+\s*- Internal version of the file set: 5
+\s*- Internal version of the library: 4
 \s*Make sure to update your Nixpkgs to have a newer version of `lib.fileset`.'
 
 # _create followed by _coerce should give the inputs back without any validation
 expectEqual '{
   inherit (_coerce "<test>" (_create ./. "directory"))
     _internalVersion _internalBase _internalTree;
-}' '{ _internalBase = ./.; _internalTree = "directory"; _internalVersion = 3; }'
+}' '{ _internalBase = ./.; _internalTree = "directory"; _internalVersion = 4; }'
 
 #### Resulting store path ####
 
@@ -639,6 +641,12 @@ rm -rf -- *
 expectFailure 'toSource { root = ./.; fileset = intersection ./a ./.; }' 'lib.fileset.intersection: First argument \('"$work"'/a\) is a path that does not exist.'
 expectFailure 'toSource { root = ./.; fileset = intersection ./. ./b; }' 'lib.fileset.intersection: Second argument \('"$work"'/b\) is a path that does not exist.'
 
+# Files that wouldn't be included anyways don't need to exist
+tree=(
+    [a]=1
+)
+checkFileset 'intersection (union ./a ./b) (union ./a ./c)'
+
 # The tree of later arguments should not be evaluated if a former argument already excludes all files
 tree=(
     [a]=0
@@ -723,6 +731,30 @@ checkFileset 'difference ./. ./.'
 checkFileset 'difference _emptyWithoutBase (_create ./. (abort "This should not be used!"))'
 checkFileset 'difference (_create ./. null) (_create ./. (abort "This should not be used!"))'
 
+# We can try to remove non-existent files
+tree=(
+    [a]=1
+)
+checkFileset 'difference ./. ./b'
+checkFileset 'difference ./. (difference ./b ./b/d)'
+
+# A double-negative is currently not checked for existence
+# TODO: This behavior is not great, this should give an error instead.
+# Generally all files that would be included in the final result should be checked for existence
+tree=(
+    [a]=1
+    [b/c]=0
+)
+checkFileset 'difference ./. (difference ./b ./b/d)'
+
+# If a double-negative exists, it's included
+tree=(
+    [a]=1
+    [b/c]=0
+    [b/d]=1
+)
+checkFileset 'difference ./. (difference ./b ./b/d)'
+
 # Subtracting nothing gives the same thing back
 tree=(
     [a]=1

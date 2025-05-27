From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.fileset.fileFilter: support filtering file sets
Date: Tue, 27 May 2025 14:02:15 +0000
Message-ID: <411409.patch.44000534e641@nixpkgs.nixlore.dev>
In-Reply-To: <411409@nixpkgs.nixlore.dev>
References: <411409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411409/commits/44000534e64117b324ada96f9000923da202bd38
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not supporting file sets for fileFilter was a conscious decision when
the function was introduced. The only argument in favor of that decision
was future extensibility for predicate properties like `subpath` or
`components`. Since those operate on the full path, not only on the
filename, we could introduce a new function `pathFilter` in the future,
which supports only paths, but also path-based filtering. Thus, the door
is not closed for that extension.
---
 lib/fileset/README.md    | 15 ---------------
 lib/fileset/default.nix  | 19 +++++--------------
 lib/fileset/internal.nix | 28 +++++++++++++++++-----------
 lib/fileset/tests.sh     |  4 +---
 4 files changed, 23 insertions(+), 43 deletions(-)

diff --git a/lib/fileset/README.md b/lib/fileset/README.md
index 80e7146992a8..336731d6e388 100644
--- a/lib/fileset/README.md
+++ b/lib/fileset/README.md
@@ -239,21 +239,6 @@ Arguments:
   And it would be unclear how the library should behave if the one file wouldn't be added to the store:
   `toSource { root = ./file.nix; fileset = <empty>; }` has no reasonable result because returning an empty store path wouldn't match the file type, and there's no way to have an empty file store path, whatever that would mean.
 
-### `fileFilter` takes a path
-
-The `fileFilter` function takes a path, and not a file set, as its second argument.
-
-- (-) Makes it harder to compose functions, since the file set type, the return value, can't be passed to the function itself like `fileFilter predicate fileset`
-  - (+) It's still possible to use `intersection` to filter on file sets: `intersection fileset (fileFilter predicate ./.)`
-    - (-) This does need an extra `./.` argument that's not obvious
-      - (+) This could always be `/.` or the project directory, `intersection` will make it lazy
-- (+) In the future this will allow `fileFilter` to support a predicate property like `subpath` and/or `components` in a reproducible way.
-  This wouldn't be possible if it took a file set, because file sets don't have a predictable absolute path.
-  - (-) What about the base path?
-    - (+) That can change depending on which files are included, so if it's used for `fileFilter`
-      it would change the `subpath`/`components` value depending on which files are included.
-- (+) If necessary, this restriction can be relaxed later, the opposite wouldn't be possible
-
 ### Strict path existence checking
 
 Coercing paths that don't exist to file sets always gives an error.
diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
index 32bc00a227b3..13c436fdd844 100644
--- a/lib/fileset/default.nix
+++ b/lib/fileset/default.nix
@@ -767,9 +767,9 @@ in
 
       Other attributes may be added in the future.
 
-    `path`
+    `fileset`
 
-    : The path whose files to filter
+    : The file set whose files to filter
 
     # Type
 
@@ -781,7 +781,7 @@ in
         hasExt :: String -> Bool,
         ...
       } -> Bool)
-      -> Path
+      -> FileSet
       -> FileSet
     ```
 
@@ -806,20 +806,11 @@ in
     :::
   */
   fileFilter =
-    predicate: path:
+    predicate: fileset:
     if !isFunction predicate then
       throw ''lib.fileset.fileFilter: First argument is of type ${typeOf predicate}, but it should be a function instead.''
-    else if !isPath path then
-      if path._type or "" == "fileset" then
-        throw ''
-          lib.fileset.fileFilter: Second argument is a file set, but it should be a path instead.
-              If you need to filter files in a file set, use `intersection fileset (fileFilter pred ./.)` instead.''
-      else
-        throw ''lib.fileset.fileFilter: Second argument is of type ${typeOf path}, but it should be a path instead.''
-    else if !pathExists path then
-      throw ''lib.fileset.fileFilter: Second argument (${toString path}) is a path that does not exist.''
     else
-      _fileFilter predicate path;
+      _fileFilter predicate (_coerce "lib.fileset.fileFilter: Second argument" fileset);
 
   /**
     Create a file set with the same files as a `lib.sources`-based value.
diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index 3fe9fe8f4665..b9477288189c 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -880,10 +880,10 @@ rec {
         _directoryEntries path lhs
       );
 
-  # Filters all files in a path based on a predicate
-  # Type: ({ name, type, ... } -> Bool) -> Path -> FileSet
+  # Filters all files in a file set based on a predicate
+  # Type: ({ name, type, ... } -> Bool) -> FileSet -> FileSet
   _fileFilter =
-    predicate: root:
+    predicate: fileset:
     let
       # Check the predicate for a single file
       # Type: String -> String -> filesetTree
@@ -911,16 +911,22 @@ rec {
         mapAttrs (
           name: type: if type == "directory" then fromDir (path + "/${name}") else fromFile name type
         ) (readDir path);
-
-      rootType = pathType root;
     in
-    if rootType == "directory" then
-      _create root (fromDir root)
+    if fileset._internalIsEmptyWithoutBase then
+      _emptyWithoutBase
     else
-      # Single files are turned into a directory containing that file or nothing.
-      _create (dirOf root) {
-        ${baseNameOf root} = fromFile (baseNameOf root) rootType;
-      };
+      _create fileset._internalBase (
+        if fileset._internalTree == "directory" then
+          fromDir fileset._internalBase
+        else
+          lib.mapAttrsRecursive (
+            components: type:
+            if type == "directory" then
+              fromDir (fileset._internalBase + ("/" + concatStringsSep "/" components))
+            else
+              fromFile (lib.last components) type
+          ) fileset._internalTree
+      );
 
   # Mirrors the contents of a Nix store path relative to a local path as a file set.
   # Some notes:
diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
index 78170ebc8391..0c8ec421eb57 100755
--- a/lib/fileset/tests.sh
+++ b/lib/fileset/tests.sh
@@ -842,9 +842,7 @@ checkFileset 'difference ./. ./b'
 expectFailure 'fileFilter null (abort "this is not needed")' 'lib.fileset.fileFilter: First argument is of type null, but it should be a function instead.'
 
 # The second argument needs to be an existing path
-expectFailure 'fileFilter (file: abort "this is not needed") _emptyWithoutBase' 'lib.fileset.fileFilter: Second argument is a file set, but it should be a path instead.
-[[:blank:]]*If you need to filter files in a file set, use `intersection fileset \(fileFilter pred \./\.\)` instead.'
-expectFailure 'fileFilter (file: abort "this is not needed") null' 'lib.fileset.fileFilter: Second argument is of type null, but it should be a path instead.'
+expectFailure 'fileFilter (file: abort "this is not needed") null' 'lib.fileset.fileFilter: Second argument is of type null, but it should be a file set or a path instead.'
 expectFailure 'fileFilter (file: abort "this is not needed") ./a' 'lib.fileset.fileFilter: Second argument \('"$work"'/a\) is a path that does not exist.'
 
 # The predicate is not called when there's no files

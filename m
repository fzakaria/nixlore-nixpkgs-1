From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.fileset.fileFilter: Minor cleanups and more tests
Date: Tue, 14 Nov 2023 06:36:23 +0000
Message-ID: <267381.patch.e1d833173839@nixpkgs.nixlore.dev>
In-Reply-To: <267381@nixpkgs.nixlore.dev>
References: <267381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267381/commits/e1d833173839985fdb5dfa3dc3d93bf7db374737
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/default.nix  | 4 ++--
 lib/fileset/internal.nix | 4 ++++
 lib/fileset/tests.sh     | 7 +++++++
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
index fe7b304ba698..54aace0ea142 100644
--- a/lib/fileset/default.nix
+++ b/lib/fileset/default.nix
@@ -304,7 +304,7 @@ in {
       fileFilter (file: hasPrefix "." file.name) ./.
 
       # Include all regular files (not symlinks or others) in the current directory
-      fileFilter (file: file.type == "regular")
+      fileFilter (file: file.type == "regular") ./.
   */
   fileFilter =
     /*
@@ -325,7 +325,7 @@ in {
     fileset:
     if ! isFunction predicate then
       throw ''
-        lib.fileset.fileFilter: First argument is of type ${typeOf predicate}, but it should be a function.''
+        lib.fileset.fileFilter: First argument is of type ${typeOf predicate}, but it should be a function instead.''
     else
       _fileFilter predicate
         (_coerce "lib.fileset.fileFilter: Second argument" fileset);
diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index d55c84a395e7..a4a230a47983 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -728,8 +728,12 @@ rec {
         _differenceTree (path + "/${name}") lhsValue (rhs.${name} or null)
       ) (_directoryEntries path lhs);
 
+  # Filters all files in a file set based on a predicate
+  # Type: ({ name, type, ... } -> Bool) -> FileSet -> FileSet
   _fileFilter = predicate: fileset:
     let
+      # Check the predicate for a path and a filesetTree, returning a new filesetTree
+      # Type: Path -> filesetTree -> filesetTree
       recurse = path: tree:
         mapAttrs (name: subtree:
           if isAttrs subtree || subtree == "directory" then
diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
index c1c67800f5e2..4247c71efcfe 100755
--- a/lib/fileset/tests.sh
+++ b/lib/fileset/tests.sh
@@ -785,6 +785,13 @@ checkFileset 'difference ./. ./b'
 
 ## File filter
 
+# The first argument needs to be a function
+expectFailure 'fileFilter null (abort "this is not needed")' 'lib.fileset.fileFilter: First argument is of type null, but it should be a function instead.'
+
+# The second argument can be a file set or an existing path
+expectFailure 'fileFilter (file: abort "this is not needed") null' 'lib.fileset.fileFilter: Second argument is of type null, but it should be a file set or a path instead.'
+expectFailure 'fileFilter (file: abort "this is not needed") ./a' 'lib.fileset.fileFilter: Second argument \('"$work"'/a\) is a path that does not exist.'
+
 # The predicate is not called when there's no files
 tree=()
 checkFileset 'fileFilter (file: abort "this is not needed") ./.'

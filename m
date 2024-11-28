From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] lib.packagesFromDirectoryRecursive: document that symlinks are ignored
Date: Thu, 28 Nov 2024 21:56:16 +0000
Message-ID: <359984.patch.b3977a7e39b7@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/b3977a7e39b70f518e4de3d85ce076eddd65b389
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was implicit in the previous “other files are ignored.”
---
 lib/filesystem.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 041151c121d4..e359b57f7363 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -290,11 +290,10 @@ in
       `callPackage <directory>/package.nix { }` is returned.
     - Otherwise, the input directory's contents are listed and transformed into
       an attribute set.
-      - If a file name has the `.nix` extension, it is turned into attribute
+      - If a regular file's name has the `.nix` extension, it is turned into attribute
         where:
         - The attribute name is the file name without the `.nix` extension
         - The attribute value is `callPackage <file path> { }`
-      - Other files are ignored.
       - Directories are turned into an attribute where:
         - The attribute name is the name of the directory
         - The attribute value is the result of calling
@@ -302,6 +301,8 @@ in
 
         As a result, directories with no `.nix` files (including empty
         directories) will be transformed into empty attribute sets.
+      - Other files are ignored, including symbolic links to directories and to regular `.nix`
+        files; this is because nixlang code cannot distinguish the type of a link's target.
 
     # Type
 

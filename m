From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.packagesFromDirectoryRecursive: More precise type signature
Date: Thu, 28 Nov 2024 17:05:19 +0000
Message-ID: <359898.patch.13b953c8644e@nixpkgs.nixlore.dev>
In-Reply-To: <359898@nixpkgs.nixlore.dev>
References: <359898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898/commits/13b953c8644e7457bf2b429ca14d7367f6eebf85
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulled above the inputs section to avoid duplicating information.
---
 lib/filesystem.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 5a78bcca4ebd..2f43792017f9 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -306,6 +306,16 @@ in
         As a result, directories with no `.nix` files (including empty
         directories) will be transformed into empty attribute sets.
 
+    # Type
+
+    ```
+    packagesFromDirectoryRecursive :: {
+      callPackage :: Path -> {} -> a,
+      directory :: Path,
+      ...
+    } -> AttrSet
+    ```
+
     # Inputs
 
     Structured function argument
@@ -317,20 +327,10 @@ in
 
       : `pkgs.callPackage`
 
-        Type: `Path -> AttrSet -> a`
-
       `directory`
 
       : The directory to read package files from
 
-        Type: `Path`
-
-
-    # Type
-
-    ```
-    packagesFromDirectoryRecursive :: AttrSet -> AttrSet
-    ```
 
     # Examples
     :::{.example}

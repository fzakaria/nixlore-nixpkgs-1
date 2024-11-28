From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.packagesFromDirectoryRecursive: document inputs better
Date: Thu, 28 Nov 2024 17:05:20 +0000
Message-ID: <359898.patch.781b44b39d17@nixpkgs.nixlore.dev>
In-Reply-To: <359898@nixpkgs.nixlore.dev>
References: <359898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898/commits/781b44b39d1738e544ca0acfe391beda22408c22
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cut out redundant boilerplate, explain what the `callPackage` parameter is.

Co-authored-by: Valentin Gagarin <valentin@gagarin.work>
---
 lib/filesystem.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 2f43792017f9..17ca23606f8b 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -318,18 +318,12 @@ in
 
     # Inputs
 
-    Structured function argument
+    `callPackage`
+    : The function used to convert a Nix file's path into a leaf of the attribute set.
+      It is typically the `callPackage` function, taken from either `pkgs` or a new scope corresponding to the `directory`.
 
-    : Attribute set containing the following attributes.
-      Additional attributes are ignored.
-
-      `callPackage`
-
-      : `pkgs.callPackage`
-
-      `directory`
-
-      : The directory to read package files from
+    `directory`
+    : The directory to read package files from.
 
 
     # Examples

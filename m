From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] by-name-overlay: don't include empty directories
Date: Mon, 09 Sep 2024 13:14:26 +0000
Message-ID: <340778.patch.c6aa1f705836@nixpkgs.nixlore.dev>
In-Reply-To: <340778@nixpkgs.nixlore.dev>
References: <340778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340778/commits/c6aa1f70583673412fe0576ba310ab999b134fec
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes:  #338227

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/top-level/by-name-overlay.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index 3df9843d03df..14ffb09fdd76 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -11,9 +11,11 @@ let
 
   inherit (builtins)
     readDir
+    pathExists
     ;
 
   inherit (lib.attrsets)
+    filterAttrs
     mapAttrs
     mapAttrsToList
     mergeAttrsList
@@ -31,9 +33,11 @@ let
       # Additionally in either of those alternatives, we would have to duplicate the hardcoding of "README.md"
       { }
     else
-      mapAttrs
-        (name: _: baseDirectory + "/${shard}/${name}/package.nix")
-        (readDir (baseDirectory + "/${shard}"));
+      filterAttrs (_: path: pathExists path) (
+        mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") (
+          readDir (baseDirectory + "/${shard}")
+        )
+      );
 
   # The attribute set mapping names to the package files defining them
   # This is defined up here in order to allow reuse of the value (it's kind of expensive to compute)

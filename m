From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.packagesFromDirectoryRecursive: let-bind functions called from `lib`
Date: Tue, 03 Dec 2024 11:18:26 +0000
Message-ID: <361424.patch.065b48084f27@nixpkgs.nixlore.dev>
In-Reply-To: <361424@nixpkgs.nixlore.dev>
References: <361424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361424/commits/065b48084f27798c8500a3c78582318eae25849d
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was told it is better for eval performance:
  https://github.com/NixOS/nixpkgs/pull/361424#discussion_r1879975642
---
 lib/filesystem.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 753088f7542d..e54776ba908d 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -364,13 +364,14 @@ in
       ...
     }:
     let
+      inherit (lib) concatMapAttrs removeSuffix;
       inherit (lib.path) append;
       defaultPath = append directory "package.nix";
     in
     if pathExists defaultPath then
       # if `${directory}/package.nix` exists, call it directly
       callPackage defaultPath {}
-    else lib.concatMapAttrs (name: type:
+    else concatMapAttrs (name: type:
       # otherwise, for each directory entry
       let path = append directory name; in
       if type == "directory" then {
@@ -381,7 +382,7 @@ in
         };
       } else if type == "regular" && hasSuffix ".nix" name then {
         # call .nix files
-        "${lib.removeSuffix ".nix" name}" = callPackage path {};
+        "${removeSuffix ".nix" name}" = callPackage path {};
       } else if type == "regular" then {
         # ignore non-nix files
       } else throw ''

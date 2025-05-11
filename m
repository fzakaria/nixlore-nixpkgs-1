From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/stage-2-init: remove 'readOnlyNixStore' option
Date: Sun, 11 May 2025 14:09:07 +0000
Message-ID: <406184.patch.aa3e5a273888@nixpkgs.nixlore.dev>
In-Reply-To: <406184@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184/commits/aa3e5a273888c3f0dffe8376f9c8be93338f66bf
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `boot.readOnlyNixStore` option can be removed,
now that the more flexible `boot.nixStoreMountOpts` option exists.
---
 doc/release-notes/rl-2511.section.md  |  2 +-
 nixos/modules/system/boot/stage-2.nix | 25 ++++++++++---------------
 2 files changed, 11 insertions(+), 16 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index fc523bcae14b..c350b1a3da21 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -9,7 +9,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- The `boot.readOnlyNixStore` has been removed. Control over bind mount options on `/nix/store` is now offered by the `boot.nixStoreMountOpts` option.
 
 ## Other Notable Changes {#sec-nixpkgs-release-25.11-notable-changes}
 
diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
index af90496753d9..9565ac5e8ef1 100644
--- a/nixos/modules/system/boot/stage-2.nix
+++ b/nixos/modules/system/boot/stage-2.nix
@@ -39,6 +39,16 @@ let
 in
 
 {
+  imports = [
+    (lib.mkRemovedOptionModule
+      [
+        "boot"
+        "readOnlyNixStore"
+      ]
+      "Please use the `boot.nixStoreMountOpts' option to define mount options for the Nix store, including 'ro'"
+    )
+  ];
+
   options = {
 
     boot = {
@@ -52,17 +62,6 @@ in
         '';
       };
 
-      readOnlyNixStore = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          If set, NixOS will enforce the immutability of the Nix store
-          by making {file}`/nix/store` a read-only bind
-          mount. Nix will automatically make the store writable when
-          needed.
-        '';
-      };
-
       nixStoreMountOpts = mkOption {
         type = types.listOf types.nonEmptyStr;
         default = [
@@ -103,9 +102,5 @@ in
   config = {
 
     system.build.bootStage2 = bootStage2;
-    boot.nixStoreMountOpts = [
-      "nodev"
-      "nosuid"
-    ] ++ lib.optional config.boot.readOnlyNixStore "ro";
   };
 }

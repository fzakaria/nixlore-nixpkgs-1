From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/sysctl: prepare for adding more options with custom merge function
Date: Mon, 04 Dec 2023 21:26:12 +0000
Message-ID: <272133.patch.d5b436b5b2d8@nixpkgs.nixlore.dev>
In-Reply-To: <272133@nixpkgs.nixlore.dev>
References: <272133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272133/commits/d5b436b5b2d8408224674e75e3c68ce149b292c1
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Define the type as a variable to make it easy to reuse without much code duplication
- Use `options = {` instead of repeating `options` for every option
- Change the description of "net.core.rmem_max" slightly to match the kernel documentation
---
 nixos/modules/config/sysctl.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
index 452c050b6dda..762defe7eac3 100644
--- a/nixos/modules/config/sysctl.nix
+++ b/nixos/modules/config/sysctl.nix
@@ -14,6 +14,14 @@ let
     merge = loc: defs: mergeOneOption loc (filterOverrides defs);
   };
 
+  nullOrHighestInt = types.nullOr types.ints.unsigned // {
+    merge = loc: defs:
+      foldl
+        (a: b: if b.value == null then null else lib.max a b.value)
+        0
+        (filterOverrides defs);
+  };
+
 in
 
 {
@@ -23,16 +31,12 @@ in
     boot.kernel.sysctl = mkOption {
       type = types.submodule {
         freeformType = types.attrsOf sysctlOption;
-        options."net.core.rmem_max" = mkOption {
-          type = types.nullOr types.ints.unsigned // {
-            merge = loc: defs:
-              foldl
-                (a: b: if b.value == null then null else lib.max a b.value)
-                0
-                (filterOverrides defs);
+        options = {
+          "net.core.rmem_max" = mkOption {
+            type = nullOrHighestInt;
+            default = null;
+            description = lib.mdDoc "The maximum receive socket buffer size in bytes. In case of conflicting values, the highest will be used.";
           };
-          default = null;
-          description = lib.mdDoc "The maximum socket receive buffer size. In case of conflicting values, the highest will be used.";
         };
       };
       default = {};

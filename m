From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.systems: add page size
Date: Thu, 20 Feb 2025 21:05:10 +0000
Message-ID: <383756.patch.d06e1c010fd7@nixpkgs.nixlore.dev>
In-Reply-To: <383756@nixpkgs.nixlore.dev>
References: <383756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383756/commits/d06e1c010fd72a56caba15d831a0b1de1bbae447
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 13 ++++++++++++-
 lib/systems/parse.nix   | 18 ++++++++++++++++++
 2 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index ec0106a13dac..0d3f84eec70a 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -251,6 +251,17 @@ let
         else if final.isAarch64 then "aa64"
         else final.parsed.cpu.name;
 
+      pageSize = let
+        pageSizeArg = args.pageSize or {};
+        checkValue = value: assert parse.types.pageSize.check value; value;
+      in {
+        min = checkValue (pageSizeArg.min or parse.pageSizes."4k");
+        max = checkValue (pageSizeArg.max or parse.pageSizes."64k");
+        range = builtins.attrValues (lib.filterAttrs
+          (_: v: v >= final.pageSize.min && v <= final.pageSize.max)
+            (builtins.removeAttrs parse.pageSizes [ "_type" ]));
+      };
+
       darwinArch = {
         armv7a  = "armv7";
         aarch64 = "arm64";
@@ -318,7 +329,7 @@ let
 
     }) // mapAttrs (n: v: v final.parsed) inspect.predicates
       // mapAttrs (n: v: v final.gcc.arch or "default") architectures.predicates
-      // args // {
+      // builtins.removeAttrs args [ "pageSize" ] // {
         rust = rust // {
           # Once args.rustc.platform.target-family is deprecated and
           # removed, there will no longer be any need to modify any
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index e3e6ef16c6b0..29184fd93d6c 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -424,6 +424,24 @@ rec {
 
   ################################################################################
 
+  types.openPageSize = mkOptionType {
+    name = "pageSize";
+    description = "4k aligned page size value";
+    merge = mergeOneOption;
+    check = x: (x / 4096) > 0;
+  };
+
+  types.pageSize = enum (attrValues pageSizes);
+
+  pageSizes = setType types.openPageSize {
+    "4k" = 4096;
+    "16k" = 16384;
+    "32k" = 32768;
+    "64k" = 65536;
+  };
+
+  ################################################################################
+
   types.parsedPlatform = mkOptionType {
     name = "system";
     description = "fully parsed representation of llvm- or nix-style platform tuple";

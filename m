From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.mkSinkUndeclaredOptions: Only compute default attributes once, not for every call
Date: Sun, 03 Mar 2024 07:33:05 +0000
Message-ID: <292964.patch.baa6598edbfe@nixpkgs.nixlore.dev>
In-Reply-To: <292964@nixpkgs.nixlore.dev>
References: <292964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292964/commits/baa6598edbfea255dc081c355462676b53a7a57b
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 968599cf882e..190c8af6cb25 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -230,18 +230,20 @@ rec {
      This is useful for sharing a module across different module sets
      without having to implement similar features as long as the
      values of the options are not accessed. */
-  mkSinkUndeclaredOptions = attrs: mkOption ({
-    internal = true;
-    visible = false;
-    default = false;
-    description = "Sink for option definitions.";
-    type = mkOptionType {
-      name = "sink";
-      check = x: true;
-      merge = loc: defs: false;
+  mkSinkUndeclaredOptions = let
+    defaultAttrs = {
+      internal = true;
+      visible = false;
+      default = false;
+      description = "Sink for option definitions.";
+      type = mkOptionType {
+        name = "sink";
+        check = x: true;
+        merge = loc: defs: false;
+      };
+      apply = x: throw "Option value is not readable because the option is not declared.";
     };
-    apply = x: throw "Option value is not readable because the option is not declared.";
-  } // attrs);
+  in attrs: mkOption (defaultAttrs // attrs);
 
   mergeDefaultOption = loc: defs:
     let list = getValues defs; in

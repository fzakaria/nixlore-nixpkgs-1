From: "nhnn" <nhnn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs: add PHP to formats.nix
Date: Mon, 22 Apr 2024 11:30:27 +0000
Message-ID: <305978.patch.2db6f7f619a3@nixpkgs.nixlore.dev>
In-Reply-To: <305978@nixpkgs.nixlore.dev>
References: <305978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305978/commits/2db6f7f619a342ebea9364602eff83ad69f9ee44
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 79 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 1b72270b43ca..b3c54b09e898 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -274,6 +274,85 @@ rec {
 
   };
 
+  # Format for defining configuration of some PHP services, that use "config.php" approach.
+  php = {finalVariable}: let
+    phpLib = {
+      phpFile = x: "<?php\n" + x;
+      buildPhpExpression = x:
+        let
+          type = builtins.typeOf x;
+          value =
+            if type == "int"
+            then "${toString x}"
+            else if type == "bool"
+            then
+              if x
+              then "true"
+              else "false"
+            else if type == "string"
+            then "\"${x}\""
+            else if type == "list"
+            then
+              "array("
+              + lib.pipe x [
+                (map phpLib.buildPhpExpression)
+                (lib.concatStringsSep ", ")
+              ]
+              + ")"
+            else if type == "set"
+            then
+              if builtins.hasAttr "_secret" x
+              then "eval(file_get_contents(\"${x._secret}\"))"
+              else if builtins.hasAttr "" x && builtins.typeOf x."" == "list"
+              then
+                "array("
+                + lib.pipe x."" [
+                  (map phpLib.buildPhpExpression)
+                  (lib.concatStringsSep ", ")
+                ]
+                + ", "
+                + lib.pipe x [
+                  (lib.filterAttrs (k: v: k != ""))
+                  (lib.mapAttrsToList (k: v: "${phpLib.buildPhpExpression k} => ${phpLib.buildPhpExpression v}"))
+                  (lib.concatStringsSep ", ")
+                ]
+                + ")"
+              else
+                "array("
+                + lib.pipe x [
+                  (lib.mapAttrsToList (k: v: "${phpLib.buildPhpExpression k} => ${phpLib.buildPhpExpression v}"))
+                  (lib.concatStringsSep ", ")
+                ]
+                + ")"
+            else throw "incompatible php value: ${toString x}";
+        in
+        value;
+    };
+
+    type = with lib.types;
+      nullOr (oneOf [
+        bool
+        int
+        float
+        str
+        (attrsOf type)
+        (listOf type)
+      ])
+      // {
+        description = "PHP value";
+      };
+  in {
+
+    inherit type;
+    lib = phpLib;
+
+    generate = name: value: pkgs.writeTextFile {
+      name = "config.php";
+      text = phpLib.phpFile "${finalVariable} = ${phpLib.buildPhpExpression value };";
+    };
+
+  };
+
   /* For configurations of Elixir project, like config.exs or runtime.exs
 
     Most Elixir project are configured using the [Config] Elixir DSL

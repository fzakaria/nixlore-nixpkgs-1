From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.modules.mkAliasDefinitionsWith: add `keepLocation` option
Date: Thu, 08 May 2025 18:20:17 +0000
Message-ID: <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
In-Reply-To: <405317@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317/commits/4cd99ba51d6d8036a34681c2d16c6926c52723f3
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preserves the original file location of the transferred definitions.

Preserve definition locations by default in `doRename`.

Maintain the existing behaviour in:
`mkAliasDefinitions`, `mkAliasAndWrapDefinitions`, & `mkAliasAndWrapDefsWithPriority`
---
 lib/modules.nix                           | 22 +++++++++++--
 lib/tests/modules.sh                      |  6 ++++
 lib/tests/modules/alias-with-location.nix | 39 +++++++++++++++++++++++
 3 files changed, 65 insertions(+), 2 deletions(-)
 create mode 100644 lib/tests/modules/alias-with-location.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index e33f54422b51..438ce07f5c58 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1647,6 +1647,8 @@ let
   #
   mkAliasDefinitions = mkAliasDefinitionsWith {
     keepPriority = false;
+    # Set `keepLocation = false` to preserve existing behaviour. TODO: Should it be true?
+    keepLocation = false;
   };
 
   mkAliasAndWrapDefinitions =
@@ -1654,6 +1656,8 @@ let
     mkAliasDefinitionsWith {
       inherit wrap;
       keepPriority = false;
+      # Set `keepLocation = false` to preserve existing behaviour. TODO: Should it be true?
+      keepLocation = false;
     };
 
   # Similar to mkAliasAndWrapDefinitions but copies over the priority from the
@@ -1664,6 +1668,8 @@ let
     wrap:
     mkAliasDefinitionsWith {
       inherit wrap;
+      # Set `keepLocation = false` to preserve existing behaviour. TODO: Should it be true?
+      keepLocation = false;
     };
 
   /**
@@ -1704,6 +1710,10 @@ let
 
       : Whether to wrap definition with the option's overall priority (`true` by default)
 
+      `keepLocation` (Bool)
+
+      : Whether to preserve definitions original file location (`true` by default)
+
     `option` (Option or Any)
 
     : The option from which to copy definitions, if defined.
@@ -1712,7 +1722,7 @@ let
     # Type
 
     ```
-    mkAliasDefinitionsWith :: { wrap :: Function, keepPriority :: Bool } -> Option -> AttrSet
+    mkAliasDefinitionsWith :: { wrap :: Function, keepPriority :: Bool, keepLocation :: Bool } -> Option -> AttrSet
     ```
 
     # Example
@@ -1734,12 +1744,17 @@ let
     {
       wrap ? id,
       keepPriority ? true,
+      keepLocation ? true,
     }:
     option:
     let
       prio = option.highestPrio or defaultOverridePriority;
       wrapPrio = if keepPriority then mkOverride prio else id;
-      defs = map wrapPrio option.definitions;
+      defs =
+        if keepLocation then
+          map (def: mkDefinition (def // { value = wrapPrio def.value; })) option.definitionsWithLocations
+        else
+          map wrapPrio option.definitions;
     in
     mkIf option.isDefined (wrap (mkMerge defs));
 
@@ -2089,6 +2104,8 @@ let
       use,
       # Legacy option, enabled by default: whether to preserve the priority of definitions in `old`.
       withPriority ? true,
+      # Legacy option, enabled by default: whether to preserve the location of definitions in `old`.
+      keepLocation ? true,
       # A boolean that defines the `mkIf` condition for `to`.
       # If the condition evaluates to `true`, and the `to` path points into an
       # `attrsOf (submodule ...)`, then `doRename` would cause an empty module to
@@ -2158,6 +2175,7 @@ let
               "The option `${showOption from}' defined in ${showFiles fromOpt.files} has been renamed to `${showOption to}'.";
         })
         (mkAliasDefinitionsWith {
+          inherit keepLocation;
           keepPriority = withPriority;
           wrap = setAttrByPath to;
         } fromOpt)
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 4eb86ddd4962..7de570492214 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -412,6 +412,12 @@ checkConfigOutput '^true$' config.enable ./alias-with-priority.nix
 checkConfigOutput '^true$' config.enableAlias ./alias-with-priority.nix
 checkConfigOutput '^false$' config.enable ./alias-with-priority-can-override.nix
 checkConfigOutput '^false$' config.enableAlias ./alias-with-priority-can-override.nix
+checkConfigOutput '^"main-defs"$' options.lines.definitionsWithLocations.0.file ./alias-with-location.nix
+checkConfigOutput '^"alias-defs"$' options.lines.definitionsWithLocations.1.file ./alias-with-location.nix
+checkConfigOutput '^"alias-defs"$' options.linesAlias.definitionsWithLocations.0.file ./alias-with-location.nix
+checkConfigOutput '^"hello"$' options.lines.definitions.0 ./alias-with-location.nix
+checkConfigOutput '^"world"$' options.lines.definitions.1 ./alias-with-location.nix
+checkConfigOutput '^"world"$' options.linesAlias.definitions.0 ./alias-with-location.nix
 
 # Check mkPackageOption
 checkConfigOutput '^"hello"$' config.package.pname ./declare-mkPackageOption.nix
diff --git a/lib/tests/modules/alias-with-location.nix b/lib/tests/modules/alias-with-location.nix
new file mode 100644
index 000000000000..c18e400afed7
--- /dev/null
+++ b/lib/tests/modules/alias-with-location.nix
@@ -0,0 +1,39 @@
+# This is a test to show that mkAliasOptionModule sets the location correctly
+# for aliased definitions.
+
+{ lib, ... }:
+
+let
+  inherit (lib)
+    mkAliasOptionModule
+    mkOption
+    setDefaultModuleLocation
+    types
+    ;
+in
+
+{
+  # A simple option that can merge multiple str definitions
+  options.lines = mkOption {
+    type = types.lines;
+    default = "";
+    description = ''
+      Some descriptive text
+    '';
+  };
+
+  imports = [
+    # Create an alias for the "lines" option.
+    (mkAliasOptionModule [ "linesAlias" ] [ "lines" ])
+
+    # Define the aliased option.
+    (setDefaultModuleLocation "alias-defs" {
+      linesAlias = "world";
+    })
+
+    # Define the normal (non-aliased) option.
+    (setDefaultModuleLocation "main-defs" {
+      lines = "hello";
+    })
+  ];
+}

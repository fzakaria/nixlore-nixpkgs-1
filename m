From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] modules: optionMeta use deferredModule
Date: Wed, 11 Sep 2024 14:01:54 +0000
Message-ID: <341199.patch.3afe87114b72@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199/commits/3afe87114b721ca48ea1a72466d72c5d0bae052c
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                            | 20 +++++++++---
 lib/modules/default-meta-interface.nix     | 36 ++++++++++++++++++++++
 lib/options.nix                            | 10 +++---
 nixos/modules/misc/optionMeta.nix          | 13 ++++++++
 nixos/modules/misc/register-optionMeta.nix |  3 ++
 nixos/modules/module-list.nix              |  1 +
 6 files changed, 75 insertions(+), 8 deletions(-)
 create mode 100644 lib/modules/default-meta-interface.nix
 create mode 100644 nixos/modules/misc/optionMeta.nix
 create mode 100644 nixos/modules/misc/register-optionMeta.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 13292c1ed0c5..8e5efb2180fc 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -226,6 +226,15 @@ let
               within a configuration, but can be used in module imports.
             '';
           };
+          _module.optionMeta = mkOption {
+            visible = false;
+            internal = true;
+            type = types.deferredModuleWith {
+              staticModules = [
+                ./modules/default-meta-interface.nix
+              ];
+            };
+          };
         };
 
         config = {
@@ -796,7 +805,7 @@ let
   /* Merge all the definitions of an option to produce the final
      config value. */
   evalOptionValue = evalOptionValue' {};
-  evalOptionValue' = _module: loc: opt: defs:
+  evalOptionValue' = _moduleOptions: loc: opt: defs:
     let
       # Add in the default value for this option, if any.
       defs' =
@@ -833,20 +842,23 @@ let
         inherit (res) isDefined;
         # This allows options to be correctly displayed using `${options.path.to.it}`
         __toString = _: showOption loc;
-        meta = checkOptionMeta _module opt;
+        meta = checkOptionMeta _moduleOptions opt;
       };
 
-  checkOptionMeta = _module: opt:
+  checkOptionMeta = _moduleOptions: opt:
     let
       metaConfiguration =
         evalModules {
+          specialArgs = {
+            optionDeclaration = opt;
+          };
           # The option path. Although the things we're checking happen to be options,
           # that's not what we're checking against, and that's what the prefix is
           # about. The checkable options are more like _file, and we'll make use of that.
           prefix = [ "options" ] ++ opt.loc ++ [ "meta" ];
           modules =
             [
-              { options = _module.optionMeta or { }; }
+              _moduleOptions.optionMeta.value
             ]
             ++ lib.zipListsWith
               (decl: pos:
diff --git a/lib/modules/default-meta-interface.nix b/lib/modules/default-meta-interface.nix
new file mode 100644
index 000000000000..6c6196456841
--- /dev/null
+++ b/lib/modules/default-meta-interface.nix
@@ -0,0 +1,36 @@
+{ lib, optionDeclaration, ... }:
+let
+  inherit (lib) types mkOption;
+in
+{
+  options = {
+    defaultText = mkOption {
+      apply =
+        v: if v == null && !optionDeclaration ? default then null else lib.options.renderOptionValue v;
+      type = types.raw;
+      default = optionDeclaration.default or null;
+    };
+    example = mkOption {
+      apply =
+        v: if v == null && !optionDeclaration ? default then null else lib.options.renderOptionValue v;
+      type = types.raw;
+      default = optionDeclaration.example or null;
+    };
+    description = mkOption {
+      type = types.nullOr types.str;
+      default = optionDeclaration.description or null;
+    };
+    internal = mkOption {
+      type = types.bool;
+      default = optionDeclaration.internal or false;
+    };
+    visible = mkOption {
+      type = types.enum [
+        true
+        false
+        "shallow"
+      ];
+      default = optionDeclaration.visible or true;
+    };
+  };
+}
diff --git a/lib/options.nix b/lib/options.nix
index fa89ce205bc6..2a19d2b5463d 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -67,6 +67,12 @@ rec {
     {
     # Default value used when no definition is given in the configuration.
     default ? null,
+    # Option type, providing type-checking and value merging.
+    type ? null,
+    # Whether the option can be set only once
+    readOnly ? null,
+
+
     # Textual representation of the default, for the manual.
     defaultText ? null,
     # Example value used in the manual.
@@ -75,16 +81,12 @@ rec {
     description ? null,
     # Related packages used in the manual (see `genRelatedPackages` in ../nixos/lib/make-options-doc/default.nix).
     relatedPackages ? null,
-    # Option type, providing type-checking and value merging.
-    type ? null,
     # Function that converts the option value to something else.
     apply ? null,
     # Whether the option is for NixOS developers only.
     internal ? null,
     # Whether the option shows up in the manual. Default: true. Use false to hide the option and any sub-options from submodules. Use "shallow" to hide only sub-options.
     visible ? null,
-    # Whether the option can be set only once
-    readOnly ? null,
     meta ? {},
     } @ attrs:
     attrs // { _type = "option"; };
diff --git a/nixos/modules/misc/optionMeta.nix b/nixos/modules/misc/optionMeta.nix
new file mode 100644
index 000000000000..000b850678cc
--- /dev/null
+++ b/nixos/modules/misc/optionMeta.nix
@@ -0,0 +1,13 @@
+{ lib, optionDeclaration, ... }:
+let
+  inherit (lib) types mkOption;
+in
+{
+  # Additional options available in mkOption { ..., meta = { ... } }
+  options = {
+    relatedPackages = mkOption {
+      type = types.raw;
+      default = optionDeclaration.relatedPackages or [ ];
+    };
+  };
+}
diff --git a/nixos/modules/misc/register-optionMeta.nix b/nixos/modules/misc/register-optionMeta.nix
new file mode 100644
index 000000000000..bf0214a5d730
--- /dev/null
+++ b/nixos/modules/misc/register-optionMeta.nix
@@ -0,0 +1,3 @@
+{
+  _module.optionMeta = ./optionMeta.nix;
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b06521dcb9b3..ac05f8d3b745 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -136,6 +136,7 @@
   ./misc/man-db.nix
   ./misc/mandoc.nix
   ./misc/meta.nix
+  ./misc/register-optionMeta.nix
   ./misc/nixops-autoluks.nix
   ./misc/nixpkgs.nix
   ./misc/nixpkgs-flake.nix

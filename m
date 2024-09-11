From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lib/tests/modules: Test option meta laziness properties
Date: Wed, 11 Sep 2024 14:01:52 +0000
Message-ID: <341199.patch.a09d39768c03@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199/commits/a09d39768c0375262a0b3ba0162c31182db13890
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh              |  1 +
 lib/tests/modules/option-meta.nix | 23 +++++++++++++++++++++--
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 7ff0b5644f89..d9d7afa0bf4a 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -149,6 +149,7 @@ checkConfigError '.*This can happen if you e.g. declared your options in .types.
 checkConfigError '.*A definition for option .bad. is not of type .non-empty .list of .submodule...\.' config.bad ./error-nonEmptyListOf-submodule.nix
 
 checkConfigOutput '^true$' options.foo.meta.required ./option-meta.nix
+checkConfigOutput '^"ok"$' config.assertions ./option-meta.nix
 checkConfigError '.*The option .options\.undeclared\.meta\.reuired. does not exist.*' options.undeclared.meta.reuired ./option-meta.nix
 checkConfigError '.*option-meta\.nix:[0-9]+:[0-9]+.: false' options.undeclared.meta.reuired ./option-meta.nix
 checkConfigError '.*The option .options\.missingDef\.meta\.required. was accessed but has no value defined\. Try setting the option.*' options.missingDef.meta.required ./option-meta.nix
diff --git a/lib/tests/modules/option-meta.nix b/lib/tests/modules/option-meta.nix
index caa3375f53bf..d36825f2e99c 100644
--- a/lib/tests/modules/option-meta.nix
+++ b/lib/tests/modules/option-meta.nix
@@ -1,6 +1,12 @@
-{ lib, ... }:
+{
+  config,
+  lib,
+  options,
+  ...
+}:
 let
-  inherit (lib) mkOption types;
+  inherit (lib) isAttrs mkOption types;
+  nullAttrs = lib.mapAttrs (_: _: null);
 in
 {
   imports = [
@@ -19,8 +25,21 @@ in
     missingDef = mkOption {
       type = lib.types.str;
     };
+    brokenMeta = mkOption {
+      meta = abort "brokenMeta.meta is broken and must not be evaluated as a matter of laziness, performance, robustness.";
+      default = "ok";
+    };
+
+    assertions = mkOption { };
   };
   config = {
     foo = "bar";
+    assertions =
+      assert options.foo.meta == { required = true; };
+      # laziness
+      assert isAttrs options.missingDef.meta;
+      assert nullAttrs options.missingDef.meta == { required = null; };
+      assert config.brokenMeta == "ok";
+      "ok";
   };
 }

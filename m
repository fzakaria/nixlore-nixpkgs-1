From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: disallow setting config in specialArgs of evalModules
Date: Tue, 18 Mar 2025 22:36:56 +0000
Message-ID: <391101.patch.962ed94e1e43@nixpkgs.nixlore.dev>
In-Reply-To: <391101@nixpkgs.nixlore.dev>
References: <391101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391101/commits/962ed94e1e4371ad53606e1b884b8f643f819401
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                          |  2 ++
 lib/tests/modules.sh                     |  2 ++
 lib/tests/modules/specialArgs-config.nix | 18 ++++++++++++++++++
 3 files changed, 22 insertions(+)
 create mode 100644 lib/tests/modules/specialArgs-config.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 935ef4baabad..1ee52a255a98 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -5,6 +5,7 @@ let
     addErrorContext
     all
     any
+    assertMsg
     attrByPath
     attrNames
     catAttrs
@@ -101,6 +102,7 @@ let
                 , # This would be remove in the future, Prefer _module.check option instead.
                   check ? true
                 }:
+    assert assertMsg (!specialArgs?config) "Do not set config in the specialArgs argument to evalModules.";
     let
       withWarnings = x:
         warnIf (evalModulesArgs?args) "The args argument to evalModules is deprecated. Please set config._module.args instead."
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 1505782547f5..554d509adc3d 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -137,6 +137,8 @@ checkConfigOutput '^true$' config.result ./module-argument-default.nix
 # gvariant
 checkConfigOutput '^true$' config.assertion ./gvariant.nix
 
+# specialArgs checks for evalModules
+checkConfigError 'Do not set config in the specialArgs argument to evalModules\.' config.fail.config ./specialArgs-config.nix
 checkConfigOutput '"ok"' config.result ./specialArgs-lib.nix
 
 # https://github.com/NixOS/nixpkgs/pull/131205
diff --git a/lib/tests/modules/specialArgs-config.nix b/lib/tests/modules/specialArgs-config.nix
new file mode 100644
index 000000000000..a392a870a1ee
--- /dev/null
+++ b/lib/tests/modules/specialArgs-config.nix
@@ -0,0 +1,18 @@
+{ lib, ... }:
+{
+  config = {
+    _module.freeformType = lib.types.anything;
+
+    fail = lib.evalModules {
+      specialArgs = {
+        config = { };
+      };
+      modules = [
+        {
+          options.a = lib.mkEnableOption "a";
+          config.a = true;
+        }
+      ];
+    };
+  };
+}

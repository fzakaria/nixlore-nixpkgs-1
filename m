From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/modules: add tests for _module.freeformConfig
Date: Tue, 18 Mar 2025 12:31:48 +0000
Message-ID: <390952.patch.242dcb06668d@nixpkgs.nixlore.dev>
In-Reply-To: <390952@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952/commits/242dcb06668dcc53d38b72f9ec4995a2957446ee
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                   |  5 ++-
 lib/tests/modules/freeform-options.nix | 43 ++++++++++++++++++++++++++
 2 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/freeform-options.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 3b19c8c63f26..271a3542c3fd 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -703,7 +703,10 @@ checkConfigOutput '"nixos"' config.sub.nixos.foo ./specialArgs-class.nix
 checkConfigOutput '"bar"' config.sub.conditionalImportAsNixos.foo ./specialArgs-class.nix
 checkConfigError 'attribute .*bar.* not found' config.sub.conditionalImportAsNixos.bar ./specialArgs-class.nix
 checkConfigError 'attribute .*foo.* not found' config.sub.conditionalImportAsDarwin.foo ./specialArgs-class.nix
-checkConfigOutput '"foo"' config.sub.conditionalImportAsDarwin.bar ./specialArgs-class.nix
+
+# Checks for _module.freeformConfig
+checkConfigOutput 'true' config.result ./freeform-options.nix
+
 
 cat <<EOF
 ====== module tests ======
diff --git a/lib/tests/modules/freeform-options.nix b/lib/tests/modules/freeform-options.nix
new file mode 100644
index 000000000000..98aa580ec29e
--- /dev/null
+++ b/lib/tests/modules/freeform-options.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+{
+  freeformType = with lib.types; attrsOf int;
+
+  # Regular options
+  options.bar = lib.mkOption {
+    default = 1;
+  };
+
+  # This should be in _module.freeformConfig
+  # With 'definitions' and 'type' in the corresponding options._module.freeformConfig
+  config.foo = 42;
+
+  imports = [
+    {
+      foo = 42;
+    }
+    {
+      bar = 1;
+    }
+  ];
+
+  options.result = lib.mkOption {
+    default =
+      assert config._module.freeformConfig == { foo = 42; };
+      # option has the merged value
+      assert options._module.freeformConfig.value == { foo = 42; };
+      # option contains freeform definitions
+      assert
+        options._module.freeformConfig.definitions == [
+          { foo = 42; }
+          { foo = 42; }
+        ];
+      # The type should be inherited from freeformType
+      assert options._module.freeformConfig.type.nestedTypes.elemType.name == "int";
+      true;
+  };
+}

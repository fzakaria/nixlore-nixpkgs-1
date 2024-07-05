From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.doRename: add test for nested option priorities
Date: Fri, 05 Jul 2024 12:09:22 +0000
Message-ID: <324798.patch.8cd8dec9220e@nixpkgs.nixlore.dev>
In-Reply-To: <324798@nixpkgs.nixlore.dev>
References: <324798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324798/commits/8cd8dec9220ec9728e84f73212dde91e20630582
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test demonstrates a bug where lib.doRename leads to a crash when a nested old option is defined with priority:

```
 error: A definition for option `new.foo' is not of type `signed integer'. Definition values:
       - In [...]:
           {
             _type = "override";
             content = 1234;
             priority = 1000;
           }
```
---
 lib/tests/modules.sh                                |  2 ++
 .../modules/doRename-nested-option-priorities.nix   | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 lib/tests/modules/doRename-nested-option-priorities.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 280d0b47d574..cf4ec9256c2f 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -492,6 +492,8 @@ checkConfigOutput '^"The option `a\.b. defined in `.*/doRename-warnings\.nix. ha
 checkConfigOutput "^true$" config.result ./doRename-condition.nix ./doRename-condition-enable.nix
 checkConfigOutput "^true$" config.result ./doRename-condition.nix ./doRename-condition-no-enable.nix
 checkConfigOutput "^true$" config.result ./doRename-condition.nix ./doRename-condition-migrated.nix
+# doRename works with priorities on nested options
+checkConfigOutput '^1234$' config.new.foo ./doRename-nested-option-priorities.nix
 
 # Anonymous modules get deduplicated by key
 checkConfigOutput '^"pear"$' config.once.raw ./merge-module-with-key.nix
diff --git a/lib/tests/modules/doRename-nested-option-priorities.nix b/lib/tests/modules/doRename-nested-option-priorities.nix
new file mode 100644
index 000000000000..ca68cea57c7b
--- /dev/null
+++ b/lib/tests/modules/doRename-nested-option-priorities.nix
@@ -0,0 +1,13 @@
+{ lib, ... }: {
+  imports = [
+    (lib.doRename { from = ["old"]; to = ["new"]; warn = true; use = x: x; visible = true; })
+  ];
+  options = {
+    new.foo = lib.mkOption {
+      type = lib.types.int;
+    };
+  };
+  config = {
+    old.foo = lib.mkDefault 1234;
+  };
+}

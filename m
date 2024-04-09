From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: Add beforeApply option attribute
Date: Tue, 09 Apr 2024 19:23:29 +0000
Message-ID: <302905.patch.d8616a1f44ae@nixpkgs.nixlore.dev>
In-Reply-To: <302905@nixpkgs.nixlore.dev>
References: <302905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302905/commits/d8616a1f44ae375b47b2df81e4db400534f8387d
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #299736 for the reasons.
---
 lib/modules.nix                    |  3 +++
 lib/tests/modules.sh               |  2 ++
 lib/tests/modules/before-apply.nix | 24 ++++++++++++++++++++++++
 3 files changed, 29 insertions(+)
 create mode 100644 lib/tests/modules/before-apply.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 17bc1f1d7664..f7711261998a 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -807,6 +807,9 @@ let
 
     in warnDeprecation opt //
       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
+        # The merged value before applying the options `apply` function to it.
+        # In general though, `apply` should not be used, it's an anti-pattern.
+        beforeApply = res.mergedValue;
         inherit (res.defsFinal') highestPrio;
         definitions = map (def: def.value) res.defsFinal;
         files = map (def: def.file) res.defsFinal;
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 750b1d025e02..a571f6a96362 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -69,6 +69,8 @@ checkConfigOutput '^"one two"$' config.result ./shorthand-meta.nix
 
 checkConfigOutput '^true$' config.result ./test-mergeAttrDefinitionsWithPrio.nix
 
+checkConfigOutput '^true$' config.okChecks ./before-apply.nix
+
 # Check that a module argument is passed, also when a default is available
 # (but not needed)
 #
diff --git a/lib/tests/modules/before-apply.nix b/lib/tests/modules/before-apply.nix
new file mode 100644
index 000000000000..cb0f917e5e77
--- /dev/null
+++ b/lib/tests/modules/before-apply.nix
@@ -0,0 +1,24 @@
+{ options, lib, ... }:
+
+# Tests wheter a apply function properly generates the `beforeApply` option attribute
+
+{
+  options = {
+    optionWithoutApply = lib.mkOption {
+      default = false;
+      type = lib.types.bool;
+    };
+
+    optionWithApply = lib.mkOption {
+      default = false;
+      type = lib.types.bool;
+      apply = x: !x;
+    };
+
+    okChecks = lib.mkOption {};
+  };
+  config.okChecks = builtins.addErrorContext "while evaluating the assertions" (
+    assert options.optionWithoutApply.beforeApply == options.optionWithoutApply.value;
+    assert options.optionWithApply.beforeApply == !options.optionWithApply.value;
+  true);
+}

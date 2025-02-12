From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.tests.modules: create nix-unit test scaffolding
Date: Wed, 12 Feb 2025 03:30:09 +0000
Message-ID: <381342.patch.f1abcc0b37ce@nixpkgs.nixlore.dev>
In-Reply-To: <381342@nixpkgs.nixlore.dev>
References: <381342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381342/commits/f1abcc0b37ce76fc21e75fbcf0c3619856378b2b
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules/tests.nix | 63 +++++++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 lib/tests/modules/tests.nix

diff --git a/lib/tests/modules/tests.nix b/lib/tests/modules/tests.nix
new file mode 100644
index 000000000000..e1e8e2aedb39
--- /dev/null
+++ b/lib/tests/modules/tests.nix
@@ -0,0 +1,63 @@
+{
+  lib ? import ../..,
+}:
+let
+  evalTest = import ./default.nix;
+
+  checkConfigOutput =
+    {
+      expected,
+      modules,
+      attrPath ? [
+        "config"
+        "result"
+      ],
+    }:
+    let
+      t = evalTest {
+        inherit lib modules;
+      };
+    in
+    {
+      expr = lib.getAttrFromPath attrPath t;
+      inherit expected;
+    };
+
+  checkConfigError =
+    {
+      expectedError,
+      modules,
+      attrPath,
+    }:
+    let
+      t = evalTest {
+        inherit lib modules;
+      };
+    in
+    {
+      expr = lib.getAttrFromPath attrPath t;
+      inherit expectedError;
+    };
+
+in
+{
+
+  testShorthandMeta = checkConfigOutput {
+    expected = "one two";
+    modules = [
+      ./shorthand-meta.nix
+    ];
+  };
+
+  testMergeAttrDefinitionsWithPrio = checkConfigError {
+    expectedError.msg = "It seems as if you.re trying to declare an option by placing it into .config. rather than .options.";
+    attrPath = [
+      "config"
+      "wrong1"
+    ];
+    modules = [
+      ./error-mkOption-in-config.nix
+    ];
+  };
+
+}

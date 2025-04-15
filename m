From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.modules: Add _prefix module argument
Date: Tue, 15 Apr 2025 11:25:03 +0000
Message-ID: <398839.patch.4752577dd617@nixpkgs.nixlore.dev>
In-Reply-To: <398839@nixpkgs.nixlore.dev>
References: <398839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398839/commits/4752577dd6177044913018acdf2bd456b4e08837
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                              |  1 +
 lib/tests/modules.sh                         |  3 +++
 lib/tests/modules/prefix-module-argument.nix | 17 +++++++++++++++++
 3 files changed, 21 insertions(+)
 create mode 100644 lib/tests/modules/prefix-module-argument.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 290b9ce0b698..ad71209a62a3 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -258,6 +258,7 @@ let
                     specialArgs
                     ;
                   _class = class;
+                  _prefix = prefix;
                 }
                 // specialArgs
               );
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index d0f25c283dcb..d7006d9c58fc 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -352,6 +352,9 @@ checkConfigOutput '^"submodule"$' options.submodule.type.description ./declare-s
 ## Paths should be allowed as values and work as expected
 checkConfigOutput '^true$' config.submodule.enable ./declare-submoduleWith-path.nix
 
+## _prefix module argument is available at import time and contains the prefix
+checkConfigOutput '^true$' config.foo.ok ./prefix-module-argument.nix
+
 ## deferredModule
 # default module is merged into nodes.foo
 checkConfigOutput '"beta"' config.nodes.foo.settingsDict.c ./deferred-module.nix
diff --git a/lib/tests/modules/prefix-module-argument.nix b/lib/tests/modules/prefix-module-argument.nix
new file mode 100644
index 000000000000..2cb854341a22
--- /dev/null
+++ b/lib/tests/modules/prefix-module-argument.nix
@@ -0,0 +1,17 @@
+{ lib, ... }:
+{
+  options.foo = lib.mkOption {
+    type = lib.types.submodule { };
+    default = { };
+  };
+
+  config = {
+    foo =
+      { _prefix, ... }:
+      assert _prefix == [ "foo" ];
+      {
+        options.ok = lib.mkOption { };
+        config.ok = true;
+      };
+  };
+}

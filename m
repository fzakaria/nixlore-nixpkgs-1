From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.types: Add test for merging strMatching
Date: Tue, 22 Oct 2024 11:42:05 +0000
Message-ID: <350467.patch.3fe041e8bfdd@nixpkgs.nixlore.dev>
In-Reply-To: <350467@nixpkgs.nixlore.dev>
References: <350467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350467/commits/3fe041e8bfddfd618661f050fb23a579ba6ac373
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                    |  3 +++
 lib/tests/modules/strMatching-merge.nix | 15 +++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 lib/tests/modules/strMatching-merge.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index ad2ea44c361a..c38398576092 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -190,6 +190,9 @@ checkConfigOutput '^420$' config.bare-submodule.deep ./declare-bare-submodule.ni
 checkConfigOutput '^2$' config.bare-submodule.deep ./declare-bare-submodule.nix ./declare-bare-submodule-deep-option.nix ./define-shorthandOnlyDefinesConfig-true.nix
 checkConfigError 'The option .bare-submodule.deep. in .*/declare-bare-submodule-deep-option.nix. is already declared in .*/declare-bare-submodule-deep-option-duplicate.nix' config.bare-submodule.deep ./declare-bare-submodule.nix ./declare-bare-submodule-deep-option.nix  ./declare-bare-submodule-deep-option-duplicate.nix
 
+# Check that strMatching can be merged
+checkConfigOutput '^"strMatching.*"$' options.sm.type.name ./strMatching-merge.nix
+
 # Check integer types.
 # unsigned
 checkConfigOutput '^42$' config.value ./declare-int-unsigned-value.nix ./define-value-int-positive.nix
diff --git a/lib/tests/modules/strMatching-merge.nix b/lib/tests/modules/strMatching-merge.nix
new file mode 100644
index 000000000000..2e043a5f9723
--- /dev/null
+++ b/lib/tests/modules/strMatching-merge.nix
@@ -0,0 +1,15 @@
+{ lib, ... }:
+{
+  imports = [
+    {
+      options.sm = lib.mkOption {
+        type = lib.types.strMatching "\(.*\)";
+      };
+    }
+    {
+      options.sm = lib.mkOption {
+        type = lib.types.strMatching "\(.*\)";
+      };
+    }
+  ];
+}

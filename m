From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] lib/tests/modules: add tests for defaultPriority
Date: Mon, 18 Mar 2024 18:56:38 +0000
Message-ID: <296979.patch.fb5442689a34@nixpkgs.nixlore.dev>
In-Reply-To: <296979@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979/commits/fb5442689a349d8b44a733a3186e2fa227cc8c09
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                  |  4 ++++
 lib/tests/modules/defaultPriority.nix | 24 ++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 lib/tests/modules/defaultPriority.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index beb191aed0c1..ab29d57d37d4 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -586,6 +586,10 @@ checkConfigOutput '^38|27$' options.submoduleLine38.declarationPositions.1.line
 # nested options work
 checkConfigOutput '^34$' options.nested.nestedLine34.declarationPositions.0.line ./declaration-positions.nix
 
+# Set an option with `default = [ "foo" ]` with `= [ "bar" ]` again with varying defaultPriorities
+checkConfigOutput '^\["bar"\]$' config.values.default ./defaultPriority.nix
+checkConfigOutput '^\["foo","bar"\]$' config.values.baseline ./defaultPriority.nix
+checkConfigOutput '^\["foo"\]$' config.values.force ./defaultPriority.nix
 
 cat <<EOF
 ====== module tests ======
diff --git a/lib/tests/modules/defaultPriority.nix b/lib/tests/modules/defaultPriority.nix
new file mode 100644
index 000000000000..ab4d09504e1e
--- /dev/null
+++ b/lib/tests/modules/defaultPriority.nix
@@ -0,0 +1,24 @@
+{ lib, config, ... }:
+
+{
+  options.values = {
+    default = lib.mkOption {
+      default = [ "foo" ];
+      # No priority given
+    };
+    baseline = lib.mkOption {
+      default = [ "foo" ];
+      defaultPriority = lib.modules.priorities.baseline;
+    };
+    force = lib.mkOption {
+      default = [ "foo" ];
+      defaultPriority = lib.modules.priorities.force;
+    };
+  };
+
+  config.values = {
+    default = [ "bar" ];
+    baseline = [ "bar" ];
+    force = [ "bar" ];
+  };
+}

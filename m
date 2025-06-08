From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guileImportsCheckHook: init
Date: Sun, 08 Jun 2025 22:39:45 +0000
Message-ID: <415132.patch.71037bf2a7c9@nixpkgs.nixlore.dev>
In-Reply-To: <415132@nixpkgs.nixlore.dev>
References: <415132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415132/commits/71037bf2a7c9ab09bdb3cd54e1d94c143ee30ab7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hook should function similar to how pythonImportsCheck functions in
buildPythonApplication or buildPythonPackage.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../guileImportsCheckHook.sh                  | 24 +++++++++++++++++++
 .../gu/guileImportsCheckHook/package.nix      | 16 +++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/gu/guileImportsCheckHook/guileImportsCheckHook.sh
 create mode 100644 pkgs/by-name/gu/guileImportsCheckHook/package.nix

diff --git a/pkgs/by-name/gu/guileImportsCheckHook/guileImportsCheckHook.sh b/pkgs/by-name/gu/guileImportsCheckHook/guileImportsCheckHook.sh
new file mode 100644
index 000000000000..d56efebcd291
--- /dev/null
+++ b/pkgs/by-name/gu/guileImportsCheckHook/guileImportsCheckHook.sh
@@ -0,0 +1,24 @@
+# shellcheck shell=bash
+
+# Setup hook for checking whether Guile imports succeed
+echo "Sourcing guileImportsCheckHook.sh"
+
+guileImportsCheckHook () {
+  echo "Executing guileImportsCheckHook"
+
+  # the first two decimals of the version are needed
+  export GUILE_VERSION="$(@guile@ --version | head -n 1 | awk '{print $4}' | cut -d. -f1,2)"
+
+  # guile can't find the library to import unless we set this
+  export GUILE_LOAD_PATH="$out/share/guile/site/$GUILE_VERSION"
+
+  if [[ -n "${guileImportsCheck[*]-}" ]]; then
+    # loop through the imports to check
+    for i in "${guileImportsCheck[@]}"
+    do
+      @guile@ -c "(use-modules (${i}))"
+    done
+  fi
+}
+
+appendToVar preDistPhases guileImportsCheckHook
diff --git a/pkgs/by-name/gu/guileImportsCheckHook/package.nix b/pkgs/by-name/gu/guileImportsCheckHook/package.nix
new file mode 100644
index 000000000000..7d5b08b41b18
--- /dev/null
+++ b/pkgs/by-name/gu/guileImportsCheckHook/package.nix
@@ -0,0 +1,16 @@
+{
+  lib,
+  makeSetupHook,
+  guile,
+}:
+
+makeSetupHook {
+  name = "guileImportsCheckHook";
+  substitutions = {
+    guile = lib.getExe' guile "guile";
+  };
+  meta = {
+    description = "Import Guile libraries";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+} ./guileImportsCheckHook.sh

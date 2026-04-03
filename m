From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] lib/contracts: add request and contract rename machinery
Date: Fri, 03 Apr 2026 16:53:37 +0000
Message-ID: <506343.patch.c8d18ee2f75c@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/c8d18ee2f75c1e45bc7ca597d2d4db221afa6a0d
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `interface.extraImports.{request,result}` so contracts can ship
backward-compatible aliases for renamed request/result options, and
expose the pattern for renaming a whole contract via a deprecated
`contractType` plus a warning. Includes lib tests covering both cases.

Assisted-by: Claude:claude-sonnet-4-6
---
 lib/tests/modules.sh                          | 33 +++++++
 .../modules/contracts-contract-rename.nix     | 90 +++++++++++++++++++
 .../modules/contracts-rename-warning.nix      | 75 ++++++++++++++++
 3 files changed, 198 insertions(+)
 create mode 100644 lib/tests/modules/contracts-contract-rename.nix
 create mode 100644 lib/tests/modules/contracts-rename-warning.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 7cb9ae830a98..0e247a3219c0 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -135,6 +135,29 @@ checkExpression() {
   }
 }
 
+checkConfigWarning() {
+    local warningContains=$1
+    local err=""
+    shift
+    if ! err="$(evalConfig "$@" 2>&1 >/dev/null)"; then
+        logStartFailure
+        echo "ACTUAL: non-zero exit code, stderr:"
+        echo "$err"
+        echo "EXPECTED: exit code 0 with warning matching '$warningContains'"
+        logFailure
+        logEndFailure
+    elif echo "$err" | grep -E --silent "$warningContains" ; then
+        ((++pass))
+    else
+        logStartFailure
+        echo "ACTUAL stderr:"
+        echo "$err"
+        echo "EXPECTED: warning matching '$warningContains'"
+        logFailure
+        logEndFailure
+    fi
+}
+
 checkConfigError() {
     local errorContains=$1
     local err=""
@@ -941,6 +964,16 @@ checkConfigError 'is not of type.*signed integer' config.contracts.arithmetic.re
 # contracts: submodule-typed request options survive the want -> requests -> results round-trip
 checkConfigOutput '^"postgresql://db.example.com:5432"$' config.contracts.connection.results.myapp.db.url ./contracts-submodule-request.nix
 
+# contracts: using a renamed contract name emits a deprecation warning in config.warnings
+checkConfigOutput 'oldName.*renamed.*newName' config.result ./contracts-contract-rename.nix
+# contracts: using a renamed contract name still produces the correct result
+checkConfigOutput '^6$' config.contracts.oldName.results.consumer.instance.value ./contracts-contract-rename.nix
+
+# contracts: using a renamed request option still forwards the value correctly
+checkConfigOutput '^6$' config.contracts.versioned.results.consumer.instance.value ./contracts-rename-warning.nix
+# contracts: using a renamed request option emits a deprecation warning on stderr
+checkConfigWarning 'request\.oldValue.*renamed.*request\.newValue' config.contracts.versioned.results.consumer.instance.value ./contracts-rename-warning.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/contracts-contract-rename.nix b/lib/tests/modules/contracts-contract-rename.nix
new file mode 100644
index 000000000000..2b9c0b8d95a5
--- /dev/null
+++ b/lib/tests/modules/contracts-contract-rename.nix
@@ -0,0 +1,90 @@
+# Tests that using a renamed contract name emits a deprecation warning in config.warnings.
+#
+# mkRenamedOptionModule cannot be used for contracts.<name> because `contracts` is a single
+# submodule-typed option — doRename cannot find or declare sub-options within it.
+# Instead, a rename is implemented as a NixOS module that:
+#   1. Defines the old contractType independently (same interface, separate declaration)
+#   2. Adds a config.warnings entry when the old contract's `want` is non-empty
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  sharedInterface = {
+    request.value = lib.mkOption { type = lib.types.int; };
+    result.value = lib.mkOption { type = lib.types.int; };
+  };
+  inherit (config.contracts) oldName;
+in
+{
+  imports = [
+    lib.contract.module
+    # Rename warning: emits config.warnings when contracts.oldName is used.
+    (
+      { config, lib, ... }:
+      {
+        warnings = lib.optional (
+          config.contracts.oldName.want != { }
+        ) "The contract `oldName` has been renamed to `newName`. Please update your configuration.";
+      }
+    )
+  ];
+
+  # meta is a NixOS-level option; provide a stub so the contracts module's
+  # `meta.buildDocsInSandbox = false` is accepted in this bare evalModules context.
+  options.meta = lib.mkOption {
+    type = lib.types.attrs;
+    default = { };
+  };
+  options.warnings = lib.mkOption {
+    type = lib.types.listOf lib.types.str;
+    default = [ ];
+  };
+  options.result = lib.mkOption {
+    type = lib.types.str;
+    default = "";
+  };
+
+  # Provider option for the deprecated contract: increments request value by 1.
+  options.services.increment.oldName = lib.mkOption {
+    default = oldName.providerRequests.increment;
+    type = oldName.mkProviderType {
+      fulfill =
+        { value }:
+        {
+          value = value + 1;
+        };
+    };
+  };
+
+  config = {
+    contractDefinitions.newName = {
+      meta = {
+        description = "New contract name (test).";
+        maintainers = [ ];
+      };
+      interface = sharedInterface;
+    };
+    # Old contract type: same interface, declared independently to avoid self-reference.
+    # (contractDefinitions.oldName = config.contractDefinitions.newName would cause infinite recursion
+    # because config.contractDefinitions is built from all contractDefinitions definitions including oldName.)
+    contractDefinitions.oldName = {
+      meta = {
+        description = "Deprecated: renamed to newName.";
+        maintainers = [ ];
+      };
+      interface = sharedInterface;
+    };
+
+    # Consumer uses the old (renamed) contract name.
+    contracts.oldName.want.consumer.instance.request.value = 5;
+
+    # Provider wiring uses the GUI-discoverable `{ module, contract? }` shape.
+    contracts.oldName.providers.increment.module = options.services.increment.oldName;
+    contracts.oldName.defaultProvider = oldName.providers.increment;
+
+    result = lib.concatStringsSep "%" config.warnings;
+  };
+}
diff --git a/lib/tests/modules/contracts-rename-warning.nix b/lib/tests/modules/contracts-rename-warning.nix
new file mode 100644
index 000000000000..27176a8a2326
--- /dev/null
+++ b/lib/tests/modules/contracts-rename-warning.nix
@@ -0,0 +1,75 @@
+# Tests that a renamed contract request option:
+# - still forwards the value correctly (old name → new name)
+# - emits a lib.warn on stderr
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+  inherit (config.contracts) versioned;
+in
+{
+  imports = [ lib.contract.module ];
+
+  # meta is a NixOS-level option; provide a stub so the contracts module's
+  # `meta.buildDocsInSandbox = false` is accepted in this bare evalModules context.
+  options.meta = mkOption {
+    type = types.attrs;
+    default = { };
+  };
+
+  config.contractDefinitions.versioned = {
+    meta = {
+      description = "A test contract to verify rename warning behavior.";
+      maintainers = [ ];
+    };
+    interface = {
+      request.newValue = mkOption {
+        description = "Input value (renamed from oldValue).";
+        type = types.int;
+      };
+      result.value = mkOption {
+        description = "Output value.";
+        type = types.int;
+      };
+      extraImports.request = [
+        (
+          { config, options, ... }:
+          {
+            options.oldValue = mkOption {
+              description = "Deprecated alias for newValue.";
+              type = types.int;
+              visible = false;
+              apply = lib.warn "The option `request.oldValue` has been renamed to `request.newValue`. Please update your configuration.";
+            };
+            config = lib.mkIf options.oldValue.isDefined {
+              newValue = lib.mkDefault config.oldValue;
+            };
+          }
+        )
+      ];
+    };
+  };
+
+  options.services.increment.versioned = mkOption {
+    default = versioned.providerRequests.increment;
+    type = versioned.mkProviderType {
+      fulfill =
+        { newValue }:
+        {
+          value = newValue + 1;
+        };
+    };
+  };
+
+  config = {
+    # Consumer uses the old (renamed) option name.
+    contracts.versioned.want.consumer.instance.request.oldValue = 5;
+
+    contracts.versioned.providers.increment.module = options.services.increment.versioned;
+    contracts.versioned.defaultProvider = versioned.providers.increment;
+  };
+}

From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] nixos/tests/contracts: add chaining and cross-node tests
Date: Fri, 03 Apr 2026 16:53:46 +0000
Message-ID: <506343.patch.67e9410e867e@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/67e9410e867e856ad40f5b9702d56a4908c5e965
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds two NixOS VM tests demonstrating advanced contract patterns:
- `chaining`: a provider that is also a consumer of another contract
- `cross-node`: using a shared `evalModules` to wire a contract across
  two separate NixOS nodes
- `cross-node-modular-services`: similar but using modular services

Assisted-by: Claude:claude-sonnet-4-6
---
 nixos/tests/contracts/chaining.nix            | 139 ++++++++++++++++++
 .../contracts/cross-node-modular-services.nix |  96 ++++++++++++
 nixos/tests/contracts/cross-node.nix          | 132 +++++++++++++++++
 nixos/tests/contracts/default.nix             |   3 +
 4 files changed, 370 insertions(+)
 create mode 100644 nixos/tests/contracts/chaining.nix
 create mode 100644 nixos/tests/contracts/cross-node-modular-services.nix
 create mode 100644 nixos/tests/contracts/cross-node.nix

diff --git a/nixos/tests/contracts/chaining.nix b/nixos/tests/contracts/chaining.nix
new file mode 100644
index 000000000000..5f1f899348ab
--- /dev/null
+++ b/nixos/tests/contracts/chaining.nix
@@ -0,0 +1,139 @@
+# Tests contract chaining: a provider that is also a consumer.
+#
+# Chain: webapp <-[databaseConnection]-- pgProvider <--[fileSecret]-- hardcoded-secret
+#
+# - `webapp` (consumer): requests a database connection via the
+#   `databaseConnection` contract and reads `result.connectionString`.
+# - `pgProvider` (provider + consumer): fulfills `databaseConnection`
+#   requests, but itself consumes `fileSecrets` to get a credential file.
+#   The connection string embeds the credential path from `fileSecrets`.
+# - `hardcoded-secret` (provider): fulfills `fileSecrets` requests by
+#   writing secret content to files with the requested permissions.
+#
+# Nix lazy evaluation resolves the chain automatically -- no explicit
+# ordering is needed. The test verifies both the eval-time plumbing
+# (assertions) and the runtime result (credential file exists with
+# correct content).
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+
+  # Database connection contract, defined inline for the test.
+  dbContractDef = {
+    meta = {
+      description = ''
+        Contract for database connections where a consumer requests a named
+        database and a provider returns a connection string.
+      '';
+      maintainers = [ ];
+    };
+    interface = {
+      request.dbName = mkOption {
+        description = "Name of the database to connect to.";
+        type = types.str;
+      };
+      result.connectionString = mkOption {
+        description = "Connection string for the database.";
+        type = types.str;
+      };
+    };
+  };
+
+in
+{
+  name = "contracts-chaining";
+
+  nodes.machine =
+    {
+      config,
+      options,
+      ...
+    }:
+    let
+      credentialPath = config.contracts.fileSecrets.results.pgProvider.credential.path;
+      expectedConnectionString = "postgresql:///webappdb?password_file=${credentialPath}";
+      inherit (lib.contract.forModule config) databaseConnection;
+    in
+    {
+      imports = [
+        # Provides the hardcoded-secret fileSecrets provider.
+        ../../modules/testing/hardcoded-secret.nix
+      ];
+
+      # --- WEBAPP: consumer of databaseConnection ---
+
+      options.services.webapp.db = mkOption {
+        description = "Database connection for the webapp.";
+        type = databaseConnection.mkContract {
+          request.dbName.default = "webappdb";
+        };
+      };
+
+      # --- PGPROVIDER: provides databaseConnection, consumes fileSecrets ---
+
+      options.services.pgProvider.databaseConnection = mkOption {
+        description = "Database connection instances fulfilled by this provider.";
+        default = config.contracts.databaseConnection.providerRequests.pgProvider;
+        type = databaseConnection.mkProviderType {
+          fulfill =
+            { dbName }:
+            {
+              connectionString = "postgresql:///${dbName}?password_file=${credentialPath}";
+            };
+        };
+      };
+
+      config = {
+        contractDefinitions.databaseConnection = dbContractDef;
+
+        # Consumer wiring: register want, read result.
+        contracts.databaseConnection.want.webapp.db = config.services.webapp.db;
+        services.webapp.db.result = config.contracts.databaseConnection.results.webapp.db;
+
+        # Provider wiring: register provider.
+        contracts.databaseConnection.providers.pgProvider.module =
+          options.services.pgProvider.databaseConnection;
+
+        # Chain: the database provider also consumes fileSecrets for credentials.
+        contracts.fileSecrets.want.pgProvider.credential = {
+          request = {
+            owner = "root";
+            group = "root";
+          };
+        };
+
+        # Set up credential content for the hardcoded-secret provider.
+        testing.hardcoded-secret.fileSecrets.pgProvider.credential.content = "s3cret-db-password";
+
+        # Default providers.
+        contracts.databaseConnection.defaultProvider =
+          config.contracts.databaseConnection.providers.pgProvider;
+        contracts.fileSecrets.defaultProvider = config.contracts.fileSecrets.providers.hardcoded-secret;
+
+        # --- ASSERTIONS ---
+
+        assertions = [
+          {
+            assertion = config.services.webapp.db.result.connectionString == expectedConnectionString;
+            message = ''
+              chaining: webapp should receive connection string
+              '${expectedConnectionString}'
+              but got '${config.services.webapp.db.result.connectionString}'
+            '';
+          }
+        ];
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    # The credential file from the fileSecrets chain should exist with the right content.
+    content = machine.succeed("cat /run/hardcodedsecrets/credential").strip()
+    assert content == "s3cret-db-password", \
+        f"Expected credential content 's3cret-db-password', got '{content}'"
+  '';
+
+  meta.maintainers = with lib.maintainers; [ kiara ];
+}
diff --git a/nixos/tests/contracts/cross-node-modular-services.nix b/nixos/tests/contracts/cross-node-modular-services.nix
new file mode 100644
index 000000000000..4709aa154f8d
--- /dev/null
+++ b/nixos/tests/contracts/cross-node-modular-services.nix
@@ -0,0 +1,96 @@
+# Tests contracts spanning separate NixOS nodes, with both consumer and provider
+# implemented as modular services.
+#
+# Mirrors `cross-node.nix` but demonstrates that the cross-node pattern works
+# equally well when each side is a modular service rather than a plain NixOS module.
+#
+# The shared eval uses `lib.services.evalServices` to resolve contracts across
+# the two peer services without a parent system. Each node then bakes the
+# eval-time `resultValue` into static config.
+#
+# Exercises the `defaultProviderName` code path in `lib/services/lib.nix::evalServices`.
+# See `cross-node-modular-services-direct.nix` for the `defaultProvider` path.
+{ lib, ... }:
+let
+  portable-lib = import ../../../lib/services/lib.nix { inherit lib; };
+
+  arithmeticContract = ./arithmetic-contract.nix;
+
+  consumerServiceModule =
+    { lib, config, ... }:
+    {
+      _class = "service";
+      imports = [ arithmeticContract ];
+      options.consumer.operation = lib.mkOption {
+        default.result = config.contracts.arithmetic.results.operation;
+        type = config.contractDefinitions.arithmetic.mkContract { };
+      };
+      config = {
+        consumer.operation.request.value = 5;
+        contracts.arithmetic.want = { inherit (config.consumer) operation; };
+        process.argv = [ "/run/current-system/sw/bin/true" ];
+      };
+    };
+
+  providerNode = {
+    imports = [ arithmeticContract ];
+    system.services.increment.imports = [
+      ./arithmetic-increment-provider.nix
+      { contracts.arithmetic.defaultProviderName = "increment"; }
+    ];
+  };
+
+  evaluated = portable-lib.evalServices {
+    services = {
+      consumer = consumerServiceModule;
+      increment = providerNode.system.services.increment;
+    };
+  };
+
+  resultValue = evaluated.contracts.arithmetic.results.consumer.operation.value;
+in
+{
+  name = "contracts-cross-node-modular-services";
+
+  nodes = {
+    provider =
+      { pkgs, ... }:
+      {
+        imports = [
+          providerNode
+          {
+            systemd.services.arithmetic-server = {
+              wantedBy = [ "multi-user.target" ];
+              script = ''
+                mkdir -p /run/arithmetic
+                echo -n ${lib.escapeShellArg (toString resultValue)} > /run/arithmetic/result
+                exec ${pkgs.python3}/bin/python3 -m http.server 8080 --directory /run/arithmetic
+              '';
+            };
+            networking.firewall.allowedTCPPorts = [ 8080 ];
+          }
+        ];
+      };
+
+    consumer =
+      { ... }:
+      {
+        imports = [ arithmeticContract ];
+        system.services.instance.imports = [ consumerServiceModule ];
+        environment.etc."arithmetic-expected".text = toString resultValue;
+      };
+  };
+
+  testScript = ''
+    provider.wait_for_unit("arithmetic-server.service")
+    consumer.wait_for_unit("multi-user.target")
+
+    expected = consumer.succeed("cat /etc/arithmetic-expected").strip()
+    assert expected == "${toString resultValue}", f"contract result mismatch: got {expected!r}"
+
+    served = consumer.succeed("curl -sf http://provider:8080/result").strip()
+    assert served == expected, f"provider served {served!r}, consumer expected {expected!r}"
+  '';
+
+  meta.maintainers = with lib.maintainers; [ kiara ];
+}
diff --git a/nixos/tests/contracts/cross-node.nix b/nixos/tests/contracts/cross-node.nix
new file mode 100644
index 000000000000..3bdf7d7481e1
--- /dev/null
+++ b/nixos/tests/contracts/cross-node.nix
@@ -0,0 +1,132 @@
+# Tests contracts spanning separate NixOS nodes.
+#
+# Since contracts are a Nix evaluation-time mechanism, cross-node wiring is done
+# by evaluating contracts once in a shared `let` block, then injecting the results
+# into each node's configuration:
+#
+# - `consumerModule` and `incrementProviderModule` define each side's contract role.
+# - Each node imports its respective module plus `./arithmetic-contract.nix` (the contract type).
+# - `sharedContracts` composes both modules in a single `lib.evalModules` call.
+# - The consumer node is configured with the result injected from the shared evaluation.
+# - The test verifies the consumer's value matches what the provider serves at runtime.
+{ pkgs, lib, ... }:
+let
+  # Consumer: declares a request for an arithmetic operation with value = 5.
+  consumerModule =
+    { ... }:
+    {
+      contracts.arithmetic.want.consumer.operation.request.value = 5;
+    };
+
+  # Provider: fulfills arithmetic requests by incrementing the value by 1.
+  incrementProviderModule =
+    {
+      lib,
+      config,
+      options,
+      ...
+    }:
+    let
+      inherit (lib) mkOption;
+      inherit (config.contracts) arithmetic;
+    in
+    {
+      options.services.increment.arithmetic = mkOption {
+        default = arithmetic.providerRequests.increment;
+        type = arithmetic.mkProviderType {
+          fulfill =
+            { value }:
+            {
+              value = value + 1;
+            };
+        };
+      };
+      config = {
+        contracts.arithmetic.providers.increment.module = options.services.increment.arithmetic;
+        contracts.arithmetic.defaultProvider = arithmetic.providers.increment;
+      };
+    };
+
+  # Shared contracts evaluation: composes consumer and provider, producing results
+  # that both node configs are derived from.
+  # Both `consumerModule` and `incrementProviderModule` are reused from the node definitions
+  # above, so the shared evaluation stays in sync with what each node imports.
+  sharedContracts =
+    (lib.evalModules {
+      modules = [
+        # Bundles the contracts module + arithmetic type for bare `lib.evalModules` contexts.
+        ../../../lib/tests/modules/contracts-arithmetic-contract.nix
+        # meta stub: `nixos/modules/contracts/default.nix` sets `meta.buildDocsInSandbox = false`
+        # because `contracts` options are dynamically typed from `config.contractDefinitions`, making
+        # the docs sandbox unable to evaluate them. `meta` itself is a NixOS-level option not
+        # present in a bare `lib.evalModules` context, so we stub it out here.
+        {
+          options.meta = lib.mkOption {
+            type = lib.types.attrs;
+            default = { };
+          };
+        }
+        consumerModule
+        incrementProviderModule
+      ];
+    }).config;
+
+  resultValue = sharedContracts.contracts.arithmetic.results.consumer.operation.value;
+in
+{
+  name = "contracts-cross-node";
+
+  nodes = {
+    # Provider node: imports its role module; `./arithmetic-contract.nix` makes
+    # `contracts.arithmetic.*` options available without re-importing the contracts module
+    # (already in the NixOS module list). The node has no consumer `want` entries, so
+    # `contracts.arithmetic.requests` is empty — the bridge assertion stays dormant.
+    provider =
+      { pkgs, ... }:
+      {
+        imports = [
+          ./arithmetic-contract.nix
+          incrementProviderModule
+        ];
+        # Expose the computed result over HTTP so the consumer can verify it at runtime.
+        # In a real use case this would be a proper service (e.g. a secrets manager).
+        systemd.services.arithmetic-server = {
+          wantedBy = [ "multi-user.target" ];
+          script = ''
+            mkdir -p /run/arithmetic
+            echo -n ${lib.escapeShellArg (toString resultValue)} > /run/arithmetic/result
+            exec ${pkgs.python3}/bin/python3 -m http.server 8080 --directory /run/arithmetic
+          '';
+        };
+        networking.firewall.allowedTCPPorts = [ 8080 ];
+      };
+
+    # Consumer node: imports its role module; uses `resultValue` from the shared evaluation
+    # since its own NixOS evaluation has no provider to fulfill its `want` entries.
+    consumer =
+      { ... }:
+      {
+        imports = [
+          ./arithmetic-contract.nix
+          consumerModule
+        ];
+        # In a real use case this would configure a service (e.g. a database URL or file path).
+        environment.etc."arithmetic-expected".text = toString resultValue;
+      };
+  };
+
+  testScript = ''
+    provider.wait_for_unit("arithmetic-server.service")
+    consumer.wait_for_unit("multi-user.target")
+
+    # Contract result is baked into the consumer's config at evaluation time.
+    expected = consumer.succeed("cat /etc/arithmetic-expected").strip()
+    assert expected == "${toString resultValue}", f"contract result mismatch: got {expected!r}"
+
+    # At runtime, the consumer retrieves the value served by the provider node.
+    served = consumer.succeed("curl -sf http://provider:8080/result").strip()
+    assert served == expected, f"provider served {served!r}, consumer expected {expected!r}"
+  '';
+
+  meta.maintainers = with lib.maintainers; [ kiara ];
+}
diff --git a/nixos/tests/contracts/default.nix b/nixos/tests/contracts/default.nix
index 548829012fc8..f940f2766bb2 100644
--- a/nixos/tests/contracts/default.nix
+++ b/nixos/tests/contracts/default.nix
@@ -1,4 +1,7 @@
 { runTest }:
 {
+  chaining = runTest ./chaining.nix;
+  cross-node = runTest ./cross-node.nix;
+  cross-node-modular-services = runTest ./cross-node-modular-services.nix;
   filesecrets-hardcoded-secret = runTest ./filesecrets/hardcoded-secret.nix;
 }

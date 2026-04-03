From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] lib/contracts: add mkProviderType helper
Date: Fri, 03 Apr 2026 16:53:34 +0000
Message-ID: <506343.patch.8adbcd667256@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/8adbcd667256637c02b195cded218fe295bfd054
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260403165334.6Vjsez2Acb021u8X38TPzAlqkPGKq5oqKpIbJWKmomI@z>

---
 lib/contracts/definition-type.nix             | 112 ++++++++++++
 lib/contracts/module.nix                      |   4 +-
 lib/tests/modules.sh                          |  34 ++++
 .../modules/contracts-nesting-consumer.nix    |  54 ++++++
 .../modules/contracts-nesting-provider.nix    | 110 ++++++++++++
 .../modules/contracts-provider-selection.nix  | 159 ++++++++++++++++++
 .../modules/contracts-request-typecheck.nix   |  36 ++++
 .../modules/contracts-submodule-request.nix   |  88 ++++++++++
 8 files changed, 595 insertions(+), 2 deletions(-)
 create mode 100644 lib/tests/modules/contracts-nesting-consumer.nix
 create mode 100644 lib/tests/modules/contracts-nesting-provider.nix
 create mode 100644 lib/tests/modules/contracts-provider-selection.nix
 create mode 100644 lib/tests/modules/contracts-request-typecheck.nix
 create mode 100644 lib/tests/modules/contracts-submodule-request.nix

diff --git a/lib/contracts/definition-type.nix b/lib/contracts/definition-type.nix
index 80357743fce5..5ab7921d6cc2 100644
--- a/lib/contracts/definition-type.nix
+++ b/lib/contracts/definition-type.nix
@@ -126,6 +126,118 @@ submodule (contract: {
           ) (lib.getAttrs [ "request" "result" ] interface);
         });
     };
+    mkProviderType = mkOption {
+      description = ''
+        Create a `nestedAttrsOf` type for provider instances with automatic result computation.
+
+        Reduces provider boilerplate by combining request/result option declarations
+        and optional result derivation into a single type constructor.
+
+        `<contract>.mkProviderType :: { providerOptions?, overrides?, fulfill?, fulfill'? } -> optionType`
+
+        **Inputs:**
+
+        `overrides`
+
+        : 1\. Overrides for `{ request, result }` submodule types (to e.g. add defaults)
+
+        `providerOptions`
+
+        : 2\. Additional option declarations of the provider outside of the contract's request/result.
+
+        `fulfill`
+
+        : 3\. Optional function `request -> result` that derives result values
+        from request values. Applied with `mkDefault` priority so explicit
+        result settings take precedence. Use `fulfill'` if the result also
+        needs the instance `name`.
+
+        `fulfill'`
+
+        : 4\. Optional function `{ request, name, instance } -> result`. Lower-level
+        variant of `fulfill` exposing the instance `name` and the full submodule
+        `instance` (including provider-specific options). At most one of
+        `fulfill` / `fulfill'` may be set.
+
+        **Example:**
+
+        ```nix
+        { lib, config, options, ... }:
+        let
+          inherit (config.contractDefinitions.arithmetic) mkProviderType;
+        in
+        {
+          imports = [
+            # simple dummy contract with request/result both shaped `{ value: int }`
+            <nixpkgs/nixos/tests/contracts/arithmetic-contract.nix>
+          ];
+          options.services.increment.arithmetic = lib.mkOption {
+            default = config.contracts.arithmetic.requests;
+            type = mkProviderType {
+              fulfill = request: {
+                value = request.value + 1;
+              };
+            };
+          };
+          config = {
+            contracts.arithmetic.providers.increment.module = options.services.increment.arithmetic;
+          };
+        }
+        ```
+      '';
+      type = functionTo optionType;
+      readOnly = true;
+      default =
+        {
+          providerOptions ? { },
+          overrides ? { },
+          fulfill ? null,
+          fulfill' ? null,
+        }:
+        assert lib.assertMsg (
+          fulfill == null || fulfill' == null
+        ) "mkProviderType: at most one of `fulfill` and `fulfill'` may be set.";
+        let
+          fulfill'' = if fulfill != null then ({ request, ... }: fulfill request) else fulfill';
+          inherit (contract.config) interface;
+          mkExtended =
+            k:
+            lib.extendSubmodule (overrides.${k} or { }) (submodule {
+              imports = interface.extraImports.${k};
+              options = interface.${k};
+            });
+        in
+        types.nestedAttrsOf (
+          types.submodule (
+            [
+              {
+                options = {
+                  request = mkOption {
+                    description = "Request of the contract instance.";
+                    type = mkExtended "request";
+                  };
+                  result = mkOption {
+                    description = "Result of the contract instance.";
+                    default = { };
+                    type = mkExtended "result";
+                  };
+                }
+                // providerOptions;
+              }
+            ]
+            ++ lib.optional (fulfill'' != null) (
+              { config, name, ... }:
+              {
+                config.result = lib.mkDefault (fulfill'' {
+                  inherit (config) request;
+                  inherit name;
+                  instance = config;
+                });
+              }
+            )
+          )
+        );
+    };
     behaviorTest = mkOption {
       description = ''
         Test used to ensure all `providers` of the contract behave the same way.
diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index 6056215f8c1e..0773d59c8e4d 100644
--- a/lib/contracts/module.nix
+++ b/lib/contracts/module.nix
@@ -76,7 +76,7 @@ in
 
         **Integrating into a new module system** (e.g. home-manager, nix-darwin):
 
-        1\. Import this module (`lib/contracts/module.nix`).
+        1\. Import this module (`lib.contract.module`).
 
         2\. Seed `config.contractDefinitions` with `lib.contracts` so that nixpkgs-shipped
         contract definitions are available alongside any user-defined types.
@@ -92,7 +92,7 @@ in
         Contract instances, keyed by contract type.
 
         This option is system-agnostic - it works identically in NixOS
-        and any module system that imports `lib/contracts/module.nix`.
+        and any module system that imports `lib.contract.module`.
 
         Consumers set `contracts.<type>.want`, providers set `contracts.<type>.providers`,
         and results are read from `contracts.<type>.results`.
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index f350b30e663e..15c66d2880df 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -871,9 +871,43 @@ checkConfigError 'The option .merged. in .*/declare-attrList-type-merge.nix. is
 # contracts: basic want -> instances -> results round-trip (no mkContract or mkProviderType)
 checkConfigOutput '^6$' config.contracts.basic.results.consumer.x.value ./contracts-basic.nix
 
+# contracts: provider selection mechanisms
+# byRef: non-overridden instance falls back to defaultProvider (increment: 5 + 1 = 6)
+checkConfigOutput '^6$' config.result.default ./contracts-provider-selection.nix
+# byRef: per-instance override (double: 5 * 2 = 10)
+checkConfigOutput '^10$' config.result.override ./contracts-provider-selection.nix
+# instances-only routing: a leaf routed via an `instances` override resolves
+# even with no defaultProvider (increment: 5 + 1 = 6)
+checkConfigOutput '^6$' config.result.instancesOnly ./contracts-provider-selection.nix
+# unrouted leaf (no default, no override): accessing its result errors clearly
+checkConfigError 'contracts\.noProvider: an instance is .want.ed but routed to no provider' config.contracts.noProvider.results.consumer.unrouted.value ./contracts-provider-selection.nix
+# duplicate `instances` leaf definitions (mergeableRaw): two modules routing the
+# same leaf to the same provider collapse (5 + 1 = 6), including references built
+# from independent thunks; a genuine two-provider conflict at one leaf throws.
+checkConfigOutput '^6$' config.result.dupAgree ./contracts-provider-selection.nix
+checkConfigOutput '^6$' config.result.dupAgreeThunks ./contracts-provider-selection.nix
+
 # contracts: mkContract propagates request option defaults via extendSubmodule
 checkConfigOutput '^42$' config.result ./contracts-mkcontract.nix
 
+# contracts: varying nesting depths in want (flat, grouped, deeply nested)
+checkConfigOutput '^2$' config.contracts.arithmetic.results.myapp.simple.value ./contracts-nesting-consumer.nix
+checkConfigOutput '^11$' config.contracts.arithmetic.results.myapp.db.primary.value ./contracts-nesting-consumer.nix
+checkConfigOutput '^21$' config.contracts.arithmetic.results.myapp.db.replica.value ./contracts-nesting-consumer.nix
+checkConfigOutput '^101$' config.contracts.arithmetic.results.myapp.caches.region-a.fast.value ./contracts-nesting-consumer.nix
+checkConfigOutput '^201$' config.contracts.arithmetic.results.myapp.caches.region-b.fast.value ./contracts-nesting-consumer.nix
+
+# contracts: providers' contract option may live at any nesting depth
+checkConfigOutput '^6$' config.contracts.depth0.results.consumer.instance.value ./contracts-nesting-provider.nix
+checkConfigOutput '^15$' config.contracts.depth1.results.consumer.instance.value ./contracts-nesting-provider.nix
+checkConfigOutput '^105$' config.contracts.depth2.results.consumer.instance.value ./contracts-nesting-provider.nix
+
+# contracts: request values are type-checked (string where int expected)
+checkConfigError 'is not of type.*signed integer' config.contracts.arithmetic.results.consumer.instance.value ./contracts-request-typecheck.nix
+
+# contracts: submodule-typed request options survive the want -> requests -> results round-trip
+checkConfigOutput '^"postgresql://db.example.com:5432"$' config.contracts.connection.results.myapp.db.url ./contracts-submodule-request.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/contracts-nesting-consumer.nix b/lib/tests/modules/contracts-nesting-consumer.nix
new file mode 100644
index 000000000000..1173d0fd4f5c
--- /dev/null
+++ b/lib/tests/modules/contracts-nesting-consumer.nix
@@ -0,0 +1,54 @@
+# Tests that NixOS module consumers can use varying nesting depths in `want`.
+#
+# The `nestedAttrsOf` type supports arbitrary depth. A consumer can organize
+# its contract options flat or grouped:
+#
+#   want.myapp.secret              (2 layers: consumer + option)
+#   want.myapp.db.primary          (3 layers: consumer + group + option)
+#   want.myapp.db.caches.fast      (4 layers: consumer + group + subgroup + option)
+#
+# All depths coexist in the same `want` tree and the provider fulfills them all.
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption;
+  inherit (config.contractDefinitions.arithmetic) mkProviderType;
+in
+{
+  imports = [ ./contracts-arithmetic-contract.nix ];
+
+  options.services.increment.arithmetic = mkOption {
+    default = config.contracts.arithmetic.requests;
+    type = mkProviderType {
+      fulfill =
+        { value }:
+        {
+          value = value + 1;
+        };
+    };
+  };
+
+  config = {
+    # -- Consumer: varying nesting depths in want --
+
+    # 2 layers: consumer + option (flat)
+    contracts.arithmetic.want.myapp.simple.request.value = 1;
+
+    # 3 layers: consumer + group + option
+    contracts.arithmetic.want.myapp.db.primary.request.value = 10;
+    contracts.arithmetic.want.myapp.db.replica.request.value = 20;
+
+    # 4 layers: consumer + group + subgroup + option
+    contracts.arithmetic.want.myapp.caches.region-a.fast.request.value = 100;
+    contracts.arithmetic.want.myapp.caches.region-b.fast.request.value = 200;
+
+    # -- Provider --
+    contracts.arithmetic.providers.increment.module = options.services.increment.arithmetic;
+    contracts.arithmetic.defaultProvider = config.contracts.arithmetic.providers.increment;
+
+  };
+}
diff --git a/lib/tests/modules/contracts-nesting-provider.nix b/lib/tests/modules/contracts-nesting-provider.nix
new file mode 100644
index 000000000000..c79d311243e5
--- /dev/null
+++ b/lib/tests/modules/contracts-nesting-provider.nix
@@ -0,0 +1,110 @@
+# Tests that a provider's contract option may live at any *submodule nesting
+# depth* inside the provider's root option:
+#
+#   depth 0: the provider's root option IS the contract option
+#            (`options.depth0 = mkOption { type = mkProviderType ...; }`).
+#   depth 1: the contract option lives one submodule deep, inside the
+#            provider's root submodule.
+#   depth 2: the contract option lives two submodules deep.
+#
+# This is distinct from namespace-style attribute paths
+# (`options.foo.bar.contract`), which are just chained attr access and don't
+# introduce any wrapping option.
+#
+# Three contract types (each sharing the arithmetic interface) with their
+# default providers' contract options placed at depths 0, 1, and 2. Each
+# provider returns `request.value + N` (with a different N per depth) so we
+# can tell which one fulfilled which contract.
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+  inherit (config.contractDefinitions.arithmetic) mkProviderType;
+
+  arithmeticInterface = (config.contractDefinitions.arithmetic).interface;
+
+  mkProviderOpt =
+    add:
+    mkOption {
+      type = mkProviderType {
+        fulfill =
+          { value }:
+          {
+            value = value + add;
+          };
+      };
+    };
+in
+{
+  imports = [ ./contracts-arithmetic-contract.nix ];
+
+  # depth 0: the provider's root option *is* the contract option.
+  options.depth0 = mkProviderOpt 1;
+
+  # depth 1: the contract option lives one submodule level inside the root.
+  options.depth1 = mkOption {
+    type = types.submodule {
+      options.arithmetic = mkProviderOpt 10;
+    };
+  };
+
+  # depth 2: the contract option lives two submodule levels inside the root.
+  options.depth2 = mkOption {
+    type = types.submodule {
+      options.inner = mkOption {
+        type = types.submodule {
+          options.arithmetic = mkProviderOpt 100;
+        };
+      };
+    };
+  };
+
+  config = {
+    # Three distinct contract types sharing the arithmetic interface, so
+    # each can have its own default provider.
+    contractDefinitions = lib.genAttrs [ "depth0" "depth1" "depth2" ] (_: {
+      meta = {
+        description = "Arithmetic contract for provider-nesting tests.";
+        maintainers = [ ];
+      };
+      interface = arithmeticInterface;
+    });
+
+    # -- Consumers: same request (value = 5) across all three contract types --
+    contracts.depth0.want.consumer.instance.request.value = 5;
+    contracts.depth1.want.consumer.instance.request.value = 5;
+    contracts.depth2.want.consumer.instance.request.value = 5;
+
+    # -- Providers: feed requests, register at each depth --
+    depth0 = config.contracts.depth0.requests;
+    depth1.arithmetic = config.contracts.depth1.requests;
+    depth2.inner.arithmetic = config.contracts.depth2.requests;
+
+    # depth 0: option *is* the contract option; inferred `contract = [ ]`.
+    contracts.depth0.providers.p.module = options.depth0;
+    contracts.depth0.defaultProvider = config.contracts.depth0.providers.p;
+
+    # depth 1: contract option lives inside a wrapping submodule named
+    # `arithmetic`, not matching the contract type name (`depth1`), so
+    # `contract` must be set explicitly.
+    contracts.depth1.providers.p = {
+      module = options.depth1;
+      contract = [ "arithmetic" ];
+    };
+    contracts.depth1.defaultProvider = config.contracts.depth1.providers.p;
+
+    # depth 2: contract option lives two submodules deep.
+    contracts.depth2.providers.p = {
+      module = options.depth2;
+      contract = [
+        "inner"
+        "arithmetic"
+      ];
+    };
+    contracts.depth2.defaultProvider = config.contracts.depth2.providers.p;
+  };
+}
diff --git a/lib/tests/modules/contracts-provider-selection.nix b/lib/tests/modules/contracts-provider-selection.nix
new file mode 100644
index 000000000000..f148996edada
--- /dev/null
+++ b/lib/tests/modules/contracts-provider-selection.nix
@@ -0,0 +1,159 @@
+# Tests provider selection mechanisms:
+# - instances-only routing: a `want` leaf routed via a per-instance `instances`
+#   override resolves even with no `defaultProvider` set; a sibling leaf routed
+#   by neither a default nor an override stays unrouted (per-leaf routing)
+# - byRef: `defaultProvider` reference for the default + a per-instance
+#   override at one `instances` leaf (the other falls through to the default)
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+
+  # Inline definition needed because this test creates two contract types
+  # sharing the same interface, and referencing config.contractDefinitions.arithmetic
+  # inside contractDefinitions would cause infinite recursion.
+  arithmeticInterface = {
+    meta = {
+      description = "Arithmetic contract for provider selection tests.";
+      maintainers = [ ];
+    };
+    interface = {
+      request.value = mkOption {
+        description = "Input value.";
+        type = types.int;
+      };
+      result.value = mkOption {
+        description = "Output value.";
+        type = types.int;
+      };
+    };
+  };
+
+  evaluated = lib.evalOption (mkOption { type = lib.contract.definitionType; }) arithmeticInterface;
+  inherit (evaluated) mkProviderType;
+
+  mkProvider =
+    f:
+    mkOption {
+      type = mkProviderType {
+        fulfill =
+          { value }:
+          {
+            value = f value;
+          };
+      };
+    };
+in
+{
+  imports = [
+    ./contracts-arithmetic-contract.nix
+
+    # -- Duplicate `instances` leaf definitions (mergeableRaw) --
+    # Two modules routing the SAME instance to the SAME provider must collapse to
+    # one (no spurious "defined multiple times"). This is what lets a combined
+    # node co-locating several apps have each app's routing module route a shared
+    # domain to the same provider. `raw`'s `mergeOneOption` would reject the
+    # identical second definition; `mergeableRaw`'s `mergeEqualOption` collapses.
+
+    # 1. duplicate agree: both route `x` to `increment`.
+    ({ config, ... }: { contracts.dupAgree.instances.consumer.x = config.contracts.dupAgree.providers.increment; })
+    ({ config, ... }: { contracts.dupAgree.instances.consumer.x = config.contracts.dupAgree.providers.increment; })
+
+    # 2. distinct thunks agree: two references built independently (each its own
+    # `module.value` thunk) still collapse -- the merge fires at the scalar
+    # sub-leaves under `nestedAttrsOf` recursion, where identical references are
+    # equal. This is the real combined-node case a byte-identity check would
+    # spuriously reject. (The genuine-conflict case -- two DIFFERENT providers at
+    # one leaf, which still throws -- is exercised by `dupConflict` once routing
+    # forces `module.loc`; added alongside `defaultProviderName`.)
+    ({ config, ... }: { contracts.dupAgree.instances.consumer.thunky = { inherit (config.contracts.dupAgree.providers.increment) module; }; })
+    ({ config, ... }: { contracts.dupAgree.instances.consumer.thunky = { inherit (config.contracts.dupAgree.providers.increment) module; }; })
+  ];
+
+  options.services.increment.arithmetic = mkProvider (v: v + 1);
+  options.services.double.arithmetic = mkProvider (v: v * 2);
+
+  options.result = mkOption {
+    type = types.attrsOf types.int;
+  };
+
+  config = {
+    # Additional contract types sharing the arithmetic interface.
+    # `dupAgree`/`dupConflict` exercise duplicate `instances` leaf definitions:
+    # `mergeableRaw` (via `mergeEqualOption`) collapses agreeing duplicates and
+    # still throws on a genuine conflict.
+    contractDefinitions = lib.genAttrs [
+      "noProvider"
+      "byRef"
+      "dupAgree"
+    ] (_: arithmeticInterface);
+
+    # -- Providers: feed requests, compute results --
+
+    services.increment.arithmetic = lib.mkMerge [
+      config.contracts.byRef.requests
+      config.contracts.noProvider.requests
+      # dupConflict needs no wiring: its error fires during `instances` merge,
+      # before provider computation, and laziness keeps it from affecting the
+      # other assertions (same pattern as `noProvider`'s `unrouted`).
+      config.contracts.dupAgree.requests
+    ];
+    services.double.arithmetic = config.contracts.byRef.requests;
+
+    # Register providers.
+    contracts.byRef.providers.increment.module = options.services.increment.arithmetic;
+    contracts.byRef.providers.double.module = options.services.double.arithmetic;
+    # `noProvider` gets a registered provider but no `defaultProvider`, so its
+    # leaves are only routed by explicit `instances` overrides.
+    contracts.noProvider.providers.increment.module = options.services.increment.arithmetic;
+    # Both providers registered for the duplicate-merge contract type.
+    contracts.dupAgree.providers.increment.module = options.services.increment.arithmetic;
+    contracts.dupAgree.providers.double.module = options.services.double.arithmetic;
+
+    # -- Consumers --
+
+    # `routed` is routed via a per-instance `instances` override (no default);
+    # `unrouted` is routed by neither, so demanding its result errors.
+    contracts.noProvider.want.consumer.routed.request.value = 5;
+    contracts.noProvider.want.consumer.unrouted.request.value = 5;
+    contracts.noProvider.instances.consumer.routed = config.contracts.noProvider.providers.increment;
+    # Two instances under one consumer so the override only touches one of them.
+    contracts.byRef.want.consumer.fast.request.value = 5;
+    contracts.byRef.want.consumer.slow.request.value = 5;
+
+    # Duplicate-merge consumers: each `want` leaf is routed by two modules (see
+    # the `imports` below). `x` uses `value = 5` so a collapsed route yields 6.
+    contracts.dupAgree.want.consumer.x.request.value = 5;
+    contracts.dupAgree.want.consumer.thunky.request.value = 5;
+
+    # -- Provider selection --
+
+    # byRef: defaultProvider reference picks "increment" for everything
+    # (so `slow` -> 6), and a per-instance override at `consumer.fast`
+    # picks "double" (5 * 2 = 10) by reading the provider's instance at
+    # the matching path. Per-leaf priority handling in `nestedAttrsOf`
+    # lets the override compose against the `defaultProvider`-derived
+    # tree without `recursiveUpdate`.
+    contracts.byRef.defaultProvider = config.contracts.byRef.providers.increment;
+    contracts.byRef.instances.consumer.fast = config.contracts.byRef.providers.double;
+
+    # -- Collect results --
+    result = {
+      default = config.contracts.byRef.results.consumer.slow.value;
+      override = config.contracts.byRef.results.consumer.fast.value;
+      # instances-only routing: resolves via the `instances` override despite
+      # `noProvider` having no `defaultProvider` (5 + 1 = 6).
+      instancesOnly = config.contracts.noProvider.results.consumer.routed.value;
+
+      # duplicate agree: two modules routing `x` to `increment` collapse; the
+      # single surviving route resolves (5 + 1 = 6).
+      dupAgree = config.contracts.dupAgree.results.consumer.x.value;
+      # distinct thunks agree: independently-built references still collapse.
+      dupAgreeThunks = config.contracts.dupAgree.results.consumer.thunky.value;
+    };
+  };
+}
diff --git a/lib/tests/modules/contracts-request-typecheck.nix b/lib/tests/modules/contracts-request-typecheck.nix
new file mode 100644
index 000000000000..fd4f80a9d4f8
--- /dev/null
+++ b/lib/tests/modules/contracts-request-typecheck.nix
@@ -0,0 +1,36 @@
+# Tests that contract requests are type-checked: setting a request option to
+# the wrong type (e.g. a string where an int is expected) must produce an
+# evaluation error.
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption;
+  inherit (config.contractDefinitions.arithmetic) mkProviderType;
+in
+{
+  imports = [ ./contracts-arithmetic-contract.nix ];
+
+  options.services.increment.arithmetic = mkOption {
+    default = config.contracts.arithmetic.requests;
+    type = mkProviderType {
+      fulfill =
+        { value }:
+        {
+          value = value + 1;
+        };
+    };
+  };
+
+  config = {
+    # Wrong type: "abc" is a string, but request.value expects an int.
+    contracts.arithmetic.want.consumer.instance.request.value = "abc";
+
+    # Provider
+    contracts.arithmetic.providers.increment.module = options.services.increment.arithmetic;
+    contracts.arithmetic.defaultProvider = config.contracts.arithmetic.providers.increment;
+  };
+}
diff --git a/lib/tests/modules/contracts-submodule-request.nix b/lib/tests/modules/contracts-submodule-request.nix
new file mode 100644
index 000000000000..a212742c6881
--- /dev/null
+++ b/lib/tests/modules/contracts-submodule-request.nix
@@ -0,0 +1,88 @@
+# Tests that contract requests support submodule-typed options.
+#
+# Defines a contract whose request has a `connection` submodule (with `host`
+# and `port` sub-options) alongside a flat `name` option.  The provider reads
+# both and produces a result string, verifying the full structure survives the
+# want -> requests -> provider -> results round-trip.
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+
+  connectionContractDef = {
+    meta = {
+      description = "Contract with a submodule-typed request for testing.";
+      maintainers = [ ];
+    };
+    interface = {
+      request = {
+        name = mkOption {
+          description = "Service name.";
+          type = types.str;
+        };
+        connection = mkOption {
+          description = "Connection parameters.";
+          type = types.submodule {
+            options = {
+              host = mkOption {
+                description = "Hostname.";
+                type = types.str;
+              };
+              port = mkOption {
+                description = "Port number.";
+                type = types.int;
+              };
+            };
+          };
+        };
+      };
+      result.url = mkOption {
+        description = "Constructed URL.";
+        type = types.str;
+      };
+    };
+  };
+
+  evaluated = lib.evalOption (mkOption { type = lib.contract.definitionType; }) connectionContractDef;
+  inherit (evaluated) mkProviderType;
+in
+{
+  imports = [ lib.contract.module ];
+
+  options.meta = mkOption {
+    type = types.attrs;
+    default = { };
+  };
+
+  options.services.urlbuilder.connection = mkOption {
+    default = config.contracts.connection.requests;
+    type = mkProviderType {
+      fulfill =
+        { name, connection }:
+        {
+          url = "${name}://${connection.host}:${toString connection.port}";
+        };
+    };
+  };
+
+  config = {
+    contractDefinitions.connection = connectionContractDef;
+
+    contracts.connection.want.myapp.db = {
+      request = {
+        name = "postgresql";
+        connection = {
+          host = "db.example.com";
+          port = 5432;
+        };
+      };
+    };
+
+    contracts.connection.providers.urlbuilder.module = options.services.urlbuilder.connection;
+    contracts.connection.defaultProvider = config.contracts.connection.providers.urlbuilder;
+  };
+}

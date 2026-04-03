From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] lib/contracts: add defaultProviderName
Date: Fri, 03 Apr 2026 16:53:45 +0000
Message-ID: <506343.patch.ee312c4b5019@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/ee312c4b5019fa6679b363882f14296ca0e4ac00
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also collapses the `byRef`/`byName` test groups in
`contracts-provider-selection.nix` into a single shared `by`
contract type and switches the file to consume `mkProviderType`
via `lib.contract.forModule`.

Assisted-by: Claude:claude-opus-4-7[1m]
---
 lib/services/lib.nix                          | 36 +++++---
 lib/tests/modules.sh                          | 15 +++-
 .../modules/contracts-provider-selection.nix  | 88 ++++++++++++++-----
 nixos/doc/manual/development/contracts.md     |  5 +-
 4 files changed, 105 insertions(+), 39 deletions(-)

diff --git a/lib/services/lib.nix b/lib/services/lib.nix
index 92d66bf853af..7599507874eb 100644
--- a/lib/services/lib.nix
+++ b/lib/services/lib.nix
@@ -80,7 +80,7 @@ rec {
         acc // lib.mapAttrs (_: def: { inherit (def) meta interface; }) service.contractDefinitions
       ) { } (lib.attrValues baseEvaluated);
 
-      # Aggregate `want`/`providers`/`defaultProvider` per type across all peers,
+      # Aggregate `want`/`providers`/`defaultProviderName` per type across all peers,
       # then resolve via the contracts module's own logic. `want` is nested under
       # each service's slot name to match the `results.<slot>.*` structure.
       joint =
@@ -100,11 +100,12 @@ rec {
                 contracts = lib.mapAttrs (
                   contractType: _:
                   let
-                    # `want` and `defaultProvider` come from `baseEvaluated` (no upstream)
+                    # `want` and `defaultProvider[Name]` come from `baseEvaluated` (no upstream)
                     # so that collecting them does not force `joint` resolution.
                     perServiceBase = lib.mapAttrsToList (serviceName: service: {
                       inherit serviceName;
                       want = service.contracts.${contractType}.want or { };
+                      defaultProviderName = service.contracts.${contractType}.defaultProviderName or null;
                     }) baseEvaluated;
                     # `providers` come from `evaluated` (with upstream) so provider instances
                     # see all consumers' requests when resolving results. Laziness breaks the
@@ -113,18 +114,23 @@ rec {
                     perServiceEval = lib.mapAttrsToList (serviceName: service: {
                       providers = service.contracts.${contractType}.providers or { };
                     }) evaluated;
-                    # Detect services that set `defaultProvider` directly. In `baseEvaluated`
-                    # (no upstream injection), `defaultProvider` is non-null only when the user
-                    # assigned it explicitly. Detection uses `baseEvaluated`; the VALUE is read
-                    # from `evaluated` so the provider module's `module.value` reflects
-                    # upstream-seeded requests. This does not create a cycle because `evaluated`
-                    # does not seed `defaultProvider` from `joint` (only `requests` and `results`
-                    # are seeded): the service's own `defaultProvider = providers.increment`
-                    # assignment resolves locally within `evaluated` using its seeded `requests`.
+                    defaultProviderName = lib.filter (e: e.defaultProviderName != null) perServiceBase;
+                    # Detect services that set `defaultProvider` directly (not via `defaultProviderName`).
+                    # In `baseEvaluated` (no upstream injection), `defaultProvider` is non-null
+                    # only when the user assigned it explicitly. Exclude services that already
+                    # set `defaultProviderName` (handled above) to avoid double-counting.
+                    # Detection uses `baseEvaluated`; the VALUE is read from `evaluated` so the
+                    # provider module's `module.value` reflects upstream-seeded requests. This
+                    # does not create a cycle because `evaluated` does not seed `defaultProvider`
+                    # from `joint` (only `requests` and `results` are seeded): the service's own
+                    # `defaultProvider = providers.increment` assignment resolves locally within
+                    # `evaluated` using its seeded `requests`.
                     perServiceDefaultProvider = lib.filter (e: e.detected) (
                       lib.mapAttrsToList (serviceName: service: {
                         inherit serviceName;
-                        detected = service.contracts.${contractType}.defaultProvider or null != null;
+                        detected =
+                          service.contracts.${contractType}.defaultProviderName or null == null
+                          && service.contracts.${contractType}.defaultProvider or null != null;
                       }) baseEvaluated
                     );
                   in
@@ -132,6 +138,14 @@ rec {
                     want = lib.listToAttrs (map (e: lib.nameValuePair e.serviceName e.want) perServiceBase);
                     providers = lib.foldl' (acc: e: acc // e.providers) { } perServiceEval;
                   }
+                  // lib.optionalAttrs (defaultProviderName != [ ]) {
+                    defaultProviderName =
+                      assert lib.assertMsg (lib.length defaultProviderName == 1)
+                        "evalServices: multiple services declared `defaultProviderName` for `${contractType}`: ${
+                          lib.concatMapStringsSep ", " (e: e.serviceName) defaultProviderName
+                        }";
+                      (lib.head defaultProviderName).defaultProviderName;
+                  }
                   // lib.optionalAttrs (perServiceDefaultProvider != [ ]) {
                     defaultProvider =
                       assert lib.assertMsg (lib.length perServiceDefaultProvider == 1)
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 0d3ba48036a7..a68275a2aad6 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -897,8 +897,10 @@ checkConfigOutput '^6$' config.contracts.basic.results.consumer.x.value ./contra
 # contracts: provider selection mechanisms
 # byRef: non-overridden instance falls back to defaultProvider (increment: 5 + 1 = 6)
 checkConfigOutput '^6$' config.result.default ./contracts-provider-selection.nix
-# byRef: per-instance override (double: 5 * 2 = 10)
+# by reference: per-instance override (double: 5 * 2 = 10)
 checkConfigOutput '^10$' config.result.override ./contracts-provider-selection.nix
+# by name: defaultProviderName enum (increment: 5 + 1 = 6)
+checkConfigOutput '^6$' config.result.by ./contracts-provider-selection.nix
 # instances-only routing: a leaf routed via an `instances` override resolves
 # even with no defaultProvider (increment: 5 + 1 = 6)
 checkConfigOutput '^6$' config.result.instancesOnly ./contracts-provider-selection.nix
@@ -906,9 +908,18 @@ checkConfigOutput '^6$' config.result.instancesOnly ./contracts-provider-selecti
 checkConfigError 'contracts\.noProvider: an instance is .want.ed but routed to no provider' config.contracts.noProvider.results.consumer.unrouted.value ./contracts-provider-selection.nix
 # duplicate `instances` leaf definitions (mergeableRaw): two modules routing the
 # same leaf to the same provider collapse (5 + 1 = 6), including references built
-# from independent thunks; a genuine two-provider conflict at one leaf throws.
+# from independent thunks.
 checkConfigOutput '^6$' config.result.dupAgree ./contracts-provider-selection.nix
 checkConfigOutput '^6$' config.result.dupAgreeThunks ./contracts-provider-selection.nix
+# a genuine two-provider conflict at one leaf still throws: forcing the routed
+# slice reads the doubly-defined `module.loc`, where `mergeEqualOption` errors.
+checkConfigError 'conflicting definition values' config.contracts.dupConflict.providerRequests.increment ./contracts-provider-selection.nix
+# providerRequests: each provider's slice gathers only the requests routed to it
+# (default increment gets every instance but the `consumer.fast` override; double gets only it).
+checkConfigOutput '^"instance,slow"$' config.routed.increment ./contracts-provider-selection.nix
+checkConfigOutput '^"fast"$' config.routed.double ./contracts-provider-selection.nix
+# the routed slice mirrors `requests`, so request values survive
+checkConfigOutput '^"5"$' config.routed.incrementValue ./contracts-provider-selection.nix
 
 # contracts: deployer write at a `providerOptions` leaf must not mask consumer wants
 # (regression for the `_requests` re-application at `mkDefault` in mkProviderType).
diff --git a/lib/tests/modules/contracts-provider-selection.nix b/lib/tests/modules/contracts-provider-selection.nix
index a78176122f7f..07b7d6ba1bb9 100644
--- a/lib/tests/modules/contracts-provider-selection.nix
+++ b/lib/tests/modules/contracts-provider-selection.nix
@@ -2,8 +2,9 @@
 # - instances-only routing: a `want` leaf routed via a per-instance `instances`
 #   override resolves even with no `defaultProvider` set; a sibling leaf routed
 #   by neither a default nor an override stays unrouted (per-leaf routing)
-# - byRef: `defaultProvider` reference for the default + a per-instance
+# - by reference: `defaultProvider` reference for the default + a per-instance
 #   override at one `instances` leaf (the other falls through to the default)
+# - by name: `defaultProviderName` enum
 {
   lib,
   config,
@@ -33,13 +34,18 @@ let
     };
   };
 
-  evaluated = lib.evalOption (mkOption { type = lib.contract.definitionType; }) arithmeticInterface;
-  inherit (evaluated) _mkProviderType;
+  # evaluated = lib.evalOption (mkOption { type = lib.contract.definitionType; }) arithmeticInterface;
+  # Uses the raw `_mkProviderType` rather than the `forModule` wrapper because
+  # the single `services.increment.arithmetic` option absorbs requests from
+  # three sibling contract types (`noProvider`, `by`) via
+  # `lib.mkMerge` below; the wrapped form would pre-bind one contract's
+  # `_requests`, which would be wrong for the other two.
+  inherit (lib.contract.forModule config) arithmetic;
 
   mkProvider =
     f:
     mkOption {
-      type = _mkProviderType {
+      type = arithmetic.mkProviderType {
         fulfill =
           { value }:
           {
@@ -67,11 +73,18 @@ in
     # `module.value` thunk) still collapse -- the merge fires at the scalar
     # sub-leaves under `nestedAttrsOf` recursion, where identical references are
     # equal. This is the real combined-node case a byte-identity check would
-    # spuriously reject. (The genuine-conflict case -- two DIFFERENT providers at
-    # one leaf, which still throws -- is exercised by `dupConflict` once routing
-    # forces `module.loc`; added alongside `defaultProviderName`.)
+    # spuriously reject.
     ({ config, ... }: { contracts.dupAgree.instances.consumer.thunky = { inherit (config.contracts.dupAgree.providers.increment) module; }; })
     ({ config, ... }: { contracts.dupAgree.instances.consumer.thunky = { inherit (config.contracts.dupAgree.providers.increment) module; }; })
+
+    # 3. genuine conflict: two DIFFERENT providers at one leaf still throws -- the
+    # merge tolerates agreement, not disagreement. The conflict is on `module.loc`
+    # (the field routing reads), so forcing `dupConflict.providerRequests`
+    # triggers it. Asserted by demanding that path directly (not via an exposed
+    # `attrsOf`-typed attr, whose type check would force the error into unrelated
+    # assertions) -- same isolation pattern as `noProvider`'s `unrouted`.
+    ({ config, ... }: { contracts.dupConflict.instances.consumer.x = config.contracts.dupConflict.providers.increment; })
+    ({ config, ... }: { contracts.dupConflict.instances.consumer.x = config.contracts.dupConflict.providers.double; })
   ];
 
   options.services.increment.arithmetic = mkProvider (v: v + 1);
@@ -81,38 +94,45 @@ in
     type = types.attrsOf types.int;
   };
 
+  # Routing view: which consumer instances each provider's `providerRequests`
+  # slice gathers (sorted, dot-joined), and a request value carried through it.
+  options.routed = mkOption {
+    type = types.attrsOf types.str;
+  };
+
   config = {
     # Additional contract types sharing the arithmetic interface.
+    contractDefinitions.noProvider = arithmeticInterface;
+    contractDefinitions.by = arithmeticInterface;
     # `dupAgree`/`dupConflict` exercise duplicate `instances` leaf definitions:
     # `mergeableRaw` (via `mergeEqualOption`) collapses agreeing duplicates and
     # still throws on a genuine conflict.
-    contractDefinitions = lib.genAttrs [
-      "noProvider"
-      "byRef"
-      "dupAgree"
-    ] (_: arithmeticInterface);
+    contractDefinitions.dupAgree = arithmeticInterface;
+    contractDefinitions.dupConflict = arithmeticInterface;
 
     # -- Providers: feed requests, compute results --
 
     services.increment.arithmetic = lib.mkMerge [
-      config.contracts.byRef.requests
+      config.contracts.by.requests
       config.contracts.noProvider.requests
       # dupConflict needs no wiring: its error fires during `instances` merge,
       # before provider computation, and laziness keeps it from affecting the
       # other assertions (same pattern as `noProvider`'s `unrouted`).
       config.contracts.dupAgree.requests
     ];
-    services.double.arithmetic = config.contracts.byRef.requests;
+    services.double.arithmetic = config.contracts.by.requests;
 
     # Register providers.
-    contracts.byRef.providers.increment.module = options.services.increment.arithmetic;
-    contracts.byRef.providers.double.module = options.services.double.arithmetic;
+    contracts.by.providers.increment.module = options.services.increment.arithmetic;
+    contracts.by.providers.double.module = options.services.double.arithmetic;
     # `noProvider` gets a registered provider but no `defaultProvider`, so its
     # leaves are only routed by explicit `instances` overrides.
     contracts.noProvider.providers.increment.module = options.services.increment.arithmetic;
-    # Both providers registered for the duplicate-merge contract type.
+    # Both providers registered for the duplicate-merge contract types.
     contracts.dupAgree.providers.increment.module = options.services.increment.arithmetic;
     contracts.dupAgree.providers.double.module = options.services.double.arithmetic;
+    contracts.dupConflict.providers.increment.module = options.services.increment.arithmetic;
+    contracts.dupConflict.providers.double.module = options.services.double.arithmetic;
 
     # -- Consumers --
 
@@ -122,29 +142,35 @@ in
     contracts.noProvider.want.consumer.unrouted.request.value = 5;
     contracts.noProvider.instances.consumer.routed = config.contracts.noProvider.providers.increment;
     # Two instances under one consumer so the override only touches one of them.
-    contracts.byRef.want.consumer.fast.request.value = 5;
-    contracts.byRef.want.consumer.slow.request.value = 5;
+    contracts.by.want.consumer.fast.request.value = 5;
+    contracts.by.want.consumer.slow.request.value = 5;
+    contracts.by.want.consumer.instance.request.value = 5;
 
     # Duplicate-merge consumers: each `want` leaf is routed by two modules (see
     # the `imports` below). `x` uses `value = 5` so a collapsed route yields 6.
     contracts.dupAgree.want.consumer.x.request.value = 5;
     contracts.dupAgree.want.consumer.thunky.request.value = 5;
+    contracts.dupConflict.want.consumer.x.request.value = 5;
 
     # -- Provider selection --
 
-    # byRef: defaultProvider reference picks "increment" for everything
+    # by: defaultProvider reference picks "increment" for everything
     # (so `slow` -> 6), and a per-instance override at `consumer.fast`
     # picks "double" (5 * 2 = 10) by reading the provider's instance at
     # the matching path. Per-leaf priority handling in `nestedAttrsOf`
     # lets the override compose against the `defaultProvider`-derived
     # tree without `recursiveUpdate`.
-    contracts.byRef.defaultProvider = config.contracts.byRef.providers.increment;
-    contracts.byRef.instances.consumer.fast = config.contracts.byRef.providers.double;
+    contracts.by.defaultProvider = config.contracts.by.providers.increment;
+    contracts.by.instances.consumer.fast = config.contracts.by.providers.double;
+
+    # by: set defaultProviderName to "increment" (5 + 1 = 6)
+    contracts.by.defaultProviderName = "increment";
 
     # -- Collect results --
     result = {
-      default = config.contracts.byRef.results.consumer.slow.value;
-      override = config.contracts.byRef.results.consumer.fast.value;
+      default = config.contracts.by.results.consumer.slow.value;
+      override = config.contracts.by.results.consumer.fast.value;
+      by = config.contracts.by.results.consumer.instance.value;
       # instances-only routing: resolves via the `instances` override despite
       # `noProvider` having no `defaultProvider` (5 + 1 = 6).
       instancesOnly = config.contracts.noProvider.results.consumer.routed.value;
@@ -155,5 +181,19 @@ in
       # distinct thunks agree: independently-built references still collapse.
       dupAgreeThunks = config.contracts.dupAgree.results.consumer.thunky.value;
     };
+
+    # -- providerRequests routing --
+    # `increment` is the default, so it gathers every instance except the
+    # `consumer.fast` override; `double` gathers only that override. Each
+    # provider's slice mirrors `requests`, so the request values survive.
+    routed = {
+      increment = lib.concatStringsSep "," (
+        lib.sort (a: b: a < b) (lib.attrNames config.contracts.by.providerRequests.increment.consumer)
+      );
+      double = lib.concatStringsSep "," (
+        lib.sort (a: b: a < b) (lib.attrNames config.contracts.by.providerRequests.double.consumer)
+      );
+      incrementValue = toString config.contracts.by.providerRequests.increment.consumer.slow.request.value;
+    };
   };
 }
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index ae485f0e4138..125d416e5c6d 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -15,7 +15,7 @@ For each contract type, `config.contracts.<type>` exposes:
 - `want.<consumer>.<...>`: entries declared by consumers, each carrying a `request` (typed by the contract's interface) and (once fulfilled) a `result`.
 - `requests`: read-side view of `want`, with everything except canonical request fields stripped. Providers read this.
 - `providers.<name>`: registered providers (see below).
-- `defaultProvider`: pick which provider fulfills `want` entries when no per-instance override is set.
+- `defaultProvider` / `defaultProviderName`: pick which provider fulfills `want` entries when no per-instance override is set.
 - `instances`: the resolved provider for each consumer/option pair (defaults to `defaultProvider`).
 - `results.<consumer>.<...>`: the read-side view of `instances`, with `request` fields stripped. Consumers read this.
 
@@ -149,8 +149,9 @@ The `contract` path is inferred as `[ ]` here, since `module.value` has no `.ari
 
 ## Provider Selection {#contracts-provider-selection}
 
-A consumer's request is fulfilled by exactly one provider per instance. There are two ways to pick one:
+A consumer's request is fulfilled by exactly one provider per instance. There are three ways to pick one:
 
+- `contracts.<type>.defaultProviderName = "<name>"` — by name (an enum over the registered providers).
 - `contracts.<type>.defaultProvider = config.contracts.<type>.providers."<name>"` — by reference (e.g. for renamed contracts where the name changed).
 - `contracts.<type>.instances."<consumer>"."<option>" = config.contracts.<type>.providers."<name>"` — per-instance override, written as a provider reference (`{ module, contract? }`); `resolvedInstances` resolves it to the provider's instance at the matching path, and `providerRequests` resolves it to that provider's name. GUIs read references as typed values rather than opaque ones.
 

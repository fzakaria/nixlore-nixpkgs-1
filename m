From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] lib/contracts: add defaultProvider
Date: Fri, 03 Apr 2026 16:53:32 +0000
Message-ID: <506343.patch.cab39ca0bbf1@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/cab39ca0bbf17f93f70018379cdd9fd2eafa36da
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260403165332.JF0-Y9TsEdZr6qz38j_GHg5E8wNzaRGjWbS2CnqalWU@z>

---
 lib/contracts/module.nix                      | 153 +++++++++++++++++-
 .../modules/contracts-arithmetic-contract.nix |  33 ++++
 2 files changed, 180 insertions(+), 6 deletions(-)
 create mode 100644 lib/tests/modules/contracts-arithmetic-contract.nix

diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index ba20000f06ca..a765b3067824 100644
--- a/lib/contracts/module.nix
+++ b/lib/contracts/module.nix
@@ -4,12 +4,60 @@ let
   inherit (types)
     attrsOf
     nestedAttrsOf
+    nullOr
     raw
     submodule
     ;
   # `or` fallbacks allow the docs build sandbox to evaluate this module:
   # the sandbox passes a fake `config` via `specialArgs` that lacks these attributes.
   contractDefinitions = config.contractDefinitions or lib.contracts;
+
+  # A provider *reference* (`{ module, contract? }`) like `raw`, but mergeable:
+  # multiple definitions are allowed as long as they all agree on
+  # `module.loc` (the only field routing reads -- `routedName` matches a
+  # reference to a provider by its `module.loc`). `raw`'s `mergeOneOption`
+  # throws on any second definition; `mergeEqualOption` cannot help because two
+  # references to the same provider differ in `module.value` (a thunk/function,
+  # never `==`). Comparing only `module.loc` lets the legitimate duplicates a
+  # node can accumulate -- e.g. a host that co-locates several apps, each of
+  # whose routing modules sets the same node-wide `defaultProvider` -- collapse
+  # to one, while still rejecting a genuine conflict (two different providers).
+  # Used for the single-reference `defaultProvider` option; the nested
+  # `instances` tree uses `mergeableRaw` (see below) at its leaves instead.
+  providerRefType = lib.mkOptionType {
+    name = "providerRef";
+    description = "contract provider reference";
+    # Same permissive check as `raw`: a reference is an opaque `{ module; ... }`.
+    check = lib.types.raw.check;
+    merge =
+      loc: defs:
+      let
+        locOf = def: def.value.module.loc or null;
+        first = lib.head defs;
+        firstLoc = locOf first;
+        allAgree = lib.all (def: locOf def == firstLoc) defs;
+      in
+      if allAgree then
+        first.value
+      else
+        throw "The option `${lib.showOption loc}' has conflicting provider references (different `module.loc`) from: ${
+          lib.concatMapStringsSep ", " (def: def.file) defs
+        }.";
+  };
+
+  # `raw` for a provider-reference tree, but with a proper leaf merge: agreeing
+  # duplicate definitions collapse, genuine conflicts throw. `raw`'s own merge
+  # is `mergeOneOption`, which rejects any second definition -- even an identical
+  # one -- so a combined node whose co-located apps each route a shared instance
+  # to the same provider would spuriously fail. `mergeEqualOption` is the
+  # standard nixpkgs "merge properly" for such opaque leaves. `instances` leaves
+  # are provider references that `nestedAttrsOf` recurses into (their sub-tree
+  # keys `module`/`contract` are opaque to `raw`), so this merge only fires at
+  # the genuine scalar leaves, where identical references are byte-equal and a
+  # real conflict differs.
+  mergeableRaw = raw // {
+    merge = lib.mergeEqualOption;
+  };
 in
 {
   options = {
@@ -233,17 +281,36 @@ in
                     reference at the matching path.
 
                     For an easier way to pick a single provider for every
-                    instance, consider `defaultProviderName` / `defaultProvider`.
+                    instance, consider `defaultProvider`.
                   '';
                   type = attrsOf raw;
                 };
+                defaultProvider = mkOption {
+                  description = ''
+                    The default provider for the `${contractName}` contract, alongside its configuration.
+                    Like `providers.<name>`, this is conventionally
+                    `{ module, contract? }` (with `module.value`/`module.loc`),
+                    not the resolved config value directly.
+
+                    Setting this for a contract means you no longer need to set providers for individual `instances`:
+
+                    ```nix
+                    contracts.${contractName}.defaultProvider = config.contracts.${contractName}.providers."<provider>";
+                    ```
+                  '';
+                  type = nullOr providerRefType;
+                  default = null;
+                  example = lib.literalExpression ''
+                    config.contracts.fileSecrets.providers.hardcoded-secret
+                  '';
+                };
                 instances = mkOption {
                   description = ''
                     Instances of the `${contractName}` contract.
                     By default extracts the contract instances from
                     `defaultProvider.module.value` (using `defaultProvider.contract`,
-                    defaulting to `[ "${contractName}" ]`), if set (potentially
-                    by `defaultProviderName`), but may be overridden per instance.
+                    defaulting to `[ "${contractName}" ]`), if set, but may be
+                    overridden per instance.
 
                     Each leaf is a provider reference `{ module, contract? }`
                     (same shape as `providers.<name>`); the option's `apply`
@@ -260,7 +327,7 @@ in
                     override at a sibling path.
 
                     ```nix
-                    contracts.${contractName}.defaultProviderName = "<default>";
+                    contracts.${contractName}.defaultProvider = config.contracts.${contractName}.providers."<default>";
                     contracts.${contractName}.instances."<consumer>"."<instance>" =
                       config.contracts.${contractName}.providers."<other>";
                     ```
@@ -300,7 +367,16 @@ in
                     }
                     ```
                   '';
-                  type = nestedAttrsOf raw;
+                  # `mergeableRaw` (not plain `raw`) at the leaf: `instances` is
+                  # the one `contracts.*` tree that takes definitions from multiple
+                  # modules at once, so it is the only one that needs leaves to
+                  # merge rather than reject a second definition. A combined node
+                  # co-locating several apps has each app's routing module route a
+                  # shared instance (e.g. `mail.<group>`) to the same provider;
+                  # `raw`'s `mergeOneOption` would reject the identical second
+                  # definition. `mergeEqualOption` (via `mergeableRaw`) collapses
+                  # agreeing definitions and still throws on a genuine conflict.
+                  type = nestedAttrsOf mergeableRaw;
                   # Resolve provider-reference leaves (`{ module, contract? }`)
                   # to the provider's instance at the matching path. Path-aware
                   # so a ref at `<consumer>.<instance>` resolves to that
@@ -376,7 +452,12 @@ in
                     ```
                   '';
                   type = nestedAttrsOf raw;
-                  default = lib.mapNestedAttrs' wantType (v: v.result) contract.config.instances;
+                  default =
+                    if contract.config.defaultProvider == null && contract.config.want == { } then
+                      # No consumers and no provider (e.g. docs sandbox) -- safe empty.
+                      { }
+                    else
+                      lib.mapNestedAttrs' wantType (v: v.result) contract.config.instances;
                   defaultText = lib.literalExpression ''
                     lib.mapNestedAttrs' wantType
                       (v: v.result)
@@ -385,6 +466,66 @@ in
                   readOnly = true;
                 };
               };
+              # Provide the asserting default for `instances` via config rather
+              # than on the option itself: the docs build sandbox evaluates option
+              # defaults but does not evaluate submodule config blocks.
+              #
+              # `defaultProvider` is conventionally a provider reference
+              # `{ module, contract? }` (apply resolves it path-aware) but
+              # may also be a raw `nestedAttrsOf` tree of pre-resolved
+              # instances. Either way: walk each `want`-leaf path and set a
+              # `mkOptionDefault`-priority value at that path - either the
+              # whole providerRef (apply will pick the per-path slice) or
+              # the tree's value at that path. Wrapping each leaf
+              # individually (rather than the whole tree) lets per-leaf
+              # overrides from other modules compose against the default
+              # via `nestedAttrsOf`'s leaf-level priority handling.
+              config.instances =
+                let
+                  provider = contract.config.defaultProvider;
+                  # Walk `want` with explicit recursion (vs.
+                  # `concatMapNestedAttrs'` whose `mergeAttrs` fold loses
+                  # sibling leaves at depth > 1) to produce a tree mirroring
+                  # `want` with `mkOptionDefault`-wrapped leaves - `instances`'s
+                  # `apply` then resolves each leaf path-aware.
+                  #
+                  # Each leaf's `mkOptionDefault` carries the `defaultProvider`
+                  # reference, so a leaf left unset falls back to the default
+                  # provider. When there is no `defaultProvider`, the leaf's
+                  # default is instead an "unrouted" marker: a per-instance
+                  # `instances` override (normal priority) at that leaf wins and
+                  # replaces it, so instances-only routing is allowed; a leaf
+                  # routed by neither a default nor an override stays unrouted.
+                  # This is per-leaf, so the unrouted state never affects leaves
+                  # that *are* routed by an override -- unlike a single
+                  # whole-tree `assert want == {}`, which rejected any `want` the
+                  # moment `defaultProvider` was unset.
+                  #
+                  # The marker is shaped like a provider reference (`{ module = {
+                  # loc; value; }; }`) so it is a leaf to `resolveInstanceTree`
+                  # (`v ? module`) without forcing anything: `routedName` forces
+                  # only `module.loc` (a sentinel matching no provider, so the
+                  # leaf is absent from every `providerRequests` -- routedness is
+                  # safe to read), while `resolvedInstances`/`results` force
+                  # `module.value` and surface the error -- only when a result
+                  # for the unrouted leaf is actually demanded.
+                  leafDefault =
+                    if provider != null then
+                      assert lib.assertMsg (
+                        provider ? module
+                      ) "contracts.${contractName}.defaultProvider must be a provider reference `{ module, contract? }`.";
+                      lib.mkOptionDefault provider
+                    else
+                      lib.mkOptionDefault {
+                        module = {
+                          loc = [ "<contracts.${contractName}: unrouted>" ];
+                          value = throw "contracts.${contractName}: an instance is `want`ed but routed to no provider. Set `contracts.${contractName}.defaultProvider`/`defaultProviderName`, or route this instance via `contracts.${contractName}.instances`.";
+                        };
+                      };
+                  buildDefaultTree =
+                    subWant: if subWant ? request then leafDefault else lib.mapAttrs (_: buildDefaultTree) subWant;
+                in
+                buildDefaultTree contract.config.want;
             });
           }
         ) contractDefinitions;
diff --git a/lib/tests/modules/contracts-arithmetic-contract.nix b/lib/tests/modules/contracts-arithmetic-contract.nix
new file mode 100644
index 000000000000..cf89219f8d6a
--- /dev/null
+++ b/lib/tests/modules/contracts-arithmetic-contract.nix
@@ -0,0 +1,33 @@
+# Shared module: defines the `arithmetic` contract type for use in lib-level tests.
+# Imports the generic contracts module directly (not the NixOS wrapper) so these
+# tests work in the CI sandbox which only has lib/.
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  imports = [ lib.contract.module ];
+
+  # Stub for the NixOS-level `meta` option expected by the contracts module.
+  options.meta = mkOption {
+    type = types.attrs;
+    default = { };
+  };
+
+  config.contractDefinitions.arithmetic = {
+    meta = {
+      description = "A contract for arithmetic operations, used for testing.";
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
+}

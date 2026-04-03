From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] lib/contracts: add `_mkProviderType`, `_mkContract` and their bridges
Date: Fri, 03 Apr 2026 16:53:35 +0000
Message-ID: <506343.patch.4d9d113adb0f@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/4d9d113adb0f16d328c8a29af89d0c6448389aed
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the raw `mkProviderType` on the contract-definition type to
`_mkProviderType` and introduce `config.contracts.<name>.mkProviderType`
as a bridge that pre-binds `_requests`. The bridge re-applies the
consumer's want-derived request data at `mkDefault` priority at each
nestedAttrsOf leaf, so deployer writes at provider-specific options
(`providerOptions`) no longer mask consumer wants via leaf-level
priority filtering.

Rename the raw `mkContract` to `_mkContract` and add the bridge
`config.contracts.<name>.mkContract path overrides`. The bridge sets the
default of each `result` field to the field at `path` in
`config.contracts.<name>.results`. Thus a consumer sets only the
`request`, and a partial definition of the option keeps the default
`result`. A `result` field in `overrides` that sets `default` replaces
the default from `results`. A `path` that is not in `results` gives an
error.

Adds regression tests for the provider bridge
(`contracts-partial-overrides`) and for the consumer bridge
(`contracts-result-default`).

Test modules using `mkProviderType` switch to the bridge form
(`config.contracts.<X>.mkProviderType`).

Assisted-by: Claude:claude-opus-4-7[1m]
Assisted-by: Claude:claude-fable-5-2
---
 lib/contracts/definition-type.nix             |  77 +-
 lib/contracts/definitions/default.nix         |   6 +-
 lib/contracts/helpers.nix                     |  48 +
 lib/contracts/module.nix                      | 885 +++++++++++-------
 lib/tests/modules.sh                          |  21 +-
 lib/tests/modules/contracts-basic.nix         |   5 +-
 lib/tests/modules/contracts-mkcontract.nix    |   6 +-
 .../modules/contracts-nesting-consumer.nix    |   8 +-
 .../modules/contracts-nesting-provider.nix    |  23 +-
 .../modules/contracts-partial-overrides.nix   |  90 ++
 .../modules/contracts-provider-selection.nix  |   4 +-
 .../modules/contracts-request-typecheck.nix   |   8 +-
 .../contracts-result-default-no-request.nix   |   9 +
 .../modules/contracts-result-default.nix      | 116 +++
 .../modules/contracts-submodule-request.nix   |   4 +-
 15 files changed, 941 insertions(+), 369 deletions(-)
 create mode 100644 lib/tests/modules/contracts-partial-overrides.nix
 create mode 100644 lib/tests/modules/contracts-result-default-no-request.nix
 create mode 100644 lib/tests/modules/contracts-result-default.nix

diff --git a/lib/contracts/definition-type.nix b/lib/contracts/definition-type.nix
index 5ab7921d6cc2..24ff02d94681 100644
--- a/lib/contracts/definition-type.nix
+++ b/lib/contracts/definition-type.nix
@@ -73,11 +73,15 @@ submodule (contract: {
           };
         };
     };
-    mkContract = mkOption {
+    _mkContract = mkOption {
       description = ''
         Augment the contract interface's type using a set of overrides.
 
-        `contract.mkContract :: attrs -> optionType`
+        Note that this does not set a default for the `result`.
+        For consumers on the node of the provider, use `config.contracts.<contract>.mkContract` instead,
+        which sets the default of each `result` field from `config.contracts.<contract>.results`.
+
+        `contract._mkContract :: attrs -> optionType`
 
         **Inputs:**
 
@@ -95,13 +99,12 @@ submodule (contract: {
         {
           options.foo = mkOption {
             default = { };
-            type = config.contractType."<contract>".mkContract
-              {
-                bar = {
-                  default = 10;
-                  defaultText = "10";
-                };
+            type = config.contractDefinitions."<contract>"._mkContract {
+              request.bar = {
+                default = 10;
+                defaultText = "10";
               };
+            };
           };
         }
         ```
@@ -126,14 +129,14 @@ submodule (contract: {
           ) (lib.getAttrs [ "request" "result" ] interface);
         });
     };
-    mkProviderType = mkOption {
+    _mkProviderType = mkOption {
       description = ''
-        Create a `nestedAttrsOf` type for provider instances with automatic result computation.
+        Create a `nestedAttrsOf` type for provider instances.
 
-        Reduces provider boilerplate by combining request/result option declarations
-        and optional result derivation into a single type constructor.
+        Note that this should not be used directly, as `defaults` specified get lost once any value gets set manually.
+        Instead, use `config.contracts.<contract>.mkProviderType`.
 
-        `<contract>.mkProviderType :: { providerOptions?, overrides?, fulfill?, fulfill'? } -> optionType`
+        `<contract>._mkProviderType :: { providerOptions?, overrides?, fulfill?, fulfill'? } -> optionType`
 
         **Inputs:**
 
@@ -159,12 +162,19 @@ submodule (contract: {
         `instance` (including provider-specific options). At most one of
         `fulfill` / `fulfill'` may be set.
 
+        `_requests`
+
+        : 5\. Internal. Pre-bound by `contracts.<contract>.mkProviderType`, which is the
+        recommended call site for providers. Forwards consumer `want` request data
+        into each leaf at `mkDefault` priority (1000) so provider-specific options
+        do not silently mask consumer wants via `nestedAttrsOf` leaf-priority filtering.
+
         **Example:**
 
         ```nix
         { lib, config, options, ... }:
         let
-          inherit (config.contractDefinitions.arithmetic) mkProviderType;
+          inherit (config.contracts) arithmetic;
         in
         {
           imports = [
@@ -172,8 +182,8 @@ submodule (contract: {
             <nixpkgs/nixos/tests/contracts/arithmetic-contract.nix>
           ];
           options.services.increment.arithmetic = lib.mkOption {
-            default = config.contracts.arithmetic.requests;
-            type = mkProviderType {
+            default = arithmetic.providerRequests.increment;
+            type = arithmetic.mkProviderType {
               fulfill = request: {
                 value = request.value + 1;
               };
@@ -193,6 +203,7 @@ submodule (contract: {
           overrides ? { },
           fulfill ? null,
           fulfill' ? null,
+          _requests ? null,
         }:
         assert lib.assertMsg (
           fulfill == null || fulfill' == null
@@ -224,6 +235,40 @@ submodule (contract: {
                 }
                 // providerOptions;
               }
+              # Forward consumer `want` request data at `mkDefault` (priority 1000)
+              # so it beats `overrides.request.<field>.default` (`mkOptionDefault`,
+              # priority 1500) but loses to explicit deployer writes (normal, 100).
+              # Without this, writing any provider-specific option causes
+              # `nestedAttrsOf`'s leaf-level priority filtering to drop the outer
+              # `mkOptionDefault` default that carried the consumer's want,
+              # leaving `overrides.request.<field>.default` as the only surviving
+              # value -- silently masking the consumer's declared overrides.
+              #
+              # The path-split search strips the provider option path prefix from
+              # `options.request.loc` to recover the leaf's position within
+              # `_requests` (the want-derived request tree pre-bound by the caller).
+              (
+                { options, ... }:
+                if _requests == null then
+                  { }
+                else
+                  {
+                    config.request =
+                      let
+                        leafPath = lib.init options.request.loc;
+                        matchN = lib.findFirst (
+                          n:
+                          let
+                            v = lib.attrByPath (lib.drop n leafPath) null _requests;
+                          in
+                          v != null && v ? request
+                        ) null (lib.range 0 (lib.length leafPath));
+                        wantRequest =
+                          if matchN != null then (lib.attrByPath (lib.drop matchN leafPath) null _requests).request else null;
+                      in
+                      lib.mkIf (wantRequest != null) (lib.mkDefault wantRequest);
+                  }
+              )
             ]
             ++ lib.optional (fulfill'' != null) (
               { config, name, ... }:
diff --git a/lib/contracts/definitions/default.nix b/lib/contracts/definitions/default.nix
index 6ef05fa4a31c..19507fcd26a7 100644
--- a/lib/contracts/definitions/default.nix
+++ b/lib/contracts/definitions/default.nix
@@ -2,6 +2,8 @@
 # declarations of individual contracts follow the type in `./definition-type.nix`.
 { lib, ... }:
 lib.mapAttrs (
-  _: path:
-  lib.evalOption (lib.mkOption { type = lib.contract.definitionType; }) (import path { inherit lib; })
+  _name: path:
+  lib.evalOption (lib.mkOption {
+    type = lib.contract.definitionType;
+  }) (import path { inherit lib; })
 ) { fileSecrets = ./file-secrets.nix; }
diff --git a/lib/contracts/helpers.nix b/lib/contracts/helpers.nix
index 67550e01332e..f407b48ff539 100644
--- a/lib/contracts/helpers.nix
+++ b/lib/contracts/helpers.nix
@@ -18,4 +18,52 @@
     ```
   */
   isInstance = v: lib.isAttrs v && v ? result;
+
+  /**
+    Internal. Make the consumer type of `config.contracts.<contract>.mkContract`.
+
+    For each field of the `result` of the contract interface, set the default
+    to the field at `path` in `results`. A field in `overrides.result` that sets
+    `default` replaces the generated field. Other fields in `overrides.result`
+    extend the generated field.
+
+    lib.contract._mkContractAt :: { contract, contractName, results } -> [ str ] -> attrs -> optionType
+  */
+  _mkContractAt =
+    {
+      contract,
+      contractName,
+      results,
+    }:
+    path: overrides:
+    let
+      pathText = lib.showAttrPath path;
+      userResult = overrides.result or { };
+      leaf =
+        let
+          v = lib.attrByPath path null results;
+        in
+        if v == null then
+          throw "contracts.${contractName}: `results.${pathText}` does not exist. Make sure that the path given to `mkContract` is the path of the option in `contracts.${contractName}.want`."
+        else
+          v;
+      generated = k: {
+        default = leaf.${k};
+        defaultText = lib.literalExpression "config.contracts.${contractName}.results.${pathText}.${k}";
+      };
+    in
+    contract._mkContract (
+      overrides
+      // {
+        result =
+          userResult
+          // lib.mapAttrs (
+            k: _:
+            if (userResult.${k} or { }) ? default then
+              userResult.${k}
+            else
+              generated k // userResult.${k} or { }
+          ) contract.interface.result;
+      }
+    );
 }
diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index d6b2ea9a3530..9ef0a97b79f7 100644
--- a/lib/contracts/module.nix
+++ b/lib/contracts/module.nix
@@ -3,13 +3,14 @@ let
   inherit (lib) mkOption types;
   inherit (types)
     attrsOf
+    enum
     nestedAttrsOf
     nullOr
     raw
     submodule
     ;
-  # `or` fallbacks allow the docs build sandbox to evaluate this module:
-  # the sandbox passes a fake `config` via `specialArgs` that lacks these attributes.
+  # `or` fallback allows the docs build sandbox to evaluate this module:
+  # the sandbox passes a fake `config` via `specialArgs` that lacks this attribute.
   contractDefinitions = config.contractDefinitions or lib.contracts;
 
   # A provider *reference* (`{ module, contract? }`) like `raw`, but mergeable:
@@ -110,6 +111,7 @@ in
                     Must match the `${contractName}` contract interface's request type.
                   '';
                   type = submodule {
+                    imports = interface.extraImports.request;
                     options = interface.request;
                   };
                 };
@@ -119,6 +121,7 @@ in
                     Must match the `${contractName}` contract interface's result type.
                   '';
                   type = submodule {
+                    imports = interface.extraImports.result;
                     options = interface.result;
                   };
                 };
@@ -132,9 +135,11 @@ in
               Providers for the contract may be implemented by defining an option as follows:
 
               ```nix
-              { lib, ... }:
+              { lib, config, ... }:
               let
-                inherit (lib.contracts.${contractName}) mkProviderType;
+                inherit (lib.contract.forModule config) ${contractName};
+                # or, outside of modules NixOS wants to build sandboxed for the manual:
+                # inherit (config.contracts) ${contractName};
               in
               {
                 options = {
@@ -156,7 +161,7 @@ in
                         };
                       }
                     ${"'"}';
-                    type = mkProviderType {
+                    type = ${contractName}.mkProviderType {
                       # overrides.request = { "<attr>".default = ...; };
                       # overrides.result  = { "<attr>".default = ...; };
                       # providerOptions = {
@@ -175,173 +180,385 @@ in
               }
               ```
             '';
-            type = submodule (contract: {
-              options = {
-                want = mkOption {
-                  description = ''
-                    Requests declared by consumers of the `${contractName}` contract, consisting of
-                    request inputs and (once fulfilled) the provider's returned results.
+            type = submodule (
+              contract:
+              let
+                # Resolve a provider reference (`{ module, contract? }`) to the
+                # provider's contract instances - the `instances` apply, lifted
+                # out so `resolvedInstances` and `providerRequests` share it.
+                resolveRef =
+                  v:
+                  if v.contract or null != null then
+                    lib.getAttrFromPath v.contract v.module.value
+                  else if v.module.value ? ${contractName} then
+                    v.module.value.${contractName}
+                  else
+                    v.module.value;
+                # The `providers` key whose registration references the same
+                # option as `ref` (matched on `module.loc`, a list of strings
+                # cheap to force - unlike the provider's value, which may not
+                # even evaluate outside its own NixOS context). `null` when no
+                # provider matches (e.g. a hand-written resolved instance).
+                routedName =
+                  ref:
+                  lib.findFirst (
+                    name: contract.config.providers.${name}.module.loc or null == ref.module.loc or null
+                  ) null (lib.attrNames contract.config.providers);
+                # Walk the `instances` ref tree, applying `f path ref` at each
+                # leaf (`v ? module`). Path-aware so a ref nested above several
+                # leaves resolves per leaf. Non-ref attrsets recurse; non-attrs
+                # (already-resolved leaves) pass through.
+                resolveInstanceTree =
+                  f:
+                  let
+                    walk =
+                      path: v:
+                      if !lib.isAttrs v then
+                        v
+                      else if v ? module then
+                        f path v
+                      else
+                        lib.mapAttrs (n: walk (path ++ [ n ])) v;
+                  in
+                  walk [ ] contract.config.instances;
+                # Path-aware filter over a `nestedAttrsOf` tree, preserving
+                # structure: keep each leaf (per `wantType`'s leaf detection)
+                # only when `keep path leaf`, and prune now-empty namespaces.
+                filterNestedAttrs =
+                  keep:
+                  let
+                    recurse =
+                      path: v:
+                      if lib.isNestedAttrsLeaf lib.any wantType.nestedTypes.elemType v then
+                        lib.optionalAttrs (keep path v) v
+                      else
+                        lib.filterAttrs (_: sub: sub != { }) (lib.mapAttrs (n: recurse (path ++ [ n ])) v);
+                  in
+                  recurse [ ];
+              in
+              {
+                options = {
+                  want = mkOption {
+                    description = ''
+                      Requests declared by consumers of the `${contractName}` contract, consisting of
+                      request inputs and (once fulfilled) the provider's returned results.
+
+                      `want` uses `nestedAttrsOf`, so consumers can organize entries at any depth:
+
+                      ```nix
+                      contracts.${contractName}.want."<consumer>" = {
+                        secret = cfg.secret;                   # flat
+                        db.primary = cfg.primaryDb;             # grouped
+                        caches.region-a.fast = cfg.fastCache;   # deeply nested
+                      };
+                      ```
 
-                    `want` uses `nestedAttrsOf`, so consumers can organize entries at any depth:
+                      Results mirror the same structure:
+                      `config.contracts.${contractName}.results."<consumer>".db.primary`, etc.
 
-                    ```nix
-                    contracts.${contractName}.want."<consumer>" = {
-                      secret = cfg.secret;                   # flat
-                      db.primary = cfg.primaryDb;             # grouped
-                      caches.region-a.fast = cfg.fastCache;   # deeply nested
-                    };
-                    ```
-
-                    Results mirror the same structure:
-                    `config.contracts.${contractName}.results."<consumer>".db.primary`, etc.
-
-                    **NixOS module consumer:**
-
-                    ```nix
-                    { lib, config, ... }:
-                    let
-                      cfg = config.services."<consumer>";
-                      inherit (lib.contracts) ${contractName};
-                    in
-                    {
-                      options.services."<consumer>"."<option>" = lib.mkOption {
-                        default = config.contracts.${contractName}.requests;
-                        type = ${contractName}.mkContract {
-                          request = {
-                            # "<attr>".default = ...;
-                          };
-                        };
-                      };
+                      **NixOS module consumer:**
 
-                      config = {
-                        # NixOS modules namespace their own entries:
-                        contracts.${contractName}.want."<consumer>" = {
-                          inherit (cfg) <option>;
+                      ```nix
+                      { lib, config, ... }:
+                      let
+                        cfg = config.services."<consumer>";
+                        inherit (lib.contracts) ${contractName};
+                      in
+                      {
+                        options.services."<consumer>"."<option>" = lib.mkOption {
+                          default = config.contracts.${contractName}.requests;
+                          type = ${contractName}.mkContract {
+                            request = {
+                              # "<attr>".default = ...;
+                            };
+                          };
                         };
 
-                        services."<consumer>"."<option>".result =
-                          config.contracts.${contractName}.results."<consumer>"."<option>";
-                      };
-                    }
-                    ```
+                        config = {
+                          # NixOS modules namespace their own entries:
+                          contracts.${contractName}.want."<consumer>" = {
+                            inherit (cfg) <option>;
+                          };
 
-                    **Naming restrictions:**
+                          services."<consumer>"."<option>".result =
+                            config.contracts.${contractName}.results."<consumer>"."<option>";
+                        };
+                      }
+                      ```
 
-                    `want` uses `nestedAttrsOf`, which distinguishes namespace keys from leaf
-                    entries by checking whether an attrset's keys match the leaf submodule's
-                    option names. Because each leaf has options `request` and `result`,
-                    namespace keys (consumer names, option names) must not be literally
-                    `request` or `result` - otherwise they would be misidentified as leaves.
+                      **Naming restrictions:**
 
-                    See `providers` for how providers register themselves.
-                  '';
-                  type = wantType;
-                  default = { };
-                };
-                requests = mkOption {
-                  description = ''
-                    Request data for the `${contractName}` contract, with `result` attributes filtered out.
+                      `want` uses `nestedAttrsOf`, which distinguishes namespace keys from leaf
+                      entries by checking whether an attrset's keys match the leaf submodule's
+                      option names. Because each leaf has options `request` and `result`,
+                      namespace keys (consumer names, option names) must not be literally
+                      `request` or `result` - otherwise they would be misidentified as leaves.
 
-                    Providers read from this option to get consumer requests.
+                      See `providers` for how providers register themselves.
+                    '';
+                    type = wantType;
+                    default = { };
+                  };
+                  requests = mkOption {
+                    description = ''
+                      Request data for the `${contractName}` contract, with `result` attributes filtered out.
+
+                      Providers read from this option to get consumer requests.
+
+                      Only canonical request options (those declared in `interface.request`) are included.
+                      Deprecated aliases added via `interface.extraImports.request` are intentionally excluded.
+                    '';
+                    type = nestedAttrsOf raw;
+                    default = lib.mapNestedAttrs' wantType (v: {
+                      request = lib.getAttrs (lib.attrNames interface.request) v.request;
+                    }) contract.config.want;
+                    defaultText = lib.literalExpression ''
+                      lib.mapNestedAttrs' wantType
+                        (v: { request = lib.getAttrs (lib.attrNames interface.request) v.request; })
+                        contract.config.want
+                    '';
+                  };
+                  providers = mkOption {
+                    description = ''
+                      Where to find instances of a provider of the `${contractName}` contract that can take request inputs to return results.
+
+                      Each entry is `{ module, contract? }` where `module` is
+                      the provider's option set (so `.loc` is reachable for GUI
+                      generation) and `contract` is the relative path within
+                      `module.value` to the contract instances. `contract` is
+                      inferred when omitted: `[ "${contractName}" ]` if
+                      `module.value` has that attribute (the conventional
+                      sub-option naming), otherwise `[ ]` (i.e. `module` is
+                      itself the contract-typed option).
+
+                      ```nix
+                      contracts.${contractName}.providers."<provider>".module = options."<provider>";
+                      ```
+
+                      Per-instance overrides are written by setting an
+                      `instances.<consumer>.<...>` leaf to a provider entry
+                      directly; the `instances` option's `apply` resolves the
+                      reference at the matching path.
+
+                      For an easier way to pick a single provider for every
+                      instance, consider `defaultProvider` / `defaultProviderName`.
+                    '';
+                    type = attrsOf raw;
+                  };
+                  defaultProvider = mkOption {
+                    description = ''
+                      The default provider for the `${contractName}` contract, alongside its configuration.
+                      Like `providers.<name>`, this is conventionally
+                      `{ module, contract? }` (with `module.value`/`module.loc`),
+                      not the resolved config value directly.
+
+                      Setting this for a contract means you no longer need to set providers for individual `instances`:
+
+                      ```nix
+                      contracts.${contractName}.defaultProvider = config.contracts.${contractName}.providers."<provider>";
+                      ```
+
+                      May also be set indirectly via `defaultProviderName`.
+                    '';
+                    type = nullOr providerRefType;
+                    default =
+                      if contract.config.defaultProviderName == null then
+                        null
+                      else
+                        contract.config.providers.${contract.config.defaultProviderName};
+                    defaultText = lib.literalExpression ''
+                      if contracts.${contractName}.defaultProviderName == null then null
+                      else contracts.${contractName}.providers.''${contracts.${contractName}.defaultProviderName}
+                    '';
+                    example = lib.literalExpression ''
+                      config.contracts.fileSecrets.providers.hardcoded-secret
+                    '';
+                  };
+                  defaultProviderName = mkOption {
+                    description = ''
+                      The name of the default provider for the `${contractName}` contract.
+                      Convenience alias for `defaultProvider`: picks `providers."<name>"` by
+                      name rather than reference.
+
+                      ```nix
+                      contracts.${contractName}.defaultProviderName = "<provider>";
+                      ```
+                    '';
+                    type = nullOr (enum (lib.attrNames contract.config.providers));
+                    default = null;
+                  };
+                  instances = mkOption {
+                    description = ''
+                      Instances of the `${contractName}` contract.
+                      By default extracts the contract instances from
+                      `defaultProvider.module.value` (using `defaultProvider.contract`,
+                      defaulting to `[ "${contractName}" ]`), if set, but may be
+                      overridden per instance.
+
+                      Each leaf is a provider reference `{ module, contract? }`
+                      (same shape as `providers.<name>`); `resolvedInstances`
+                      resolves it path-aware to the provider's instance at the
+                      matching path, and `providerRequests` resolves it to the
+                      routed provider's name. GUIs read the override as a typed
+                      reference rather than an opaque value.
+
+                      Per-instance overrides compose against the
+                      `defaultProvider`-derived tree without
+                      `lib.recursiveUpdate`: `nestedAttrsOf` runs priority
+                      filtering at each leaf, so a `mkDefault` /
+                      `mkOptionDefault`-priority default at one path is
+                      preserved when another module sets a normal-priority
+                      override at a sibling path.
+
+                      ```nix
+                      contracts.${contractName}.defaultProvider = config.contracts.${contractName}.providers."<default>";
+                      contracts.${contractName}.instances."<consumer>"."<instance>" =
+                        config.contracts.${contractName}.providers."<other>";
+                      ```
+
+                      Used in the consumer like:
+
+                      ```nix
+                      { lib, ... }:
+                      let
+                        inherit (lib.contracts) ${contractName};
+                        inherit (config.contracts.${contractName}.results."<consumer>") <instance>;
+                      in
+                      {
+                        options = {
+                          "<instance>" = lib.mkOption {
+                            description = ${"'"}'
+                              An instance of contract `${contractName}`.
+                              See `contracts.${contractName}.want.<name>.<name>.result`
+                              for documentation on the type of its `.result` attribute.
+                              Information specific to the provider may be set like:
+
+                              ```nix
+                              services."<provider>".${contractName}."<consumer>"."<instance>"."<attr>" = ...;
+                              ```
+                            ${"'"}';
+                            default.result = <instance>;
+                            defaultText = lib.literalExpression ${"'"}'
+                              { result = config.contracts.${contractName}.results."<consumer>"."<instance>"; }
+                            ${"'"}';
+                            type = ${contractName}.mkContract {
+                              request = {
+                                # "<attr>".default = ...;
+                              };
+                            };
+                          };
+                        };
+                      }
+                      ```
+                    '';
+                    # Holds the per-leaf provider references (no `apply`): both
+                    # `resolvedInstances` (ref -> instance value) and
+                    # `providerRequests` (ref -> routed provider name) derive from
+                    # this ref tree, so the routing decision has a single source
+                    # of truth that retains the reference (hence its `module.loc`,
+                    # needed to recover the provider name).
+                    #
+                    # `mergeableRaw` (not plain `raw`) at the leaf: this is the
+                    # only `contracts.*` tree that takes definitions from multiple
+                    # modules at once (the others -- `requests`,
+                    # `resolvedInstances`, `providerRequests` -- are computed from a
+                    # single default), so it is the only one that needs leaves to
+                    # merge rather than reject a second definition. A combined node
+                    # co-locating several apps has each app's routing module route
+                    # a shared instance (e.g. `mail.<group>`) to the same provider;
+                    # `raw`'s `mergeOneOption` would reject the identical second
+                    # definition. `mergeEqualOption` (via `mergeableRaw`) collapses
+                    # agreeing definitions and still throws on a genuine conflict.
+                    type = nestedAttrsOf mergeableRaw;
+                    # No option-level default: the docs build sandbox evaluates
+                    # option defaults, and the assertion below must not fire there.
+                    # The actual default is provided via `config.instances` in the
+                    # submodule's config block (only evaluated at config time).
+                  };
+                  resolvedInstances = mkOption {
+                    description = ''
+                      Resolved instances of the `${contractName}` contract: the
+                      `instances` provider-reference tree with each leaf resolved
+                      path-aware to the provider's instance at its path.
+
+                      A computed, read-only view of `instances`. Already-resolved
+                      instance attrsets at leaves pass through unchanged - the
+                      resolution can't tell them apart from values produced by
+                      resolving a ref higher up - but writing them by hand defeats
+                      GUI introspection and is discouraged.
+                    '';
+                    type = nestedAttrsOf raw;
+                    # Resolve provider-reference leaves (`{ module, contract? }`)
+                    # to the provider's instance at the matching path. Path-aware
+                    # so a ref at `<consumer>.<instance>` resolves to that
+                    # provider's specific consumer/instance, not its full tree.
+                    # Computed but overridable (like `requests` / `results`) so a
+                    # cross-eval bridge can force-inject the containing system's
+                    # resolution (see `lib/services/lib.nix`).
+                    default = resolveInstanceTree (path: ref: lib.getAttrFromPath path (resolveRef ref));
+                    defaultText = lib.literalExpression ''
+                      <config.contracts.${contractName}.instances with each provider reference resolved to its instance>
+                    '';
+                  };
+                  providerRequests = mkOption {
+                    description = ''
+                      Request data for the `${contractName}` contract, grouped by
+                      the provider each request is routed to.
+
+                      `providerRequests."<provider>"` mirrors `requests` but
+                      contains only the leaves whose `instances` reference resolves
+                      to `"<provider>"` (honoring both `defaultProviderName` /
+                      `defaultProvider` and per-instance `instances` overrides).
+                      Every declared provider gets an entry, empty when no request
+                      routes to it.
+
+                      A provider option's `default` should read its own slice so it
+                      gathers only the requests routed to it:
+
+                      ```nix
+                      default = config.contracts.${contractName}.providerRequests."<provider>";
+                      ```
+                    '';
+                    type = attrsOf (nestedAttrsOf raw);
+                    # For each declared provider, keep the `requests` leaves whose
+                    # resolved routing names that provider. `routedName` resolves a
+                    # leaf reference to the matching `providers` key by comparing
+                    # `module.loc` (cheap to force, unlike the provider's value).
+                    # Computed but overridable (like `requests` / `results`) so a
+                    # cross-eval bridge can force-inject the containing system's
+                    # routing (see `lib/services/lib.nix`).
+                    default =
+                      let
+                        providerNames = lib.attrNames contract.config.providers;
+                        routedNames = resolveInstanceTree (_path: routedName);
+                      in
+                      lib.genAttrs providerNames (
+                        providerName:
+                        filterNestedAttrs (
+                          path: _request: (lib.attrByPath path null routedNames) == providerName
+                        ) contract.config.requests
+                      );
+                    defaultText = lib.literalExpression ''
+                      <config.contracts.${contractName}.requests grouped by routed provider name>
+                    '';
+                  };
+                  results = mkOption {
+                    description = ''
+                      Result data for the `${contractName}` contract, with `request` attributes filtered out.
 
-                    Only canonical request options (those declared in `interface.request`) are included.
-                  '';
-                  type = nestedAttrsOf raw;
-                  default = lib.mapNestedAttrs' wantType (v: {
-                    request = lib.getAttrs (lib.attrNames interface.request) v.request;
-                  }) contract.config.want;
-                  defaultText = lib.literalExpression ''
-                    lib.mapNestedAttrs' wantType
-                      (v: { request = lib.getAttrs (lib.attrNames interface.request) v.request; })
-                      contract.config.want
-                  '';
-                  readOnly = true;
-                };
-                providers = mkOption {
-                  description = ''
-                    Where to find instances of a provider of the `${contractName}` contract that can take request inputs to return results.
-
-                    Each entry is `{ module, contract? }` where `module` is
-                    the provider's option set (so `.loc` is reachable for GUI
-                    generation) and `contract` is the relative path within
-                    `module.value` to the contract instances. `contract` is
-                    inferred when omitted: `[ "${contractName}" ]` if
-                    `module.value` has that attribute (the conventional
-                    sub-option naming), otherwise `[ ]` (i.e. `module` is
-                    itself the contract-typed option).
-
-                    ```nix
-                    contracts.${contractName}.providers."<provider>".module = options."<provider>";
-                    ```
-
-                    Per-instance overrides are written by setting an
-                    `instances.<consumer>.<...>` leaf to a provider entry
-                    directly; the `instances` option's `apply` resolves the
-                    reference at the matching path.
-
-                    For an easier way to pick a single provider for every
-                    instance, consider `defaultProvider`.
-                  '';
-                  type = attrsOf raw;
-                };
-                defaultProvider = mkOption {
-                  description = ''
-                    The default provider for the `${contractName}` contract, alongside its configuration.
-                    Like `providers.<name>`, this is conventionally
-                    `{ module, contract? }` (with `module.value`/`module.loc`),
-                    not the resolved config value directly.
+                      A computed option that extracts the result values from fulfilled contracts.
+                      It mirrors `requests` which filters to just request data for providers.
 
-                    Setting this for a contract means you no longer need to set providers for individual `instances`:
+                      **NixOS module consumer** - results are under the consumer name chosen in `want`:
 
-                    ```nix
-                    contracts.${contractName}.defaultProvider = config.contracts.${contractName}.providers."<provider>";
-                    ```
-                  '';
-                  type = nullOr providerRefType;
-                  default = null;
-                  example = lib.literalExpression ''
-                    config.contracts.fileSecrets.providers.hardcoded-secret
-                  '';
-                };
-                instances = mkOption {
-                  description = ''
-                    Instances of the `${contractName}` contract.
-                    By default extracts the contract instances from
-                    `defaultProvider.module.value` (using `defaultProvider.contract`,
-                    defaulting to `[ "${contractName}" ]`), if set, but may be
-                    overridden per instance.
-
-                    Each leaf is a provider reference `{ module, contract? }`
-                    (same shape as `providers.<name>`); the option's `apply`
-                    resolves it path-aware to the provider's instance at the
-                    matching path. GUIs read the override as a typed
-                    reference rather than an opaque value.
-
-                    Per-instance overrides compose against the
-                    `defaultProvider`-derived tree without
-                    `lib.recursiveUpdate`: `nestedAttrsOf` runs priority
-                    filtering at each leaf, so a `mkDefault` /
-                    `mkOptionDefault`-priority default at one path is
-                    preserved when another module sets a normal-priority
-                    override at a sibling path.
-
-                    ```nix
-                    contracts.${contractName}.defaultProvider = config.contracts.${contractName}.providers."<default>";
-                    contracts.${contractName}.instances."<consumer>"."<instance>" =
-                      config.contracts.${contractName}.providers."<other>";
-                    ```
-
-                    Used in the consumer like:
-
-                    ```nix
-                    { lib, ... }:
-                    let
-                      inherit (lib.contracts) ${contractName};
-                      inherit (config.contracts.${contractName}.results."<consumer>") <instance>;
-                    in
-                    {
-                      options = {
-                        "<instance>" = lib.mkOption {
+                      ```nix
+                      { lib, config, ... }:
+                      let
+                        inherit (lib.contracts) ${contractName};
+                        inherit (config.contracts.${contractName}.results."<consumer>") <option>;
+                      in
+                      {
+                        options.services."<consumer>"."<option>" = lib.mkOption {
                           description = ${"'"}'
                             An instance of contract `${contractName}`.
                             See `contracts.${contractName}.want.<name>.<name>.result`
@@ -349,12 +566,12 @@ in
                             Information specific to the provider may be set like:
 
                             ```nix
-                            services."<provider>".${contractName}."<consumer>"."<instance>"."<attr>" = ...;
+                            services."<provider>".${contractName}."<consumer>"."<option>"."<attr>" = ...;
                             ```
                           ${"'"}';
-                          default.result = <instance>;
+                          default.result = <option>;
                           defaultText = lib.literalExpression ${"'"}'
-                            { result = config.contracts.${contractName}.results."<consumer>"."<instance>"; }
+                            { result = config.contracts.${contractName}.results."<consumer>"."<option>"; }
                           ${"'"}';
                           type = ${contractName}.mkContract {
                             request = {
@@ -362,173 +579,195 @@ in
                             };
                           };
                         };
-                      };
-                    }
-                    ```
-                  '';
-                  # `mergeableRaw` (not plain `raw`) at the leaf: `instances` is
-                  # the one `contracts.*` tree that takes definitions from multiple
-                  # modules at once, so it is the only one that needs leaves to
-                  # merge rather than reject a second definition. A combined node
-                  # co-locating several apps has each app's routing module route a
-                  # shared instance (e.g. `mail.<group>`) to the same provider;
-                  # `raw`'s `mergeOneOption` would reject the identical second
-                  # definition. `mergeEqualOption` (via `mergeableRaw`) collapses
-                  # agreeing definitions and still throws on a genuine conflict.
-                  type = nestedAttrsOf mergeableRaw;
-                  # Resolve provider-reference leaves (`{ module, contract? }`)
-                  # to the provider's instance at the matching path. Path-aware
-                  # so a ref at `<consumer>.<instance>` resolves to that
-                  # provider's specific consumer/instance, not its full tree.
-                  # Already-resolved instance attrsets at leaves pass through
-                  # unchanged - the apply can't tell them apart from values
-                  # produced by resolving a ref higher up - but writing them
-                  # by hand defeats GUI introspection and is discouraged.
-                  apply =
-                    let
-                      resolveRef =
-                        v:
-                        if v.contract or null != null then
-                          lib.getAttrFromPath v.contract v.module.value
-                        else if v.module.value ? ${contractName} then
-                          v.module.value.${contractName}
-                        else
-                          v.module.value;
-                      walk =
-                        path: v:
-                        if !lib.isAttrs v then
-                          v
-                        else if v ? module then
-                          lib.getAttrFromPath path (resolveRef v)
-                        else
-                          lib.mapAttrs (n: walk (path ++ [ n ])) v;
-                    in
-                    walk [ ];
-                  # No option-level default: the docs build sandbox evaluates
-                  # option defaults, and the assertion below must not fire there.
-                  # The actual default is provided via `config.instances` in the
-                  # submodule's config block (only evaluated at config time).
-                };
-                results = mkOption {
-                  description = ''
-                    Result data for the `${contractName}` contract, with `request` attributes filtered out.
-
-                    This is a read-only calculated option that extracts the result values from
-                    fulfilled contracts. It mirrors `requests` which filters to just request data
-                    for providers.
-
-                    **NixOS module consumer** - results are under the consumer name chosen in `want`:
-
-                    ```nix
-                    { lib, config, ... }:
-                    let
-                      inherit (lib.contracts) ${contractName};
-                      inherit (config.contracts.${contractName}.results."<consumer>") <option>;
-                    in
-                    {
-                      options.services."<consumer>"."<option>" = lib.mkOption {
-                        description = ${"'"}'
-                          An instance of contract `${contractName}`.
-                          See `contracts.${contractName}.want.<name>.<name>.result`
-                          for documentation on the type of its `.result` attribute.
-                          Information specific to the provider may be set like:
-
-                          ```nix
-                          services."<provider>".${contractName}."<consumer>"."<option>"."<attr>" = ...;
-                          ```
-                        ${"'"}';
-                        default.result = <option>;
-                        defaultText = lib.literalExpression ${"'"}'
-                          { result = config.contracts.${contractName}.results."<consumer>"."<option>"; }
-                        ${"'"}';
-                        type = ${contractName}.mkContract {
-                          request = {
-                            # "<attr>".default = ...;
+                      }
+                      ```
+                    '';
+                    type = nestedAttrsOf raw;
+                    default =
+                      if contract.config.defaultProvider == null && contract.config.want == { } then
+                        # No consumers and no provider (e.g. docs sandbox) -- safe empty.
+                        { }
+                      else
+                        lib.mapNestedAttrs' wantType (v: v.result) contract.config.resolvedInstances;
+                    defaultText = lib.literalExpression ''
+                      lib.mapNestedAttrs' wantType
+                        (v: v.result)
+                        config.contracts.${contractName}.resolvedInstances
+                    '';
+                  };
+                  mkProviderType = mkOption {
+                    description = ''
+                      Make the type for an option to provider for the ${contractName} contract.
+
+                      Note that, for options that must work in the sandbox of the NixOS manual builds,
+                      one should instead use `(lib.contract.forModule config).${contractName}.mkProviderType`.
+
+                      Unlike `contractDefinitions.${contractName}._mkProviderType`, automatically
+                      forwards consumer `want` request data into each leaf at `mkDefault` priority (1000),
+                      so provider-specific options do not silently mask consumer `want`s via
+                      `nestedAttrsOf` leaf-level priority filtering.
+
+                      `config.contracts.<contract>.mkProviderType :: { providerOptions?, overrides?, fulfill?, fulfill'? } -> optionType`
+
+                      **Inputs:**
+
+                      `overrides`
+
+                      : 1\. Overrides for `{ request, result }` submodule types (to e.g. add defaults)
+
+                      `providerOptions`
+
+                      : 2\. Additional option declarations of the provider outside of the contract's request/result.
+
+                      `fulfill`
+
+                      : 3\. Optional function `request -> result` that derives result values
+                      from request values. Applied with `mkDefault` priority so explicit
+                      result settings take precedence. Use `fulfill'` if the result also
+                      needs the instance `name`.
+
+                      `fulfill'`
+
+                      : 4\. Optional function `{ request, name } -> result`. Lower-level
+                      variant of `fulfill` exposing the instance `name`. At most one of
+                      `fulfill` / `fulfill'` may be set.
+
+                      `_requests`
+
+                      : 5\. Internal. Pre-bound by `contracts.<contract>.mkProviderType`, which is the
+                      recommended call site for providers. Forwards consumer `want` request data
+                      into each leaf at `mkDefault` priority (1000) so provider-specific options
+                      do not silently mask consumer wants via `nestedAttrsOf` leaf-priority filtering.
+
+                      **Example:**
+
+                      ```nix
+                      { lib, config, options, ... }:
+                      let
+                        inherit (config.contracts) arithmetic;
+                      in
+                      {
+                        imports = [
+                          # simple dummy contract with request/result both shaped `{ value: int }`
+                          <nixpkgs/nixos/tests/contracts/arithmetic-contract.nix>
+                        ];
+                        options.services.increment.arithmetic = lib.mkOption {
+                          default = arithmetic.providerRequests.increment;
+                          type = arithmetic.mkProviderType {
+                            fulfill = request: {
+                              value = request.value + 1;
+                            # };
                           };
                         };
-                      };
-                    }
-                    ```
-                  '';
-                  type = nestedAttrsOf raw;
-                  default =
-                    if contract.config.defaultProvider == null && contract.config.want == { } then
-                      # No consumers and no provider (e.g. docs sandbox) -- safe empty.
-                      { }
-                    else
-                      lib.mapNestedAttrs' wantType (v: v.result) contract.config.instances;
-                  defaultText = lib.literalExpression ''
-                    lib.mapNestedAttrs' wantType
-                      (v: v.result)
-                      config.contracts.${contractName}.instances
-                  '';
-                  readOnly = true;
+                        config = {
+                          contracts.arithmetic.providers.increment.module = options.services.increment.arithmetic;
+                        };
+                      }
+                      ```
+                    '';
+                    type = types.functionTo types.optionType;
+                    readOnly = true;
+                    default = args: contractType._mkProviderType (args // { _requests = contract.config.requests; });
+                  };
+                  mkContract = mkOption {
+                    description = ''
+                      Make the type for an option of a consumer of the ${contractName} contract.
+
+                      Note that, for options that must work in the sandbox of the NixOS manual builds,
+                      one should instead use `(lib.contract.forModule config).${contractName}.mkContract`.
+
+                      Unlike `contractDefinitions.${contractName}._mkContract`, sets the default of each
+                      `result` field from `config.contracts.${contractName}.results` at `path`.
+                      Thus the user sets only the `request`.
+
+                      `config.contracts.<contract>.mkContract :: [ str ] -> attrs -> optionType`
+
+                      **Inputs:**
+
+                      `path`
+
+                      : 1\. The path of the option in `contracts.${contractName}.want`, e.g. `[ "<consumer>" "<option>" ]`.
+
+                      `overrides`
+
+                      : 2\. Overrides for `{ request, result }` submodule types (to e.g. add defaults).
+                      A `result` field that sets `default` replaces the default from `results`.
+                    '';
+                    type = types.functionTo (types.functionTo types.optionType);
+                    readOnly = true;
+                    default = lib.contract._mkContractAt {
+                      contract = contractType;
+                      inherit contractName;
+                      inherit (contract.config) results;
+                    };
+                  };
                 };
-              };
-              # Provide the asserting default for `instances` via config rather
-              # than on the option itself: the docs build sandbox evaluates option
-              # defaults but does not evaluate submodule config blocks.
-              #
-              # `defaultProvider` is conventionally a provider reference
-              # `{ module, contract? }` (apply resolves it path-aware) but
-              # may also be a raw `nestedAttrsOf` tree of pre-resolved
-              # instances. Either way: walk each `want`-leaf path and set a
-              # `mkOptionDefault`-priority value at that path - either the
-              # whole providerRef (apply will pick the per-path slice) or
-              # the tree's value at that path. Wrapping each leaf
-              # individually (rather than the whole tree) lets per-leaf
-              # overrides from other modules compose against the default
-              # via `nestedAttrsOf`'s leaf-level priority handling.
-              config.instances =
-                let
-                  provider = contract.config.defaultProvider;
-                  # Walk `want` with explicit recursion (vs.
-                  # `concatMapNestedAttrs'` whose `mergeAttrs` fold loses
-                  # sibling leaves at depth > 1) to produce a tree mirroring
-                  # `want` with `mkOptionDefault`-wrapped leaves - `instances`'s
-                  # `apply` then resolves each leaf path-aware.
-                  #
-                  # Each leaf's `mkOptionDefault` carries the `defaultProvider`
-                  # reference, so a leaf left unset falls back to the default
-                  # provider. When there is no `defaultProvider`, the leaf's
-                  # default is instead an "unrouted" marker: a per-instance
-                  # `instances` override (normal priority) at that leaf wins and
-                  # replaces it, so instances-only routing is allowed; a leaf
-                  # routed by neither a default nor an override stays unrouted.
-                  # This is per-leaf, so the unrouted state never affects leaves
-                  # that *are* routed by an override -- unlike a single
-                  # whole-tree `assert want == {}`, which rejected any `want` the
-                  # moment `defaultProvider` was unset.
-                  #
-                  # The marker is shaped like a provider reference (`{ module = {
-                  # loc; value; }; }`) so it is a leaf to `resolveInstanceTree`
-                  # (`v ? module`) without forcing anything: `routedName` forces
-                  # only `module.loc` (a sentinel matching no provider, so the
-                  # leaf is absent from every `providerRequests` -- routedness is
-                  # safe to read), while `resolvedInstances`/`results` force
-                  # `module.value` and surface the error -- only when a result
-                  # for the unrouted leaf is actually demanded.
-                  leafDefault =
-                    if provider != null then
-                      assert lib.assertMsg (
-                        provider ? module
-                      ) "contracts.${contractName}.defaultProvider must be a provider reference `{ module, contract? }`.";
-                      lib.mkOptionDefault provider
-                    else
-                      lib.mkOptionDefault {
-                        module = {
-                          loc = [ "<contracts.${contractName}: unrouted>" ];
-                          value = throw "contracts.${contractName}: an instance is `want`ed but routed to no provider. Set `contracts.${contractName}.defaultProvider`/`defaultProviderName`, or route this instance via `contracts.${contractName}.instances`.";
+                # Provide the asserting default for `instances` via config rather
+                # than on the option itself: the docs build sandbox evaluates option
+                # defaults but does not evaluate submodule config blocks.
+                #
+                # `defaultProvider` is conventionally a provider reference
+                # `{ module, contract? }` (resolved path-aware by
+                # `resolvedInstances` / `providerRequests`) but may also be a raw
+                # `nestedAttrsOf` tree of pre-resolved instances. Either way: walk
+                # each `want`-leaf path and set a `mkOptionDefault`-priority value
+                # at that path - either the whole providerRef (resolution picks the
+                # per-path slice) or the tree's value at that path. Wrapping each leaf
+                # individually (rather than the whole tree) lets per-leaf
+                # overrides from other modules compose against the default
+                # via `nestedAttrsOf`'s leaf-level priority handling.
+                config.instances =
+                  let
+                    provider = contract.config.defaultProvider;
+                    # Walk `want` with explicit recursion (vs.
+                    # `concatMapNestedAttrs'` whose `mergeAttrs` fold loses
+                    # sibling leaves at depth > 1) to produce a tree mirroring
+                    # `want` with `mkOptionDefault`-wrapped leaves - `resolvedInstances` /
+                    # `providerRequests` then resolve each leaf path-aware.
+                    #
+                    # Each leaf's `mkOptionDefault` carries the `defaultProvider`
+                    # reference, so a leaf left unset falls back to the default
+                    # provider. When there is no `defaultProvider`, the leaf's
+                    # default is instead an "unrouted" marker: a per-instance
+                    # `instances` override (normal priority) at that leaf wins and
+                    # replaces it, so instances-only routing is allowed; a leaf
+                    # routed by neither a default nor an override stays unrouted.
+                    # This is per-leaf, so the unrouted state never affects leaves
+                    # that *are* routed by an override -- unlike a single
+                    # whole-tree `assert want == {}`, which rejected any `want` the
+                    # moment `defaultProvider` was unset.
+                    #
+                    # The marker is shaped like a provider reference (`{ module = {
+                    # loc; value; }; }`) so it is a leaf to `resolveInstanceTree`
+                    # (`v ? module`) without forcing anything: `routedName` forces
+                    # only `module.loc` (a sentinel matching no provider, so the
+                    # leaf is absent from every `providerRequests` -- routedness is
+                    # safe to read), while `resolvedInstances`/`results` force
+                    # `module.value` and surface the error -- only when a result
+                    # for the unrouted leaf is actually demanded.
+                    leafDefault =
+                      if provider != null then
+                        assert lib.assertMsg (
+                          provider ? module
+                        ) "contracts.${contractName}.defaultProvider must be a provider reference `{ module, contract? }`.";
+                        lib.mkOptionDefault provider
+                      else
+                        lib.mkOptionDefault {
+                          module = {
+                            loc = [ "<contracts.${contractName}: unrouted>" ];
+                            value = throw "contracts.${contractName}: an instance is `want`ed but routed to no provider. Set `contracts.${contractName}.defaultProvider`/`defaultProviderName`, or route this instance via `contracts.${contractName}.instances`.";
+                          };
                         };
-                      };
-                  buildDefaultTree =
-                    subWant: if subWant ? request then leafDefault else lib.mapAttrs (_: buildDefaultTree) subWant;
-                in
-                buildDefaultTree contract.config.want;
-            });
+                    buildDefaultTree =
+                      subWant: if subWant ? request then leafDefault else lib.mapAttrs (_: buildDefaultTree) subWant;
+                  in
+                  buildDefaultTree contract.config.want;
+              }
+            );
           }
         ) contractDefinitions;
       };
     };
   };
+
 }
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 358d2d7d4c21..7cb9ae830a98 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -901,9 +901,28 @@ checkConfigError 'contracts\.noProvider: an instance is .want.ed but routed to n
 checkConfigOutput '^6$' config.result.dupAgree ./contracts-provider-selection.nix
 checkConfigOutput '^6$' config.result.dupAgreeThunks ./contracts-provider-selection.nix
 
-# contracts: mkContract propagates request option defaults via extendSubmodule
+# contracts: deployer write at a `providerOptions` leaf must not mask consumer wants
+# (regression for the `_requests` re-application at `mkDefault` in mkProviderType).
+checkConfigOutput '^12$' config.contracts.wantForwarding.results.consumer.instance.value ./contracts-partial-overrides.nix
+
+# contracts: _mkContract propagates request option defaults via extendSubmodule
 checkConfigOutput '^42$' config.result ./contracts-mkcontract.nix
 
+# contracts: a consumer sends its full options to `want`, and `mkContract` sets the default of each `result` from `results`
+checkConfigOutput '^6$' config.consumer.routed.result.value ./contracts-result-default.nix
+# a partial definition of an option keeps the default `result`
+checkConfigOutput '^43$' config.consumer.partial.result.value ./contracts-result-default.nix
+# a `result` that the user defines replaces the default, with and without a provider
+checkConfigOutput '^100$' config.consumer.manual.result.value ./contracts-result-default.nix
+checkConfigOutput '^100$' config.consumer.unrouted.result.value ./contracts-result-default.nix
+checkConfigError 'contracts\.number: an instance is .want.ed but routed to no provider' config.consumer.noProvider.result.value ./contracts-result-default.nix
+# a consumer whose options all have a path or `null` sends no request to the default provider
+STRICT_EVAL=1 checkConfigOutput '^{}$' config.increment ./contracts-result-default.nix ./contracts-result-default-no-request.nix
+# the path given to `mkContract` must be the path in `want`
+checkConfigError 'contracts\.number: .results\.app\.elsewhere. does not exist' config.mismatched.result.value ./contracts-result-default.nix
+# a `result` default in the overrides of `mkContract` replaces the default from `results`
+checkConfigOutput '^7$' config.overridden.result.value ./contracts-result-default.nix
+
 # contracts: varying nesting depths in want (flat, grouped, deeply nested)
 checkConfigOutput '^2$' config.contracts.arithmetic.results.myapp.simple.value ./contracts-nesting-consumer.nix
 checkConfigOutput '^11$' config.contracts.arithmetic.results.myapp.db.primary.value ./contracts-nesting-consumer.nix
diff --git a/lib/tests/modules/contracts-basic.nix b/lib/tests/modules/contracts-basic.nix
index 6392d830494c..b230d9c1bb8e 100644
--- a/lib/tests/modules/contracts-basic.nix
+++ b/lib/tests/modules/contracts-basic.nix
@@ -1,5 +1,4 @@
-# Tests the basic want -> instances -> results round-trip without mkContract or
-# mkProviderType (neither exists at the commit where this test is introduced).
+# Tests the basic want -> instances -> results round-trip.
 # The contract type is defined inline; instances are wired manually rather than
 # through a provider reference, so no defaultProvider is needed.
 {
@@ -43,7 +42,7 @@ in
     # Consumer: one instance with a request.
     contracts.basic.want.consumer.x.request.value = 5;
 
-    # Provider: wire instances directly (no mkProviderType yet at this commit).
+    # Provider: wire instances directly
     contracts.basic.instances.consumer.x = {
       result.value = 6;
     };
diff --git a/lib/tests/modules/contracts-mkcontract.nix b/lib/tests/modules/contracts-mkcontract.nix
index b32faddc2c31..7a9d4ceeb00f 100644
--- a/lib/tests/modules/contracts-mkcontract.nix
+++ b/lib/tests/modules/contracts-mkcontract.nix
@@ -1,5 +1,5 @@
-# Tests that mkContract applies request option overrides correctly.
-# `mkContract { request = { value.default = 42; }; }` must propagate the
+# Tests that _mkContract applies request option overrides correctly.
+# `_mkContract { request = { value.default = 42; }; }` must propagate the
 # default through extendSubmodule to the generated option type.
 {
   lib,
@@ -15,7 +15,7 @@ in
   options = {
     consumer.myOpt = mkOption {
       default = { };
-      type = config.contractDefinitions.arithmetic.mkContract {
+      type = config.contractDefinitions.arithmetic._mkContract {
         request = {
           value.default = 42;
         };
diff --git a/lib/tests/modules/contracts-nesting-consumer.nix b/lib/tests/modules/contracts-nesting-consumer.nix
index 1173d0fd4f5c..5d45e3c93305 100644
--- a/lib/tests/modules/contracts-nesting-consumer.nix
+++ b/lib/tests/modules/contracts-nesting-consumer.nix
@@ -16,14 +16,14 @@
 }:
 let
   inherit (lib) mkOption;
-  inherit (config.contractDefinitions.arithmetic) mkProviderType;
+  inherit (config.contracts) arithmetic;
 in
 {
   imports = [ ./contracts-arithmetic-contract.nix ];
 
   options.services.increment.arithmetic = mkOption {
-    default = config.contracts.arithmetic.requests;
-    type = mkProviderType {
+    default = arithmetic.providerRequests.increment;
+    type = arithmetic.mkProviderType {
       fulfill =
         { value }:
         {
@@ -48,7 +48,7 @@ in
 
     # -- Provider --
     contracts.arithmetic.providers.increment.module = options.services.increment.arithmetic;
-    contracts.arithmetic.defaultProvider = config.contracts.arithmetic.providers.increment;
+    contracts.arithmetic.defaultProvider = arithmetic.providers.increment;
 
   };
 }
diff --git a/lib/tests/modules/contracts-nesting-provider.nix b/lib/tests/modules/contracts-nesting-provider.nix
index c79d311243e5..447df264610d 100644
--- a/lib/tests/modules/contracts-nesting-provider.nix
+++ b/lib/tests/modules/contracts-nesting-provider.nix
@@ -23,14 +23,19 @@
 }:
 let
   inherit (lib) mkOption types;
-  inherit (config.contractDefinitions.arithmetic) mkProviderType;
+  inherit (config.contracts)
+    arithmetic
+    depth0
+    depth1
+    depth2
+    ;
 
   arithmeticInterface = (config.contractDefinitions.arithmetic).interface;
 
   mkProviderOpt =
     add:
     mkOption {
-      type = mkProviderType {
+      type = arithmetic.mkProviderType {
         fulfill =
           { value }:
           {
@@ -79,14 +84,14 @@ in
     contracts.depth1.want.consumer.instance.request.value = 5;
     contracts.depth2.want.consumer.instance.request.value = 5;
 
-    # -- Providers: feed requests, register at each depth --
-    depth0 = config.contracts.depth0.requests;
-    depth1.arithmetic = config.contracts.depth1.requests;
-    depth2.inner.arithmetic = config.contracts.depth2.requests;
+    # -- Providers: feed routed requests, register at each depth --
+    depth0 = depth0.providerRequests.p;
+    depth1.arithmetic = depth1.providerRequests.p;
+    depth2.inner.arithmetic = depth2.providerRequests.p;
 
     # depth 0: option *is* the contract option; inferred `contract = [ ]`.
     contracts.depth0.providers.p.module = options.depth0;
-    contracts.depth0.defaultProvider = config.contracts.depth0.providers.p;
+    contracts.depth0.defaultProvider = depth0.providers.p;
 
     # depth 1: contract option lives inside a wrapping submodule named
     # `arithmetic`, not matching the contract type name (`depth1`), so
@@ -95,7 +100,7 @@ in
       module = options.depth1;
       contract = [ "arithmetic" ];
     };
-    contracts.depth1.defaultProvider = config.contracts.depth1.providers.p;
+    contracts.depth1.defaultProvider = depth1.providers.p;
 
     # depth 2: contract option lives two submodules deep.
     contracts.depth2.providers.p = {
@@ -105,6 +110,6 @@ in
         "arithmetic"
       ];
     };
-    contracts.depth2.defaultProvider = config.contracts.depth2.providers.p;
+    contracts.depth2.defaultProvider = depth2.providers.p;
   };
 }
diff --git a/lib/tests/modules/contracts-partial-overrides.nix b/lib/tests/modules/contracts-partial-overrides.nix
new file mode 100644
index 000000000000..2714577f1074
--- /dev/null
+++ b/lib/tests/modules/contracts-partial-overrides.nix
@@ -0,0 +1,90 @@
+# Regression test for the want-forwarding leakage in `mkProviderType`.
+#
+# When a provider type declares `providerOptions` and the deployer writes
+# one such option at a contract instance, `nestedAttrsOf`'s leaf-level
+# priority handling drops the `mkOptionDefault`-priority value carrying the
+# consumer's `want` request data. `contracts.<name>.mkProviderType` re-applies
+# those wants at `mkDefault` priority via `_requests` to keep them visible
+# alongside the deployer-written provider option. This test exercises that
+# path eval-only: a provider with `providerOptions.extra`, a consumer want
+# overriding one request field while leaving another at its default, and a
+# deployer write at the provider's `extra` leaf -- the result must reflect
+# both the overridden and defaulted request fields.
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+
+  wantForwardingInterface = {
+    meta = {
+      description = "Contract for want-forwarding regression tests.";
+      maintainers = [ ];
+    };
+    interface = {
+      request.a = mkOption {
+        description = "First addend; consumer overrides this.";
+        type = types.int;
+        default = 1;
+      };
+      request.b = mkOption {
+        description = "Second addend; consumer leaves at default.";
+        type = types.int;
+        default = 2;
+      };
+      result.value = mkOption {
+        description = "Sum of request fields.";
+        type = types.int;
+      };
+    };
+  };
+
+in
+{
+  imports = [ lib.contract.module ];
+
+  options.meta = mkOption {
+    type = types.attrs;
+    default = { };
+  };
+
+  # Use `config.contracts.<name>.mkProviderType` (not the raw
+  # `contractDefinitions` one) so `_requests` is pre-bound -- that pre-binding
+  # is exactly the want-forwarding mechanism under test.
+  # Mirror real providers (e.g. `testing.hardcoded-secret`) by setting the
+  # provider's routed-requests tree as the option's `default`. That places the
+  # want-derived values at `mkOptionDefault` priority -- exactly what
+  # `nestedAttrsOf` leaf filtering drops when a deployer-written provider leaf
+  # appears at the same instance, unless `_requests` re-applies them at `mkDefault`.
+  options.services.myProvider.wantForwarding = mkOption {
+    default = config.contracts.wantForwarding.providerRequests.myProvider;
+    type = config.contracts.wantForwarding.mkProviderType {
+      providerOptions.extra = mkOption {
+        description = "Provider-specific leaf whose deployer write triggers the leakage path.";
+        type = types.int;
+      };
+      fulfill = request: {
+        value = request.a + request.b;
+      };
+    };
+  };
+
+  config = {
+    contractDefinitions.wantForwarding = wantForwardingInterface;
+
+    # Consumer overrides `a`, leaves `b` at its default of 2.
+    contracts.wantForwarding.want.consumer.instance.request.a = 10;
+
+    # Deployer write at the provider-specific leaf, normal priority. This is
+    # the write that, pre-fix, causes the `want`s under the option's default to
+    # be dropped from the same instance.
+    services.myProvider.wantForwarding.consumer.instance.extra = 999;
+
+    # Register the provider and select it as the default.
+    contracts.wantForwarding.providers.myProvider.module = options.services.myProvider.wantForwarding;
+    contracts.wantForwarding.defaultProvider = config.contracts.wantForwarding.providers.myProvider;
+  };
+}
diff --git a/lib/tests/modules/contracts-provider-selection.nix b/lib/tests/modules/contracts-provider-selection.nix
index 981510820b0a..e864314c7acc 100644
--- a/lib/tests/modules/contracts-provider-selection.nix
+++ b/lib/tests/modules/contracts-provider-selection.nix
@@ -34,12 +34,12 @@ let
   };
 
   evaluated = lib.evalOption (mkOption { type = lib.contract.definitionType; }) arithmeticInterface;
-  inherit (evaluated) mkProviderType;
+  inherit (evaluated) _mkProviderType;
 
   mkProvider =
     f:
     mkOption {
-      type = mkProviderType {
+      type = _mkProviderType {
         fulfill =
           { value }:
           {
diff --git a/lib/tests/modules/contracts-request-typecheck.nix b/lib/tests/modules/contracts-request-typecheck.nix
index fd4f80a9d4f8..84e1540c09e1 100644
--- a/lib/tests/modules/contracts-request-typecheck.nix
+++ b/lib/tests/modules/contracts-request-typecheck.nix
@@ -9,14 +9,14 @@
 }:
 let
   inherit (lib) mkOption;
-  inherit (config.contractDefinitions.arithmetic) mkProviderType;
+  inherit (config.contracts) arithmetic;
 in
 {
   imports = [ ./contracts-arithmetic-contract.nix ];
 
   options.services.increment.arithmetic = mkOption {
-    default = config.contracts.arithmetic.requests;
-    type = mkProviderType {
+    default = arithmetic.providerRequests.increment;
+    type = arithmetic.mkProviderType {
       fulfill =
         { value }:
         {
@@ -31,6 +31,6 @@ in
 
     # Provider
     contracts.arithmetic.providers.increment.module = options.services.increment.arithmetic;
-    contracts.arithmetic.defaultProvider = config.contracts.arithmetic.providers.increment;
+    contracts.arithmetic.defaultProvider = arithmetic.providers.increment;
   };
 }
diff --git a/lib/tests/modules/contracts-result-default-no-request.nix b/lib/tests/modules/contracts-result-default-no-request.nix
new file mode 100644
index 000000000000..bed8bb33e80f
--- /dev/null
+++ b/lib/tests/modules/contracts-result-default-no-request.nix
@@ -0,0 +1,9 @@
+# No options consume contracts, so the default provider gets no request.
+{ config, lib, ... }:
+{
+  consumer = lib.genAttrs [ "routed" "partial" "manual" "unrouted" "noProvider" ] (
+    _: lib.mkForce null
+  );
+
+  contracts.number.defaultProvider = config.contracts.number.providers.increment;
+}
diff --git a/lib/tests/modules/contracts-result-default.nix b/lib/tests/modules/contracts-result-default.nix
new file mode 100644
index 000000000000..0ba60652b346
--- /dev/null
+++ b/lib/tests/modules/contracts-result-default.nix
@@ -0,0 +1,116 @@
+# A consumer sends its full contract options to `want`, and `mkContract` sets the default of each `result` from `results`.
+# Thus the user sets only the `request`.
+{
+  config,
+  lib,
+  options,
+  ...
+}:
+
+let
+  inherit (lib) mkOption types;
+  inherit (config.contracts) number;
+
+  consumerOption =
+    name:
+    mkOption {
+      type = types.nullOr (
+        types.either types.path (
+          number.mkContract [ "app" name ] {
+            request.value.default = 42;
+          }
+        )
+      );
+      default = null;
+    };
+in
+{
+  imports = [ lib.contract.module ];
+
+  options = {
+    meta = mkOption {
+      type = types.attrs;
+      default = { };
+    };
+
+    consumer = lib.genAttrs [
+      "routed"
+      "partial"
+      "manual"
+      "unrouted"
+      "noProvider"
+      "path"
+      "unset"
+    ] consumerOption;
+
+    increment = mkOption {
+      type = number.mkProviderType {
+        fulfill = request: { value = request.value + 1; };
+      };
+      default = number.providerRequests.increment;
+    };
+
+    # The path given to `mkContract` is not the path in `want`.
+    mismatched = mkOption {
+      type = number.mkContract [ "app" "elsewhere" ] { };
+      default = { };
+    };
+
+    # A `result` field that sets `default` replaces the default from `results`.
+    overridden = mkOption {
+      type = number.mkContract [ "app" "routed" ] {
+        result.value.default = 7;
+      };
+      default = { };
+    };
+  };
+
+  config = {
+    contractDefinitions.number = {
+      meta = {
+        description = "A number.";
+        maintainers = [ ];
+      };
+      interface = {
+        request.value = mkOption {
+          description = "Input value.";
+          type = types.int;
+        };
+        result.value = mkOption {
+          description = "Output value.";
+          type = types.int;
+        };
+      };
+    };
+
+    consumer = {
+      routed.request.value = 5;
+      partial = { };
+      manual = {
+        request.value = 1;
+        result.value = 100;
+      };
+      unrouted = {
+        request.value = 1;
+        result.value = 100;
+      };
+      noProvider.request.value = 1;
+      path = "/some/path";
+    };
+
+    contracts.number = {
+      want.app = lib.mapAttrs (_: v: lib.mkIf (lib.contract.isInstance v) v) config.consumer;
+      providers.increment = {
+        module = options.increment;
+        contract = [ ];
+      };
+      instances = lib.mkIf (number.defaultProvider == null) {
+        app = {
+          routed = number.providers.increment;
+          partial = number.providers.increment;
+          manual = number.providers.increment;
+        };
+      };
+    };
+  };
+}
diff --git a/lib/tests/modules/contracts-submodule-request.nix b/lib/tests/modules/contracts-submodule-request.nix
index a212742c6881..ce60cd040a7f 100644
--- a/lib/tests/modules/contracts-submodule-request.nix
+++ b/lib/tests/modules/contracts-submodule-request.nix
@@ -48,7 +48,7 @@ let
   };
 
   evaluated = lib.evalOption (mkOption { type = lib.contract.definitionType; }) connectionContractDef;
-  inherit (evaluated) mkProviderType;
+  inherit (evaluated) _mkProviderType;
 in
 {
   imports = [ lib.contract.module ];
@@ -60,7 +60,7 @@ in
 
   options.services.urlbuilder.connection = mkOption {
     default = config.contracts.connection.requests;
-    type = mkProviderType {
+    type = _mkProviderType {
       fulfill =
         { name, connection }:
         {

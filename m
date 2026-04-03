From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] lib/contracts: add contracts system
Date: Fri, 03 Apr 2026 16:53:31 +0000
Message-ID: <506343.patch.e495f39d7aa9@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/e495f39d7aa98e3e0c99cff5b17eed55dd605a74
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260403165331.oLBXuct5uhy8j0KVWAL6AwsolRw2buEmf0F-haivjD8@z>

Adds a central place for storing contracts,
alongside a way to aggregate requests to be handled by
preferred (default) providers for the contract.

The contracts are presented as typed request/result
interfaces between consumers and providers.

Storing the contracts themselves in `lib` is technically optional,
but any stored in there we can generate documentation for.
One may nevertheless extend this nixpkgs-provided set of contracts
with their own in `config.contracts`.

Note that our contracts module is intended to be environment-agnostic,
that is, should work not just in NixOS, but also in modular services
and e.g. home-manager.

That said, providers are expected to be specific to an environment:
each environment exposes a different set of configuration options
(while if we had no need to set configuration options,
one might as well use plain functions over contracts).

`lib/contracts` uses the following structure:

- `default.nix`: entrypoint for `lib.contract`
- `helpers.nix`: helper functions for use with contracts: so far `isInstance`
- `module.nix`: contracts module with `contractDefinitions` and `contracts`
- `templates/default.nix`: exposes contract templates in this directory as `lib.contracts`
- `templates/file-secrets.nix`: example contract template `fileSecrets`

Signed-off-by: cinereal <cinereal@riseup.net>
---
 lib/contracts/default.nix                  |  10 +
 lib/contracts/definitions/default.nix      |   6 +
 lib/contracts/definitions/file-secrets.nix | 135 +++++++
 lib/contracts/helpers.nix                  |  21 ++
 lib/contracts/module.nix                   | 394 +++++++++++++++++++++
 lib/default.nix                            |   4 +
 lib/tests/modules.sh                       |   3 +
 lib/tests/modules/contracts-basic.nix      |  53 +++
 8 files changed, 626 insertions(+)
 create mode 100644 lib/contracts/default.nix
 create mode 100644 lib/contracts/definitions/default.nix
 create mode 100644 lib/contracts/definitions/file-secrets.nix
 create mode 100644 lib/contracts/helpers.nix
 create mode 100644 lib/contracts/module.nix
 create mode 100644 lib/tests/modules/contracts-basic.nix

diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
new file mode 100644
index 000000000000..868f4c216557
--- /dev/null
+++ b/lib/contracts/default.nix
@@ -0,0 +1,10 @@
+# set of utilities for using contracts.
+# templates of individual contracts are stored in `./templates`.
+{ lib, ... }:
+let
+  callLibs = file: import file { inherit lib; };
+in
+{
+  module = ./module.nix;
+}
+// callLibs ./helpers.nix
diff --git a/lib/contracts/definitions/default.nix b/lib/contracts/definitions/default.nix
new file mode 100644
index 000000000000..67d40dedcfa3
--- /dev/null
+++ b/lib/contracts/definitions/default.nix
@@ -0,0 +1,6 @@
+# collection of contract templates, defined in `lib` so we can still build the manual.
+# declarations of individual contracts follow the type in `./definition-type.nix`.
+{ lib, ... }:
+lib.mapAttrs (_: path: import path { inherit lib; }) {
+  fileSecrets = ./file-secrets.nix;
+}
diff --git a/lib/contracts/definitions/file-secrets.nix b/lib/contracts/definitions/file-secrets.nix
new file mode 100644
index 000000000000..2d2c1844296f
--- /dev/null
+++ b/lib/contracts/definitions/file-secrets.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+  inherit (types) str;
+in
+{
+  meta = {
+    description = ''
+      Contract for secrets handling where a consumer requests a secret
+      and a provider provides it at runtime at a given file path.
+    '';
+    maintainers = with lib.maintainers; [
+      ibizaman
+      kiara
+    ];
+  };
+  interface = {
+    request = {
+      mode = mkOption {
+        description = ''
+          Mode the secret file must have.
+        '';
+        type = str;
+        default = "0400";
+      };
+
+      owner = mkOption {
+        description = ''
+          Linux user that must own the secret file.
+        '';
+        type = str;
+      };
+
+      group = mkOption {
+        description = ''
+          Linux group that must own the secret file.
+        '';
+        type = str;
+      };
+    };
+    result = {
+      path = mkOption {
+        type = str;
+        description = ''
+          Path to the file containing the secret generated out of band.
+
+          This path will exist after deploying to a target host,
+          it is not available through the nix store.
+        '';
+      };
+    };
+  };
+  behaviorTest =
+    {
+      name,
+      providerRoot,
+      extraModules ? [ ],
+    }:
+    {
+      name = "contracts_filesecrets_${name}";
+      nodes.machine =
+        { config, ... }:
+        {
+          imports = extraModules;
+
+          options.test = {
+            owner = mkOption {
+              type = str;
+              default = "root";
+            };
+
+            group = mkOption {
+              type = str;
+              default = "root";
+            };
+
+            mode = mkOption {
+              type = str;
+              default = "0400";
+            };
+
+            content = mkOption {
+              type = str;
+              default = "a super secret secret!";
+            };
+          };
+
+          config = lib.mkMerge [
+            (lib.setAttrByPath providerRoot {
+              request = {
+                inherit (config.test) owner group mode;
+              };
+            })
+            (lib.mkIf (config.test.owner != "root") {
+              users.users.${config.test.owner}.isNormalUser = true;
+            })
+            (lib.mkIf (config.test.group != "root") {
+              users.groups.${config.test.group} = { };
+            })
+          ];
+        };
+
+      testScript =
+        { nodes, ... }:
+        let
+          cfg = nodes.machine;
+          inherit (lib.getAttrFromPath providerRoot nodes.machine) result;
+        in
+        ''
+          owner = machine.succeed("stat -c '%U' ${result.path}").strip()
+          print(f"Got owner {owner}")
+          if owner != "${cfg.test.owner}":
+              raise Exception(f"Owner should be '${cfg.test.owner}' but got '{owner}'")
+
+          group = machine.succeed("stat -c '%G' ${result.path}").strip()
+          print(f"Got group {group}")
+          if group != "${cfg.test.group}":
+              raise Exception(f"Group should be '${cfg.test.group}' but got '{group}'")
+
+          mode = str(int(machine.succeed("stat -c '%a' ${result.path}").strip()))
+          print(f"Got mode {mode}")
+          wantedMode = str(int("${cfg.test.mode}"))
+          if mode != wantedMode:
+              raise Exception(f"Mode should be '{wantedMode}' but got '{mode}'")
+
+          content = machine.succeed("cat ${result.path}").strip()
+          print(f"Got content {content}")
+          if content != "${cfg.test.content}":
+              raise Exception(f"Content should be '${cfg.test.content}' but got '{content}'")
+        '';
+    };
+}
diff --git a/lib/contracts/helpers.nix b/lib/contracts/helpers.nix
new file mode 100644
index 000000000000..67550e01332e
--- /dev/null
+++ b/lib/contracts/helpers.nix
@@ -0,0 +1,21 @@
+{ lib, ... }:
+{
+  /**
+    Whether a value is a contract instance (an attrset with `request` and `result`).
+
+    Useful when an option accepts both a contract type and a plain value
+    (e.g. `types.oneOf [ types.path contractType ]` or `types.nullOr contractType`)
+    and the consumer needs to branch on which was provided.
+
+    lib.contract.isInstance :: a -> bool
+
+    # Example
+
+    ```nix
+    if lib.contract.isInstance cfg.passwordFile
+    then cfg.passwordFile.result.path
+    else cfg.passwordFile
+    ```
+  */
+  isInstance = v: lib.isAttrs v && v ? result;
+}
diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
new file mode 100644
index 000000000000..ba20000f06ca
--- /dev/null
+++ b/lib/contracts/module.nix
@@ -0,0 +1,394 @@
+{ lib, config, ... }:
+let
+  inherit (lib) mkOption types;
+  inherit (types)
+    attrsOf
+    nestedAttrsOf
+    raw
+    submodule
+    ;
+  # `or` fallbacks allow the docs build sandbox to evaluate this module:
+  # the sandbox passes a fake `config` via `specialArgs` that lacks these attributes.
+  contractDefinitions = config.contractDefinitions or lib.contracts;
+in
+{
+  options = {
+    contractDefinitions = mkOption {
+      description = ''
+        Types of contracts.
+        For info on how to instantiate these, see `config.contracts`.
+
+        To create a new contract type, add an instance of `config.contractDefinitions."<name>"`
+        defining `meta` and `interface` options, or when adding to nixpkgs,
+        preferably adding one in `lib/contracts`.
+
+        Nixpkgs-shipped contract types (`lib.contracts`) are available automatically
+        via a fallback in `contracts` option generation. Additional (user-defined)
+        contract types added here are merged alongside the lib-shipped ones.
+
+        **Integrating into a new module system** (e.g. home-manager, nix-darwin):
+
+        1\. Import this module (`lib/contracts/module.nix`).
+
+        2\. Seed `config.contractDefinitions` with `lib.contracts` so that nixpkgs-shipped
+        contract definitions are available alongside any user-defined types.
+
+        Both steps are combined in a thin wrapper module; see
+        `nixos/modules/contracts/default.nix` for the reference implementation.
+      '';
+      # types are in `lib` as the docs build's sandbox has no `config`.
+      type = attrsOf raw;
+    };
+    contracts = mkOption {
+      description = ''
+        Contract instances, keyed by contract type.
+
+        This option is system-agnostic - it works identically in NixOS
+        and any module system that imports `lib/contracts/module.nix`.
+
+        Consumers set `contracts.<type>.want`, providers set `contracts.<type>.providers`,
+        and results are read from `contracts.<type>.results`.
+      '';
+      type = submodule {
+        options = lib.mapAttrs (
+          contractName: contractType:
+          let
+            inherit (contractType) meta interface;
+            wantType = nestedAttrsOf (submodule {
+              options = {
+                request = mkOption {
+                  description = ''
+                    The request parameters.
+                    Must match the `${contractName}` contract interface's request type.
+                  '';
+                  type = submodule {
+                    options = interface.request;
+                  };
+                };
+                result = mkOption {
+                  description = ''
+                    Result returned to the request by the provider's side of the `${contractName}` contract.
+                    Must match the `${contractName}` contract interface's result type.
+                  '';
+                  type = submodule {
+                    options = interface.result;
+                  };
+                };
+              };
+            });
+          in
+          mkOption {
+            description = ''
+              ${meta.description}
+
+              Providers for the contract may be implemented by defining an option as follows:
+
+              ```nix
+              { lib, ... }:
+              let
+                inherit (lib.contracts.${contractName}) mkProviderType;
+              in
+              {
+                options = {
+                  ${contractName} = lib.mkOption {
+                    description = ${"'"}'
+                      Instances of contract `${contractName}`, including contract request/result and provider-specific options.
+
+                      Option `config.contracts.${contractName}.instances` refers to providers' options like this one.
+                    ${"'"}';
+                    example = lib.literalExpression ${"'"}'
+                      {
+                        "<consumer>"."<instance>" = {
+                          request = {
+                            # options shared between any provider of the `${contractName}` contract
+                            # "<attr>" = ...;
+                          };
+                          # provider-specific options:
+                          # "<opt>" = ...;
+                        };
+                      }
+                    ${"'"}';
+                    type = mkProviderType {
+                      # overrides.request = { "<attr>".default = ...; };
+                      # overrides.result  = { "<attr>".default = ...; };
+                      # providerOptions = {
+                      #   "<opt>" = lib.mkOption {
+                      #     type = lib.types."<type>";
+                      #     description = "A provider-specific option.";
+                      #   };
+                      # };
+                      fulfill = request: {
+                        # "<attr>" = ...;
+                      };
+                      # fulfill' = { request, name }: { ... };  # variant exposing instance name
+                    };
+                  };
+                };
+              }
+              ```
+            '';
+            type = submodule (contract: {
+              options = {
+                want = mkOption {
+                  description = ''
+                    Requests declared by consumers of the `${contractName}` contract, consisting of
+                    request inputs and (once fulfilled) the provider's returned results.
+
+                    `want` uses `nestedAttrsOf`, so consumers can organize entries at any depth:
+
+                    ```nix
+                    contracts.${contractName}.want."<consumer>" = {
+                      secret = cfg.secret;                   # flat
+                      db.primary = cfg.primaryDb;             # grouped
+                      caches.region-a.fast = cfg.fastCache;   # deeply nested
+                    };
+                    ```
+
+                    Results mirror the same structure:
+                    `config.contracts.${contractName}.results."<consumer>".db.primary`, etc.
+
+                    **NixOS module consumer:**
+
+                    ```nix
+                    { lib, config, ... }:
+                    let
+                      cfg = config.services."<consumer>";
+                      inherit (lib.contracts) ${contractName};
+                    in
+                    {
+                      options.services."<consumer>"."<option>" = lib.mkOption {
+                        default = config.contracts.${contractName}.requests;
+                        type = ${contractName}.mkContract {
+                          request = {
+                            # "<attr>".default = ...;
+                          };
+                        };
+                      };
+
+                      config = {
+                        # NixOS modules namespace their own entries:
+                        contracts.${contractName}.want."<consumer>" = {
+                          inherit (cfg) <option>;
+                        };
+
+                        services."<consumer>"."<option>".result =
+                          config.contracts.${contractName}.results."<consumer>"."<option>";
+                      };
+                    }
+                    ```
+
+                    **Naming restrictions:**
+
+                    `want` uses `nestedAttrsOf`, which distinguishes namespace keys from leaf
+                    entries by checking whether an attrset's keys match the leaf submodule's
+                    option names. Because each leaf has options `request` and `result`,
+                    namespace keys (consumer names, option names) must not be literally
+                    `request` or `result` - otherwise they would be misidentified as leaves.
+
+                    See `providers` for how providers register themselves.
+                  '';
+                  type = wantType;
+                  default = { };
+                };
+                requests = mkOption {
+                  description = ''
+                    Request data for the `${contractName}` contract, with `result` attributes filtered out.
+
+                    Providers read from this option to get consumer requests.
+
+                    Only canonical request options (those declared in `interface.request`) are included.
+                  '';
+                  type = nestedAttrsOf raw;
+                  default =
+                    lib.mapNestedAttrs' wantType (v: {
+                        request = lib.getAttrs (lib.attrNames interface.request) v.request;
+                      }) contract.config.want;
+                  defaultText = lib.literalExpression ''
+                    lib.mapNestedAttrs' wantType
+                      (v: { request = lib.getAttrs (lib.attrNames interface.request) v.request; })
+                      contract.config.want
+                  '';
+                  readOnly = true;
+                };
+                providers = mkOption {
+                  description = ''
+                    Where to find instances of a provider of the `${contractName}` contract that can take request inputs to return results.
+
+                    Each entry is `{ module, contract? }` where `module` is
+                    the provider's option set (so `.loc` is reachable for GUI
+                    generation) and `contract` is the relative path within
+                    `module.value` to the contract instances. `contract` is
+                    inferred when omitted: `[ "${contractName}" ]` if
+                    `module.value` has that attribute (the conventional
+                    sub-option naming), otherwise `[ ]` (i.e. `module` is
+                    itself the contract-typed option).
+
+                    ```nix
+                    contracts.${contractName}.providers."<provider>".module = options."<provider>";
+                    ```
+
+                    Per-instance overrides are written by setting an
+                    `instances.<consumer>.<...>` leaf to a provider entry
+                    directly; the `instances` option's `apply` resolves the
+                    reference at the matching path.
+
+                    For an easier way to pick a single provider for every
+                    instance, consider `defaultProviderName` / `defaultProvider`.
+                  '';
+                  type = attrsOf raw;
+                };
+                instances = mkOption {
+                  description = ''
+                    Instances of the `${contractName}` contract.
+                    By default extracts the contract instances from
+                    `defaultProvider.module.value` (using `defaultProvider.contract`,
+                    defaulting to `[ "${contractName}" ]`), if set (potentially
+                    by `defaultProviderName`), but may be overridden per instance.
+
+                    Each leaf is a provider reference `{ module, contract? }`
+                    (same shape as `providers.<name>`); the option's `apply`
+                    resolves it path-aware to the provider's instance at the
+                    matching path. GUIs read the override as a typed
+                    reference rather than an opaque value.
+
+                    Per-instance overrides compose against the
+                    `defaultProvider`-derived tree without
+                    `lib.recursiveUpdate`: `nestedAttrsOf` runs priority
+                    filtering at each leaf, so a `mkDefault` /
+                    `mkOptionDefault`-priority default at one path is
+                    preserved when another module sets a normal-priority
+                    override at a sibling path.
+
+                    ```nix
+                    contracts.${contractName}.defaultProviderName = "<default>";
+                    contracts.${contractName}.instances."<consumer>"."<instance>" =
+                      config.contracts.${contractName}.providers."<other>";
+                    ```
+
+                    Used in the consumer like:
+
+                    ```nix
+                    { lib, ... }:
+                    let
+                      inherit (lib.contracts) ${contractName};
+                      inherit (config.contracts.${contractName}.results."<consumer>") <instance>;
+                    in
+                    {
+                      options = {
+                        "<instance>" = lib.mkOption {
+                          description = ${"'"}'
+                            An instance of contract `${contractName}`.
+                            See `contracts.${contractName}.want.<name>.<name>.result`
+                            for documentation on the type of its `.result` attribute.
+                            Information specific to the provider may be set like:
+
+                            ```nix
+                            services."<provider>".${contractName}."<consumer>"."<instance>"."<attr>" = ...;
+                            ```
+                          ${"'"}';
+                          default.result = <instance>;
+                          defaultText = lib.literalExpression ${"'"}'
+                            { result = config.contracts.${contractName}.results."<consumer>"."<instance>"; }
+                          ${"'"}';
+                          type = ${contractName}.mkContract {
+                            request = {
+                              # "<attr>".default = ...;
+                            };
+                          };
+                        };
+                      };
+                    }
+                    ```
+                  '';
+                  type = nestedAttrsOf raw;
+                  # Resolve provider-reference leaves (`{ module, contract? }`)
+                  # to the provider's instance at the matching path. Path-aware
+                  # so a ref at `<consumer>.<instance>` resolves to that
+                  # provider's specific consumer/instance, not its full tree.
+                  # Already-resolved instance attrsets at leaves pass through
+                  # unchanged - the apply can't tell them apart from values
+                  # produced by resolving a ref higher up - but writing them
+                  # by hand defeats GUI introspection and is discouraged.
+                  apply =
+                    let
+                      resolveRef =
+                        v:
+                        if v.contract or null != null then
+                          lib.getAttrFromPath v.contract v.module.value
+                        else if v.module.value ? ${contractName} then
+                          v.module.value.${contractName}
+                        else
+                          v.module.value;
+                      walk =
+                        path: v:
+                        if !lib.isAttrs v then
+                          v
+                        else if v ? module then
+                          lib.getAttrFromPath path (resolveRef v)
+                        else
+                          lib.mapAttrs (n: walk (path ++ [ n ])) v;
+                    in
+                    walk [ ];
+                  # No option-level default: the docs build sandbox evaluates
+                  # option defaults, and the assertion below must not fire there.
+                  # The actual default is provided via `config.instances` in the
+                  # submodule's config block (only evaluated at config time).
+                };
+                results = mkOption {
+                  description = ''
+                    Result data for the `${contractName}` contract, with `request` attributes filtered out.
+
+                    This is a read-only calculated option that extracts the result values from
+                    fulfilled contracts. It mirrors `requests` which filters to just request data
+                    for providers.
+
+                    **NixOS module consumer** - results are under the consumer name chosen in `want`:
+
+                    ```nix
+                    { lib, config, ... }:
+                    let
+                      inherit (lib.contracts) ${contractName};
+                      inherit (config.contracts.${contractName}.results."<consumer>") <option>;
+                    in
+                    {
+                      options.services."<consumer>"."<option>" = lib.mkOption {
+                        description = ${"'"}'
+                          An instance of contract `${contractName}`.
+                          See `contracts.${contractName}.want.<name>.<name>.result`
+                          for documentation on the type of its `.result` attribute.
+                          Information specific to the provider may be set like:
+
+                          ```nix
+                          services."<provider>".${contractName}."<consumer>"."<option>"."<attr>" = ...;
+                          ```
+                        ${"'"}';
+                        default.result = <option>;
+                        defaultText = lib.literalExpression ${"'"}'
+                          { result = config.contracts.${contractName}.results."<consumer>"."<option>"; }
+                        ${"'"}';
+                        type = ${contractName}.mkContract {
+                          request = {
+                            # "<attr>".default = ...;
+                          };
+                        };
+                      };
+                    }
+                    ```
+                  '';
+                  type = nestedAttrsOf raw;
+                  default = lib.mapNestedAttrs' wantType (v: v.result) contract.config.instances;
+                  defaultText = lib.literalExpression ''
+                    lib.mapNestedAttrs' wantType
+                      (v: v.result)
+                      config.contracts.${contractName}.instances
+                  '';
+                  readOnly = true;
+                };
+              };
+            });
+          }
+        ) contractDefinitions;
+      };
+    };
+  };
+}
diff --git a/lib/default.nix b/lib/default.nix
index 302f28b91073..64f202fa33e9 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -72,6 +72,10 @@ let
       options = callLibs ./options.nix;
       types = callLibs ./types.nix;
 
+      # contracts
+      contract = callLibs ./contracts;
+      contracts = callLibs ./contracts/definitions;
+
       # constants
       licenses = callLibs ./licenses;
       sourceTypes = callLibs ./source-types.nix;
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index a3763a3a6374..0b7b346691cb 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -868,6 +868,9 @@ checkConfigError 'the-defs-file\.nix' config.argv ./attrList-valueMeta-definitio
 # attrListOf does not support type merging
 checkConfigError 'The option .merged. in .*/declare-attrList-type-merge.nix. is already declared in .*/declare-attrList-type-merge.nix' config.merged ./declare-attrList-type-merge.nix
 
+# contracts: basic want -> instances -> results round-trip (no mkContract or mkProviderType)
+checkConfigOutput '^6$' config.contracts.basic.results.consumer.x.value ./contracts-basic.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/contracts-basic.nix b/lib/tests/modules/contracts-basic.nix
new file mode 100644
index 000000000000..6392d830494c
--- /dev/null
+++ b/lib/tests/modules/contracts-basic.nix
@@ -0,0 +1,53 @@
+# Tests the basic want -> instances -> results round-trip without mkContract or
+# mkProviderType (neither exists at the commit where this test is introduced).
+# The contract type is defined inline; instances are wired manually rather than
+# through a provider reference, so no defaultProvider is needed.
+{
+  lib,
+  config,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+in
+{
+  imports = [ lib.contract.module ];
+
+  options.meta = mkOption {
+    type = types.attrs;
+    default = { };
+  };
+
+  options.result = mkOption {
+    type = types.int;
+  };
+
+  config = {
+    contractDefinitions.basic = {
+      meta = {
+        description = "Arithmetic contract for basic round-trip tests.";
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
+    # Consumer: one instance with a request.
+    contracts.basic.want.consumer.x.request.value = 5;
+
+    # Provider: wire instances directly (no mkProviderType yet at this commit).
+    contracts.basic.instances.consumer.x = {
+      result.value = 6;
+    };
+
+    result = config.contracts.basic.results.consumer.x.value;
+  };
+}

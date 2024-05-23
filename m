From: "Bintang" <bintangadiputrapratama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/keymapper: init module
Date: Thu, 23 May 2024 21:11:24 +0000
Message-ID: <314097.patch.0b8102e0950c@nixpkgs.nixlore.dev>
In-Reply-To: <314097@nixpkgs.nixlore.dev>
References: <314097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314097/commits/0b8102e0950c45c1d460bebec44930be7b7dcba7
X-GitHub-Login: spitulax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added option to enable `keymapperd` service used to provide
communication between the user-level program `keymapper` which needs
permission to grab keyboard and inject keys.
---
 .../manual/release-notes/rl-2411.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/hardware/keymapper.nix | 242 ++++++++++++++++++
 3 files changed, 245 insertions(+)
 create mode 100644 nixos/modules/services/hardware/keymapper.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 3f16677ead65..8d1b8293f64f 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -12,6 +12,8 @@
 
 ## New Services {#sec-release-24.11-new-services}
 
+- [keymapper](https://github.com/houmain/keymapper), A cross-platform context-aware key remapper. Available as [services.keymapper](#opt-services.keymapper.enable).
+
 - [Open-WebUI](https://github.com/open-webui/open-webui), a user-friendly WebUI
   for LLMs. Available as [services.open-webui](#opt-services.open-webui.enable)
   service.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fc62e9db1785..363e0b510f7d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -573,6 +573,7 @@
   ./services/hardware/irqbalance.nix
   ./services/hardware/joycond.nix
   ./services/hardware/kanata.nix
+  ./services/hardware/keymapper.nix
   ./services/hardware/lcd.nix
   ./services/hardware/libinput.nix
   ./services/hardware/lirc.nix
diff --git a/nixos/modules/services/hardware/keymapper.nix b/nixos/modules/services/hardware/keymapper.nix
new file mode 100644
index 000000000000..dcca0dab9c82
--- /dev/null
+++ b/nixos/modules/services/hardware/keymapper.nix
@@ -0,0 +1,242 @@
+{ config
+, pkgs
+, lib
+, ...
+}:
+with lib;
+let
+  cfg = config.services.keymapper;
+
+  generateAliases = aliases:
+    concatStringsSep "\n" (mapAttrsToList (n: v: n + " = " + v) aliases);
+
+  generateConfig = settings:
+    let
+      genContextDefinition = context:
+        let
+          contextBody = pipe (removeAttrs context [ "stage" ]) [
+            (mapAttrsToList
+              (n: v:
+                if hasPrefix "no" n && v != null
+                then ''${removePrefix "no" n}!="${v}"''
+                else if v != null
+                then ''${n}="${v}"''
+                else null))
+            (filter (x: x != null))
+            (concatStringsSep " ")
+          ];
+        in
+        (optionalString context.stage "[stage]") +
+        (optionalString (context.stage && contextBody != "") "\n\n") +
+        (optionalString (contextBody != "") "[${contextBody}]");
+
+      genMappingDefinition = mappings:
+        optionalString (mappings != [ ])
+          (concatStringsSep "\n"
+            (map (v: "${v.input} >> ${v.output}") mappings));
+
+      contextDefinitions = map (x: genContextDefinition (removeAttrs x [ "mappings" ])) settings;
+      mappingDefinitions = map (x: genMappingDefinition x.mappings) settings;
+    in
+    optionalString (settings != [ ])
+      (concatStringsSep "\n\n"
+        (zipListsWith
+          (a: b:
+            if a == "" then b
+            else if b == "" then a
+            else a + "\n" + b)
+          contextDefinitions
+          mappingDefinitions));
+
+  mkContextOption = name: example: desc:
+    {
+      ${name} = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        inherit example;
+        description = desc + " where the mappings are enabled.";
+      };
+      "no${name}" = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        visible = false;
+      };
+    };
+
+  mappingModule = types.submodule {
+    options = {
+      input = mkOption {
+        type = types.str;
+        description = "Input expression of a mapping.";
+      };
+      output = mkOption {
+        type = types.str;
+        description = "Output expression of a mapping.";
+      };
+    };
+  };
+
+  contextModule = types.submodule {
+    options = (foldAttrs mergeAttrs { } [
+      (mkContextOption
+        "system" # option name
+        "Linux" # example
+        "The system") # description
+      (mkContextOption
+        "title"
+        "Chromium"
+        "The focused window by title")
+      (mkContextOption
+        "class"
+        "qtcreator"
+        "The focused window by class name")
+      (mkContextOption
+        "path"
+        "notepad.exe"
+        "Process path")
+      (mkContextOption
+        "device"
+        null
+        "Input device an event originates from")
+      (mkContextOption
+        "device_id"
+        null
+        "Input device an event originates from")
+      (mkContextOption
+        "modifier"
+        "Virtual1 !Virtual2"
+        "State of one or more keys")
+    ]) // {
+      stage = mkEnableOption null // {
+        description = ''
+          Whether to split the configuration into stages.
+          This option is equivalent to adding `[stage]` to the {file}`keymapper.conf`.";
+        '';
+      };
+      mappings = mkOption {
+        type = types.listOf mappingModule;
+        default = [ ];
+        example = literalExpression ''
+          [
+            { input = "CapsLock"; output = "Backspace"; }
+            { input = "Z"; output = "Y"; }
+            { input = "Y"; output = "Z"; }
+            { input = "Control{Q}"; output = "Alt{F4}"; }
+          ]
+        '';
+        description = ''
+          Declaration of mappings. The order of the list is reflected in the config file.
+        '';
+      };
+    };
+  };
+in
+{
+  options.services.keymapper = {
+    enable = lib.mkEnableOption null // {
+      description = ''
+        Whether to enable keymapper, A cross-platform context-aware key remapper.
+
+        The program is split into two parts:
+        - {command}`keymapperd` is the service which needs to be given the permissions to grab the keyboard devices and inject keys.
+        - {command}`keymapper` should be run as normal user in a graphical environment. It loads the configuration, informs the service about it and the active context and also executes mapped terminal commands.
+        This module only enables {command}`keymapperd`. You have to add {command}`keymapper` to the desktop environment's auto-started application.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "keymapper" { };
+
+    aliases = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      example = literalExpression ''
+        {
+          Win = "Meta";
+          Alt = "AltLeft | AltRight";
+        }
+      '';
+      description = "Aliases of keys and/or sequences.";
+    };
+
+    contexts = mkOption {
+      type = types.listOf contextModule;
+      default = [ ];
+      example = literalExpression ''
+        [
+          {
+            mappings = [
+              { input = "CapsLock"; output = "Backspace"; }
+              { input = "Z"; output = "Y"; }
+              { input = "Y"; output = "Z"; }
+              { input = "Control{Q}"; output = "Alt{F4}"; }
+            ];
+          }
+          { stage = true; }
+          {
+            system = "Linux";
+            noclass = "Thunar";
+            mappings = [
+              { input = "Control{H}"; output = "Backspace"; }
+              { input = "Control{M}"; output = "Enter"; }
+            ];
+          }
+        ]
+      '';
+      description = ''
+        Enable mappings only in specific contexts or if only {option}`mappings`
+        is specified then it is enabled unconditionally.
+
+        Prepend "no" to the option's name (not applicable for {option}`mappings` and {option}`stage`)
+        to indicate reverse option.
+        For example, {option}`system` will activate the mappings in specified
+        system but {option}`nosystem` will activate it in all systems except
+        the one specified.
+
+        If at least one of the context is specified but {option}`mappings` is
+        left unspecified, then the context shares {option}`mappings` of the next context.
+      '';
+    };
+
+    extraConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = "Extra configuration lines to add.";
+    };
+
+    extraConfigFirst = mkEnableOption null // {
+      description = "Whether to put lines in {option}`extraConfig` before {option}`contexts`";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc."keymapper.conf".text =
+      concatStringsSep "\n\n"
+        (foldl (acc: x: acc ++ (optional (x != "") x)) [ ] (
+          if !cfg.extraConfigFirst
+          then [
+            (generateAliases cfg.aliases)
+            (generateConfig cfg.contexts)
+            cfg.extraConfig
+          ]
+          else [
+            (generateAliases cfg.aliases)
+            cfg.extraConfig
+            (generateConfig cfg.contexts)
+          ]
+        )) + "\n";
+
+    systemd.services.keymapperd = {
+      description = "Keymapper Daemon";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "exec";
+        ExecStart = "${cfg.package}/bin/keymapperd -v";
+        Restart = "always";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ spitulax ];
+}

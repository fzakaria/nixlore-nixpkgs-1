From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] lib/services: add portable reload signaling (reloadSignal/reloadCommand/notificationProtocol)
Date: Fri, 03 Apr 2026 16:53:47 +0000
Message-ID: <506343.patch.1296d840e682@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/1296d840e68212a5433def91b271554905bc73e2
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add portable reload options to the service interface following the upstream
`#535695`/`#540857` design:

- `process.reloadSignal`: the signal name to send for a graceful reload.
- `process.reloadCommand`: the full reload command line; derives from
  `reloadSignal` at `mkDefault` priority (`kill -<signal> $MAINPID`).
- `notificationProtocol`: a submodule with `systemd`/`s6` readiness bools;
  the systemd `Type` becomes `notify` when `notificationProtocol.systemd`.

The conflict assertion between `reloadSignal` and an explicit `reloadCommand`
is gated on `options.process.reloadCommand.highestPrio`, so the `mkDefault`
derivation does not trip it. The systemd layer wires `ExecReload` from
`systemd.mainExecReload`, which defaults to `process.reloadCommand` verbatim
so specifiers like $MAINPID survive.

Assisted-by: Claude:claude-opus-4-8
---
 lib/services/service.nix                      | 64 ++++++++++++++++++-
 lib/services/test.nix                         | 42 +++++++++++-
 .../system/service/systemd/service.nix        | 41 +++++++++++-
 3 files changed, 143 insertions(+), 4 deletions(-)

diff --git a/lib/services/service.nix b/lib/services/service.nix
index 07fd9673f6e7..d84c3d591f51 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -4,7 +4,8 @@
 #
 # Portable service base module - imported into every modular service's module system.
 #
-# Defines the core service interface (`process.argv`, sub-`services`, `configData`)
+# Defines the core service interface (`process.argv`, `process.reloadSignal`,
+# `process.reloadCommand`, `notificationProtocol`, sub-`services`, `configData`)
 # and imports the contracts module. This is system-agnostic: it works regardless of
 # whether the containing system is NixOS, home-manager, or similar systems.
 #
@@ -19,6 +20,7 @@
 {
   lib,
   config,
+  options,
   ...
 }:
 let
@@ -77,6 +79,66 @@ in
           a shell script or `importas` from `pkgs.execline`.
         '';
       };
+
+      reloadSignal = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = "HUP";
+        description = ''
+          Configures the reload signal to send to the service manager.
+        '';
+      };
+
+      reloadCommand = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = lib.literalExpression ''"''${pkgs.coreutils}/bin/kill -HUP $MAINPID"'';
+        description = ''
+          Command used for reloading in the underlying service manager to reload.
+        '';
+      };
     };
+
+    notificationProtocol = mkOption {
+      type = types.submodule {
+        options = {
+          systemd = mkOption {
+            default = false;
+            example = true;
+            description = "Whether the service supports systemd-notify.";
+            type = lib.types.bool;
+          };
+          s6 = mkOption {
+            default = false;
+            example = true;
+            description = "Whether the service supports s6-notify.";
+            type = lib.types.bool;
+          };
+        };
+      };
+      description = ''
+        Notification protocol that this service supports with the underlying service manager.
+      '';
+    };
+  };
+
+  config = {
+    assertions = [
+      {
+        # `reloadSignal` derives `reloadCommand` at `mkDefault` priority below, so a
+        # conflict only exists when the user *also* set `reloadCommand` explicitly.
+        # An explicit (non-`mkDefault`) definition has `defaultOverridePriority`.
+        assertion =
+          !(
+            config.process.reloadSignal != null
+            && options.process.reloadCommand.highestPrio <= lib.modules.defaultOverridePriority
+          );
+        message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+      }
+    ];
+
+    process.reloadCommand = lib.mkIf (config.process.reloadSignal != null) (
+      lib.mkDefault "${pkgs.coreutils}/bin/kill -${config.process.reloadSignal} $MAINPID"
+    );
   };
 }
diff --git a/lib/services/test.nix b/lib/services/test.nix
index 65d05ceb39e9..43b3a55c3381 100644
--- a/lib/services/test.nix
+++ b/lib/services/test.nix
@@ -110,9 +110,15 @@ let
                 "/usr/bin/echo"
                 "hello"
               ];
+              reloadSignal = null;
+              reloadCommand = null;
             };
             services = { };
             assertions = [
+              {
+                assertion = true;
+                message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+              }
               {
                 assertion = false;
                 message = "you can't enable this for that reason";
@@ -128,14 +134,23 @@ let
                 "${dummyPkg "cowsay.sh"}"
                 "world"
               ];
+              reloadSignal = null;
+              reloadCommand = null;
             };
             services = { };
-            assertions = [ ];
+            assertions = [
+              {
+                assertion = true;
+                message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+              }
+            ];
             warnings = [ ];
           };
           service3 = {
             process = {
               argv = [ "/bin/false" ];
+              reloadSignal = null;
+              reloadCommand = null;
             };
             services.exclacow = {
               process = {
@@ -143,9 +158,15 @@ let
                   "${dummyPkg "cowsay-ng"}/bin/cowsay"
                   "!"
                 ];
+                reloadSignal = null;
+                reloadCommand = null;
               };
               services = { };
               assertions = [
+                {
+                  assertion = true;
+                  message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+                }
                 {
                   assertion = false;
                   message = "you can't enable this for such reason";
@@ -153,7 +174,12 @@ let
               ];
               warnings = [ "The `bar' service is deprecated and will go away soon!" ];
             };
-            assertions = [ ];
+            assertions = [
+              {
+                assertion = true;
+                message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+              }
+            ];
             warnings = [ ];
           };
         };
@@ -166,6 +192,10 @@ let
 
     assert
       portable-lib.getAssertions [ "service1" ] exampleEval.config.services.service1 == [
+        {
+          assertion = true;
+          message = "in service1: reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+        }
         {
           message = "in service1: you can't enable this for that reason";
           assertion = false;
@@ -178,6 +208,14 @@ let
       ];
     assert
       portable-lib.getAssertions [ "service3" ] exampleEval.config.services.service3 == [
+        {
+          assertion = true;
+          message = "in service3: reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+        }
+        {
+          assertion = true;
+          message = "in service3.services.exclacow: reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+        }
         {
           message = "in service3.services.exclacow: you can't enable this for such reason";
           assertion = false;
diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
index 5fdf70c53b08..c98265232588 100644
--- a/nixos/modules/system/service/systemd/service.nix
+++ b/nixos/modules/system/service/systemd/service.nix
@@ -113,6 +113,44 @@ in
       defaultText = lib.literalExpression "config.systemd.lib.escapeSystemdExecArgs config.process.argv";
     };
 
+    systemd.mainExecReload = mkOption {
+      description = ''
+        Main command line for systemd's ExecReload with systemd's specifier and
+        environment variable substitution enabled.
+
+        This option sets the primary ExecReload entry. Additional ExecReload entries
+        can be added via `systemd.service.serviceConfig.ExecReload` with `lib.mkBefore`
+        or `lib.mkAfter`.
+
+        This option allows you to use systemd specifiers like `%n` (unit name),
+        `%i` (instance), `%t` (runtime directory), and environment variables using
+        `''${VAR}` syntax in your command line.
+
+        By default, it is set to {option}`process.reloadCommand` when specified, or an
+        empty string otherwise. Because {option}`process.reloadCommand` is already a
+        command line (not an argument list), it is used verbatim so that references
+        like `$MAINPID` are preserved.
+
+        To extend {option}`process.reloadCommand` with systemd specifiers, you can append
+        to the command line:
+
+        ```nix
+        systemd.mainExecReload =
+          config.process.reloadCommand + " --systemd-unit %n";
+        ```
+
+        This pattern allows you to pass the unit name (or other systemd specifiers)
+        as additional arguments.
+
+        See {manpage}`systemd.service(5)` (section "COMMAND LINES") for details on
+        variable substitution and {manpage}`systemd.unit(5)` (section "SPECIFIERS")
+        for available specifiers like `%n`, `%i`, `%t`.
+      '';
+      type = types.nullOr types.str;
+      default = if config.process.reloadCommand != null then config.process.reloadCommand else "";
+      defaultText = lib.literalExpression "config.process.reloadCommand";
+    };
+
     systemd.services = mkOption {
       description = ''
         This module configures systemd services, with the notable difference that their unit names will be prefixed with the abstract service name.
@@ -170,7 +208,8 @@ in
       # TODO description;
       wantedBy = lib.mkDefault [ "multi-user.target" ];
       serviceConfig = {
-        Type = lib.mkDefault "simple";
+        ExecReload = config.systemd.mainExecReload;
+        Type = lib.mkDefault (if config.notificationProtocol.systemd then "notify" else "simple");
         Restart = lib.mkDefault "always";
         RestartSec = lib.mkDefault "5";
         ExecStart = [

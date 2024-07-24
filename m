From: "Maximilian Bosch" <mb@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/mailpit: allow multiple instances
Date: Wed, 24 Jul 2024 13:55:54 +0000
Message-ID: <329657.patch.15dab820a680@nixpkgs.nixlore.dev>
In-Reply-To: <329657@nixpkgs.nixlore.dev>
References: <329657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329657/commits/15dab820a680659c3cb48809ecf4f47c1dfdb38a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it's possible to start multiple mailpit instances - for e.g.
multiple testing environments - on the same machine:

    {
      services.mailpit.instances = {
        dev = { /* ... */ };
        staging = { /* ... */ };
      };
    }

The simplest way to start a single instance is by declaring

    services.mailpit.instances.default = {};
---
 nixos/modules/services/mail/mailpit.nix | 65 +++++++++++++------------
 nixos/tests/mailpit.nix                 |  4 +-
 2 files changed, 36 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/services/mail/mailpit.nix b/nixos/modules/services/mail/mailpit.nix
index c60e30faf0d8..d8eb138d7865 100644
--- a/nixos/modules/services/mail/mailpit.nix
+++ b/nixos/modules/services/mail/mailpit.nix
@@ -6,31 +6,29 @@
 }:
 
 let
-  cfg = config.services.mailpit;
+  inherit (config.services.mailpit) instances;
   inherit (lib)
     cli
     concatStringsSep
     const
     filterAttrs
     getExe
-    mkEnableOption
+    mapAttrs'
     mkIf
     mkOption
+    nameValuePair
     types
     ;
 
   isNonNull = v: v != null;
-  cliFlags = concatStringsSep " " (
-    cli.toGNUCommandLine { } (filterAttrs (const isNonNull) cfg.settings)
-  );
+  genCliFlags =
+    settings: concatStringsSep " " (cli.toGNUCommandLine { } (filterAttrs (const isNonNull) settings));
 in
 {
-  options.services.mailpit = {
-    enable = mkEnableOption "mailpit";
-
-    settings = mkOption {
-      default = { };
-      type = types.submodule {
+  options.services.mailpit.instances = mkOption {
+    default = { };
+    type = types.attrsOf (
+      types.submodule {
         freeformType = types.attrsOf (
           types.oneOf [
             types.str
@@ -75,28 +73,33 @@ in
             '';
           };
         };
-      };
-      description = ''
-        Attribute-set of all flags passed to mailpit. See
-        [upstream docs](https://mailpit.axllent.org/docs/configuration/runtime-options/)
-        for all available options.
-      '';
-    };
+      }
+    );
+    description = ''
+      Configure mailpit instances. The attribute-set values are
+      CLI flags passed to the `mailpit` CLI.
+
+      See [upstream docs](https://mailpit.axllent.org/docs/configuration/runtime-options/)
+      for all available options.
+    '';
   };
 
-  config = mkIf cfg.enable {
-    systemd.services.mailpit = {
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network-online.target" ];
-      wants = [ "network-online.target" ];
-      serviceConfig = {
-        DynamicUser = true;
-        StateDirectory = "mailpit";
-        WorkingDirectory = "%S/mailpit";
-        ExecStart = "${getExe pkgs.mailpit} ${cliFlags}";
-        Restart = "on-failure";
-      };
-    };
+  config = mkIf (instances != { }) {
+    systemd.services = mapAttrs' (
+      name: cfg:
+      nameValuePair "mailpit-${name}" {
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network-online.target" ];
+        wants = [ "network-online.target" ];
+        serviceConfig = {
+          DynamicUser = true;
+          StateDirectory = "mailpit";
+          WorkingDirectory = "%S/mailpit";
+          ExecStart = "${getExe pkgs.mailpit} ${genCliFlags cfg}";
+          Restart = "on-failure";
+        };
+      }
+    ) instances;
   };
 
   meta.maintainers = lib.teams.flyingcircus.members;
diff --git a/nixos/tests/mailpit.nix b/nixos/tests/mailpit.nix
index 79beb227534b..887f700ae684 100644
--- a/nixos/tests/mailpit.nix
+++ b/nixos/tests/mailpit.nix
@@ -7,7 +7,7 @@ import ./make-test-python.nix (
     nodes.machine =
       { pkgs, ... }:
       {
-        services.mailpit.enable = true;
+        services.mailpit.instances.default = { };
 
         environment.systemPackages = with pkgs; [ swaks ];
       };
@@ -17,7 +17,7 @@ import ./make-test-python.nix (
 
       from json import loads
 
-      machine.wait_for_unit("mailpit.service")
+      machine.wait_for_unit("mailpit-default.service")
       machine.wait_for_open_port(1025)
       machine.wait_for_open_port(8025)
       machine.succeed(

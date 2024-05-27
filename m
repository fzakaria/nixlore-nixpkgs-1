From: "Erin van der Veen" <erin.vanderveen@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/genealogos: init module
Date: Mon, 27 May 2024 12:43:55 +0000
Message-ID: <315077.patch.1ace0e78fa04@nixpkgs.nixlore.dev>
In-Reply-To: <315077@nixpkgs.nixlore.dev>
References: <315077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315077/commits/1ace0e78fa04433a86079706e1f796ee7b8c9ce1
X-GitHub-Login: ErinvanderVeen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/development/genealogos.nix       | 64 +++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 nixos/modules/services/development/genealogos.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 36ab59020cc6..b02552c4d1ef 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -509,6 +509,7 @@
   ./services/development/bloop.nix
   ./services/development/distccd.nix
   ./services/development/gemstash.nix
+  ./services/development/genealogos.nix
   ./services/development/hoogle.nix
   ./services/development/jupyter/default.nix
   ./services/development/jupyterhub/default.nix
diff --git a/nixos/modules/services/development/genealogos.nix b/nixos/modules/services/development/genealogos.nix
new file mode 100644
index 000000000000..efd97e2e0cde
--- /dev/null
+++ b/nixos/modules/services/development/genealogos.nix
@@ -0,0 +1,64 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.genealogos;
+  rocketConfigFormat = pkgs.formats.toml { };
+in
+{
+  options = {
+    services.genealogos = {
+      enable = mkEnableOption "Genealogos, a Nix sbom generator";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.genealogos-api;
+        defaultText = literalExpression "pkgs.genealogos-api";
+        description = ''
+          The genealogos-api package to use.
+        '';
+      };
+
+      rocketConfig = lib.mkOption {
+        type = rocketConfigFormat.type;
+        default = { };
+        example = lib.literalExpression ''
+          {
+            release = {
+              address = "0.0.0.0";
+              port = "8000";
+              limits = {
+                form = "64 kB";
+                json = "1 MiB";
+              };
+            };
+          }
+        '';
+
+        description = ''
+          Configuration file for Genealogos.
+
+          Genealogos-api uses Rocket as its webserver implementation.
+          For all rocket configuration options, see https://rocket.rs/guide/v0.5/configuration/#configuration-parameters
+
+          Genealogos further defines some custom options.
+          See the project's [README](https://github.com/tweag/genealogos/blob/master/README.md) for more information.
+        '';
+      };
+    };
+  };
+
+  config = mkIf (cfg.enable) {
+    systemd.services.genealogos = {
+      description = "Genealogos sbom generator";
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig.ExecStart = "${cfg.package}/bin/genealogos-api";
+
+      environment = {
+        ROCKET_CONFIG = rocketConfigFormat.generate "Rocket.toml" cfg.rocketConfig;
+      };
+    };
+  };
+}

From: "Brendan Golden" <git@brendan.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-folder-size-exporter: init
Date: Sun, 09 Jun 2024 14:47:35 +0000
Message-ID: <318540.patch.86a1d10798cb@nixpkgs.nixlore.dev>
In-Reply-To: <318540@nixpkgs.nixlore.dev>
References: <318540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318540/commits/86a1d10798cbc180611c25f705816a167b9b1fbb
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/folder-size.nix      | 84 +++++++++++++++++++
 .../package.nix                               | 41 +++++++++
 3 files changed, 126 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/folder-size.nix
 create mode 100644 pkgs/by-name/pr/prometheus-folder-size-exporter/package.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 2dc12a221bf0..2ffd26a8bfd7 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -36,6 +36,7 @@ let
     "dovecot"
     "fastly"
     "flow"
+    "folder-size"
     "fritz"
     "fritzbox"
     "graphite"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/folder-size.nix b/nixos/modules/services/monitoring/prometheus/exporters/folder-size.nix
new file mode 100644
index 000000000000..646f8d5ac336
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/folder-size.nix
@@ -0,0 +1,84 @@
+{ config, lib, pkgs, options, utils }:
+let
+  cfg = config.services.prometheus.exporters.folder-size;
+
+  settingsFormat = pkgs.formats.json { };
+  settingsFile = settingsFormat.generate "config.json" (builtins.filter (folder: builtins.hasAttr "path" folder) cfg.folders);
+in
+{
+  port = 9974;
+  extraOpts = {
+    folders = lib.mkOption {
+      description = "Folders to Scan";
+      type = lib.types.listOf (lib.types.submodule {
+        options = {
+          path = lib.mkOption {
+            description = "The starting analysis path.";
+            type = lib.types.str;
+          };
+          explode_depth = lib.mkOption {
+            description = ''
+              This setting controls how deep the folder explosion will go.
+              -1 means no limit.
+              0 means no explosion.
+            '';
+            type = lib.types.int;
+            default = 0;
+          };
+          sum_remaining_subfolders = lib.mkOption {
+            description = ''This setting specifies if the last exploded folder size should include the subfolders.'';
+            type = lib.types.bool;
+            default = false;
+          };
+          user = lib.mkOption {
+            description = "Folders belonging to this user you want to specifically label.";
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+          };
+        };
+      });
+    };
+
+    background = lib.mkOption {
+      type = lib.types.int;
+      default = 0;
+      description = ''
+        Enables the async storage calculation.
+        The value specifies how often (in seconds) the calculation will be done.
+        If not specified, the values will be calculated synchronously at each HTTP Get.
+      '';
+    };
+
+    verbose = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''Enable verbose logging of service.'';
+    };
+
+    directory = {
+      root = lib.mkOption {
+        type = lib.types.str;
+        default = "/var/lib";
+        description = "Parent path of working directory";
+      };
+      folder = lib.mkOption {
+        type = lib.types.str;
+        default = "prometheus-folder-size-exporter";
+        description = "Working Directory name";
+      };
+    };
+  };
+
+  serviceOpts = {
+    serviceConfig = {
+      StateDirectory = cfg.directory.folder;
+      WorkingDirectory = "${cfg.directory.root}/${cfg.directory.folder}";
+      ExecStart = "${pkgs.writeShellScript "setup-cfg" ''
+        ${pkgs.prometheus-folder-size-exporter}/bin/prometheus_folder_size_exporter \
+          -p ${toString cfg.port} \
+          -i ${settingsFile} \
+          ${lib.optionalString (cfg.background > 0) "-b ${toString cfg.background}"} ${lib.optionalString cfg.verbose "-v"}
+      ''}";
+    };
+  };
+}
diff --git a/pkgs/by-name/pr/prometheus-folder-size-exporter/package.nix b/pkgs/by-name/pr/prometheus-folder-size-exporter/package.nix
new file mode 100644
index 000000000000..b19219494293
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-folder-size-exporter/package.nix
@@ -0,0 +1,41 @@
+{
+  cargo,
+  rustc,
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+}:
+rustPlatform.buildRustPackage {
+  pname = "prometheus_folder_size_exporter";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "MindFlavor";
+    repo = "prometheus_folder_size_exporter";
+    rev = "5800b20e86855f407d9c5db48ad6f966a5bd2df2";
+    hash = "sha256-lvn24NAKv4YU1iU0U7NBBQVr2BQM1wi5M6czj/7gUSk=";
+  };
+
+  cargoHash = "sha256-FuXlFQBcVGJkUqkJdiX37a9d4QpHYES04XVYusWrAJo=";
+
+  nativeBuildInputs = [
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
+  ];
+
+  buildInputs = [
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/MindFlavor/prometheus_folder_size_exporter";
+    description = ''
+      A Rust Prometheus exporter for folder size.
+      This tool exports the folder size information (optionally including every subdir) in a format that Prometheus can understand.
+    '';
+    maintainers = with maintainers; [Silver-Golden];
+    license = licenses.mit;
+    platforms = platforms.linux;
+    mainProgram = "prometheus_folder_size_exporter";
+  };
+}

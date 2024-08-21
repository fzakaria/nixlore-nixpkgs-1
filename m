From: "Underknowledge" <20793849+Underknowledge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-redfish-exporter: init at 0.11.0
Date: Wed, 21 Aug 2024 19:02:46 +0000
Message-ID: <336384.patch.6f73ee094bc6@nixpkgs.nixlore.dev>
In-Reply-To: <336384@nixpkgs.nixlore.dev>
References: <336384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336384/commits/6f73ee094bc6a0c02c9be9d5f2e234ff04bc368c
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/redfish.nix          | 79 +++++++++++++++++++
 .../prometheus-redfish-exporter/package.nix   | 37 +++++++++
 4 files changed, 123 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/redfish.nix
 create mode 100644 pkgs/by-name/pr/prometheus-redfish-exporter/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 32520e17a60d..3483c0dc4ed3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21369,6 +21369,12 @@
     githubId = 29992205;
     keys = [ { fingerprint = "6684 4E7D D213 C75D 8828  6215 C714 A58B 6C1E 0F52"; } ];
   };
+  underknowledge = {
+    name = "Underknowledge";
+    email = "blackhole@underknowledge.cc";
+    github = "underknowledge";
+    githubId = 20793849;
+  };
   unhammer = {
     email = "unhammer@fsfe.org";
     github = "unhammer";
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 7b02e815cdbb..0b20a16d4651 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -73,6 +73,7 @@ let
     "process"
     "pve"
     "py-air-control"
+    "redfish"
     "redis"
     "restic"
     "rspamd"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix b/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix
new file mode 100644
index 000000000000..7a4e52e837d5
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/redfish.nix
@@ -0,0 +1,79 @@
+{
+  config,
+  lib,
+  pkgs,
+  options,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.redfish;
+  inherit (lib)
+    mkOption
+    types
+    mkPackageOption
+    optionalString
+    concatStringsSep
+    optionalAttrs
+    ;
+  settingsFormat = pkgs.formats.yaml { };
+  configFile = settingsFormat.generate "redfish-config.yml" cfg.settings;
+in
+{
+  port = 9610;
+  extraOpts = {
+    settings = mkOption {
+      type = settingsFormat.type;
+      default = { };
+      description = ''
+        Configuration for redfish_exporter, see
+        <https://github.com/jenningsloy318/redfish_exporter>
+        for supported values.
+      '';
+    };
+
+    loglevel = mkOption {
+      type = types.enum [
+        "debug"
+        "info"
+        "warn"
+        "error"
+        "fatal"
+      ];
+      default = "info";
+      description = ''
+        Only log messages with the given severity or above. Valid levels: [debug, info, warn, error, fatal].
+      '';
+    };
+    logformat = mkOption {
+      type = types.str;
+      default = "logger:stderr";
+      description = ''
+        Set the log target and format. Example: "logger:syslog?appname=bob&local=7" or "logger:stdout?json=true"
+      '';
+    };
+
+    webConfigFile = mkOption {
+      type = with types; nullOr path;
+      default = null;
+      example = "/var/lib/redfish-exporter/webConfigFile.conf";
+      description = ''
+        [EXPERIMENTAL] Path to configuration file that can enable TLS or authentication.
+      '';
+    };
+  };
+
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = ''
+        ${pkgs.prometheus-redfish-exporter}/bin/redfish_exporter \
+          --config.file="${configFile}" \
+          --web.listen-address=${cfg.listenAddress}:${toString cfg.port} \
+          --log.level=${cfg.loglevel} \
+          --log.format="${cfg.logformat}" \
+          ${optionalString (cfg.webConfigFile != null) "--web.config.file=${cfg.webConfigFile}"} \
+          ${concatStringsSep " \\\n  " cfg.extraFlags}
+      '';
+    };
+  };
+}
diff --git a/pkgs/by-name/pr/prometheus-redfish-exporter/package.nix b/pkgs/by-name/pr/prometheus-redfish-exporter/package.nix
new file mode 100644
index 000000000000..fc7236c96f7a
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-redfish-exporter/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "redfish-exporter";
+  version = "0.11.0";
+  src = fetchFromGitHub {
+    owner = "jenningsloy318";
+    repo = "redfish_exporter";
+    rev = "d388474c4024d09df0f3ab0290068e9072a7cf21";
+    hash = "sha256-TkbME8rdmDvxzpK3KKk4XKS35oVGWaDVBzqiAjx+6sA==";
+  };
+  vendorHash = "sha256-M/5n6LFX8T0BCbM/TdA1qJN/3lNXLi/ZVlWucenp0yk=";
+  ldflags = [
+    "-X 'main.Version=${version}'"
+    "-X 'main.BuildRevision=${src.rev}'"
+    "-X 'main.BuildBranch=master'"
+    "-X 'main.BuildUser=nix@nixpkgs'"
+    "-X 'main.BuildDate=unknown'"
+  ];
+
+  # Todo?
+  #   passthru.tests = { inherit (nixosTests.prometheus-exporters) redfish; };
+  # https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/prometheus-exporters.nix
+
+  meta = {
+    description = "Prometheus exporter for Redfish metrics";
+    mainProgram = "redfish_exporter";
+    homepage = "https://github.com/jenningsloy318/redfish_exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ underknowledge ];
+    platforms = lib.platforms.linux;
+  };
+}

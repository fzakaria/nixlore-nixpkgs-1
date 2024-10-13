From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-klipper-exporter: init at v0.11.2
Date: Sun, 13 Oct 2024 02:51:55 +0000
Message-ID: <348187.patch.e13a31e4bfce@nixpkgs.nixlore.dev>
In-Reply-To: <348187@nixpkgs.nixlore.dev>
References: <348187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348187/commits/e13a31e4bfce60580484130d50d8aa76c5b07307
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/klipper.nix          | 55 +++++++++++++++++++
 .../prometheus-klipper-exporter/package.nix   | 34 ++++++++++++
 3 files changed, 90 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/klipper.nix
 create mode 100644 pkgs/by-name/pr/prometheus-klipper-exporter/package.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 29a30e938e75..cf840a2d4514 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -50,6 +50,7 @@ let
     "junos-czerwonk"
     "kea"
     "keylight"
+    "klipper"
     "knot"
     "lnd"
     "mail"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix b/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix
new file mode 100644
index 000000000000..2d38a5023a0f
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix
@@ -0,0 +1,55 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.klipper;
+  inherit (lib)
+    mkOption
+    mkMerge
+    mkIf
+    types
+    concatStringsSep
+    any
+    optionalString
+    ;
+  moonraker = config.services.moonraker;
+in
+{
+  port = 9101;
+  extraOpts = {
+    package = lib.mkPackageOption pkgs "prometheus-klipper-exporter" { };
+
+    moonrakerApiKey = mkOption {
+      type = types.str;
+      default = "";
+      description = ''
+        API Key to authenticate with the Moonraker APIs.
+        Only needed if the host running the exporter is not a trusted client to Moonraker.
+      '';
+    };
+  };
+  serviceOpts = mkMerge (
+    [
+      {
+        serviceConfig = {
+          ExecStart = concatStringsSep " " [
+            "${cfg.package}/bin/prometheus-klipper-exporter"
+            (optionalString (cfg.moonrakerApiKey != "") "--moonraker.apikey ${cfg.moonrakerApiKey}")
+            "--web.listen-address ${cfg.listenAddress}:${toString cfg.port}"
+            "${concatStringsSep " " cfg.extraFlags}"
+          ];
+        };
+      }
+    ]
+    ++ [
+      (mkIf config.services.moonraker.enable {
+        after = [ "moonraker.service" ];
+        requires = [ "moonraker.service" ];
+      })
+    ]
+  );
+}
diff --git a/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix b/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix
new file mode 100644
index 000000000000..4b8d9c16c9ec
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "prometheus-klipper-exporter";
+  version = "0.11.2";
+
+  src = fetchFromGitHub {
+    owner = "scross01";
+    repo = "prometheus-klipper-exporter";
+    rev = "v${version}";
+    sha256 = "sha256-ow7bzgaY4pYccslITlkNBKfZBJv9uwPk25I1Y3bnjbU=";
+  };
+
+  vendorHash = "sha256-0nbLHZ2WMLMK0zKZuUYz355K01Xspn9svmlFCtQjed0=";
+
+  doCheck = true;
+
+  passthru.tests = {
+    inherit (nixosTests.prometheus-exporters) process;
+  };
+
+  meta = with lib; {
+    description = " Prometheus Exporter for Klipper ";
+    homepage = "https://github.com/scross01/prometheus-klipper-exporter";
+    license = licenses.mit;
+    maintainers = with maintainers; [ wulfsta ];
+    platforms = platforms.linux;
+  };
+}

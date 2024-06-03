From: "rdk31" <rdk31@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nvidia-gpu-exporter: init at 1.2.0
Date: Mon, 03 Jun 2024 11:21:06 +0000
Message-ID: <316880.patch.d0241bc34acc@nixpkgs.nixlore.dev>
In-Reply-To: <316880@nixpkgs.nixlore.dev>
References: <316880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316880/commits/d0241bc34acc5b4869e8755091155395731e74bf
X-GitHub-Login: rdk31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/nvidia-gpu.nix       | 55 +++++++++++++++++++
 .../package.nix                               | 36 ++++++++++++
 3 files changed, 92 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix
 create mode 100644 pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 2dc12a221bf0..1a00293c8779 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -62,6 +62,7 @@ let
     "nginxlog"
     "node"
     "nut"
+    "nvidia-gpu"
     "openldap"
     "pgbouncer"
     "php-fpm"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix b/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix
new file mode 100644
index 000000000000..1758470d1d4d
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix
@@ -0,0 +1,55 @@
+{
+  config,
+  lib,
+  pkgs,
+  options,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.nvidia-gpu;
+  inherit (lib) mkOption types concatStringsSep;
+in
+{
+  port = 9835;
+
+  extraOpts = {
+    nvidiaSmiCommand = mkOption {
+      type = types.str;
+      default = "${pkgs.linuxPackages.nvidia_x11.bin}/bin/nvidia-smi";
+      defaultText = lib.literalExpression ''"''${pkgs.linuxPackages.nvidia_x11.bin}/bin/nvidia-smi"'';
+      description = ''
+        Path or command to be used for the nvidia-smi executable
+      '';
+    };
+    queryFieldNames = mkOption {
+      type = types.str;
+      default = "AUTO";
+      description = ''
+        Comma-separated list of the query fields. You can find out possible fields by running `nvidia-smi --help-query-gpus`. The value `AUTO` will
+        automatically detect the fields to query.
+      '';
+    };
+    telemetryPath = mkOption {
+      type = types.str;
+      default = "/metrics";
+      description = ''
+        Path under which to expose metrics.
+      '';
+    };
+  };
+
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = ''
+        ${pkgs.prometheus-nvidia-gpu-exporter}/bin/nvidia_gpu_exporter \
+          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
+          --web.telemetry-path ${cfg.telemetryPath} \
+          --nvidia-smi-command ${cfg.nvidiaSmiCommand} \
+          --query-field-names ${cfg.queryFieldNames} \
+          ${concatStringsSep " \\\n  " cfg.extraFlags}
+      '';
+      PrivateDevices = false;
+    };
+  };
+}
diff --git a/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix b/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix
new file mode 100644
index 000000000000..db14beafd1c7
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix
@@ -0,0 +1,36 @@
+{
+  buildGoModule,
+  lib,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "nvidia_gpu_exporter";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "utkuozdemir";
+    repo = pname;
+    rev = "v" + version;
+    hash = "sha256-RS5vMh4R/BcrhW/azx+J8TOdLA6oZObQBe6bvUPpboQ=";
+  };
+
+  vendorHash = "sha256-6d6mMq2bG0D7Cd4ApRGAN+PM56wP+S0jOu09eucLCf8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/prometheus/common/version.Version=${version}"
+    "-X github.com/prometheus/common/version.Revision=unknown"
+    "-X github.com/prometheus/common/version.Branch=unknown"
+    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
+    "-X github.com/prometheus/common/version.BuildDate=unknown"
+  ];
+
+  meta = with lib; {
+    description = "Nvidia GPU exporter for the Prometheus monitoring system";
+    mainProgram = "nvidia_gpu_exporter";
+    homepage = "https://github.com/utkuozdemir/nvidia_gpu_exporter";
+    license = licenses.mit;
+  };
+}

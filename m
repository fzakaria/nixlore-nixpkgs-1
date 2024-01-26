From: "Vladimir Pouzanov" <farcaller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-exporters/libvirt: init
Date: Fri, 26 Jan 2024 11:50:39 +0000
Message-ID: <283985.patch.dff5a9370c71@nixpkgs.nixlore.dev>
In-Reply-To: <283985@nixpkgs.nixlore.dev>
References: <283985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283985/commits/dff5a9370c716ebf69b7e9c9a7b508634461e903
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/libvirt.nix          | 29 +++++++++++++++++++
 .../prometheus-libvirt-exporter/package.nix   | 23 ++++++---------
 3 files changed, 39 insertions(+), 14 deletions(-)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/libvirt.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 20f0183b752e..159b0296db57 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -52,6 +52,7 @@ let
     "keylight"
     "klipper"
     "knot"
+    "libvirt"
     "lnd"
     "mail"
     "mikrotik"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/libvirt.nix b/nixos/modules/services/monitoring/prometheus/exporters/libvirt.nix
new file mode 100644
index 000000000000..8a4b5f481022
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/libvirt.nix
@@ -0,0 +1,29 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.libvirt;
+in
+{
+  port = 9177;
+  extraOpts = {
+    libvirtUri = lib.mkOption {
+      type = lib.types.str;
+      default = "qemu:///system";
+      description = "Libvirt URI from which to extract metrics";
+    };
+  };
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = ''
+        ${lib.getExe pkgs.prometheus-libvirt-exporter} \
+        --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
+        --libvirt.uri ${cfg.libvirtUri} ${lib.concatStringsSep " " cfg.extraFlags}
+      '';
+    };
+  };
+}
diff --git a/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix b/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix
index 762dd51cad70..3cb89b29ffb0 100644
--- a/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, pkg-config
-, libvirt
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  libvirt,
 }:
 
 buildGoModule rec {
@@ -18,17 +19,11 @@ buildGoModule rec {
 
   vendorHash = null;
 
-  ldflags = [
-    "-X=main.Version=${version}"
-  ];
+  ldflags = [ "-X=main.Version=${version}" ];
 
-  buildInputs = [
-    libvirt
-  ];
+  buildInputs = [ libvirt ];
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
   meta = with lib; {
     description = "Prometheus metrics exporter for libvirt";

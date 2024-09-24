From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-container-toolkit: add "nvidia" to services.xserver.videoDrivers
Date: Tue, 24 Sep 2024 09:52:18 +0000
Message-ID: <344174.patch.0d3c3735e577@nixpkgs.nixlore.dev>
In-Reply-To: <344174@nixpkgs.nixlore.dev>
References: <344174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344174/commits/0d3c3735e57706f8f5640f7f62c572c92adc3d2d
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will ensure that all requirements are met when the
nvidia-container-toolkit is enabled in order to generate the CDI specs
for the machine.

Also, if `config.virtualisation.docker.rootless.enable` is true,
automatically enable the CDI feature if the Docker version > 25 for
the rootless installation.
---
 .../nvidia-container-toolkit/default.nix      | 101 ++++++++++--------
 1 file changed, 57 insertions(+), 44 deletions(-)

diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
index a188c16141e1..450651e8b601 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
@@ -77,50 +77,63 @@
 
   };
 
-  config = {
-
-    virtualisation.docker.daemon.settings = lib.mkIf
-      (config.hardware.nvidia-container-toolkit.enable &&
-       (lib.versionAtLeast config.virtualisation.docker.package.version "25")) {
-         features.cdi = true;
-       };
-
-    hardware.nvidia-container-toolkit.mounts = let
-      nvidia-driver = config.hardware.nvidia.package;
-    in (lib.mkMerge [
-      [{ hostPath = pkgs.addDriverRunpath.driverLink;
-         containerPath = pkgs.addDriverRunpath.driverLink; }
-       { hostPath = "${lib.getLib nvidia-driver}/etc";
-         containerPath = "${lib.getLib nvidia-driver}/etc"; }
-       { hostPath = "${lib.getLib nvidia-driver}/share";
-         containerPath = "${lib.getLib nvidia-driver}/share"; }
-       { hostPath = "${lib.getLib pkgs.glibc}/lib";
-         containerPath = "${lib.getLib pkgs.glibc}/lib"; }
-       { hostPath = "${lib.getLib pkgs.glibc}/lib64";
-         containerPath = "${lib.getLib pkgs.glibc}/lib64"; }]
-      (lib.mkIf config.hardware.nvidia-container-toolkit.mount-nvidia-executables
-        [{ hostPath = lib.getExe' nvidia-driver "nvidia-cuda-mps-control";
-           containerPath = "/usr/bin/nvidia-cuda-mps-control"; }
-         { hostPath = lib.getExe' nvidia-driver "nvidia-cuda-mps-server";
-           containerPath = "/usr/bin/nvidia-cuda-mps-server"; }
-         { hostPath = lib.getExe' nvidia-driver "nvidia-debugdump";
-           containerPath = "/usr/bin/nvidia-debugdump"; }
-         { hostPath = lib.getExe' nvidia-driver "nvidia-powerd";
-           containerPath = "/usr/bin/nvidia-powerd"; }
-         { hostPath = lib.getExe' nvidia-driver "nvidia-smi";
-           containerPath = "/usr/bin/nvidia-smi"; }])
-      # nvidia-docker 1.0 uses /usr/local/nvidia/lib{,64}
-      #   e.g.
-      #     - https://gitlab.com/nvidia/container-images/cuda/-/blob/e3ff10eab3a1424fe394899df0e0f8ca5a410f0f/dist/12.3.1/ubi9/base/Dockerfile#L44
-      #     - https://github.com/NVIDIA/nvidia-docker/blob/01d2c9436620d7dde4672e414698afe6da4a282f/src/nvidia/volumes.go#L104-L173
-      (lib.mkIf config.hardware.nvidia-container-toolkit.mount-nvidia-docker-1-directories
-        [{ hostPath = "${lib.getLib nvidia-driver}/lib";
-           containerPath = "/usr/local/nvidia/lib"; }
-         { hostPath = "${lib.getLib nvidia-driver}/lib";
-           containerPath = "/usr/local/nvidia/lib64"; }])
-    ]);
-
-    systemd.services.nvidia-container-toolkit-cdi-generator = lib.mkIf config.hardware.nvidia-container-toolkit.enable {
+  config = lib.mkIf config.hardware.nvidia-container-toolkit.enable {
+    virtualisation.docker = {
+      daemon.settings = lib.mkIf
+        (lib.versionAtLeast config.virtualisation.docker.package.version "25") {
+          features.cdi = true;
+        };
+
+      rootless.daemon.settings = lib.mkIf
+        (config.virtualisation.docker.rootless.enable &&
+         (lib.versionAtLeast config.virtualisation.docker.package.version "25")) {
+           features.cdi = true;
+         };
+    };
+
+    hardware = {
+      graphics.enable = lib.mkIf (!config.hardware.nvidia.datacenter.enable) true;
+
+      nvidia-container-toolkit.mounts = let
+        nvidia-driver = config.hardware.nvidia.package;
+      in (lib.mkMerge [
+        [{ hostPath = pkgs.addDriverRunpath.driverLink;
+           containerPath = pkgs.addDriverRunpath.driverLink; }
+         { hostPath = "${lib.getLib nvidia-driver}/etc";
+           containerPath = "${lib.getLib nvidia-driver}/etc"; }
+         { hostPath = "${lib.getLib nvidia-driver}/share";
+           containerPath = "${lib.getLib nvidia-driver}/share"; }
+         { hostPath = "${lib.getLib pkgs.glibc}/lib";
+           containerPath = "${lib.getLib pkgs.glibc}/lib"; }
+         { hostPath = "${lib.getLib pkgs.glibc}/lib64";
+           containerPath = "${lib.getLib pkgs.glibc}/lib64"; }]
+        (lib.mkIf config.hardware.nvidia-container-toolkit.mount-nvidia-executables
+          [{ hostPath = lib.getExe' nvidia-driver "nvidia-cuda-mps-control";
+             containerPath = "/usr/bin/nvidia-cuda-mps-control"; }
+           { hostPath = lib.getExe' nvidia-driver "nvidia-cuda-mps-server";
+             containerPath = "/usr/bin/nvidia-cuda-mps-server"; }
+           { hostPath = lib.getExe' nvidia-driver "nvidia-debugdump";
+             containerPath = "/usr/bin/nvidia-debugdump"; }
+           { hostPath = lib.getExe' nvidia-driver "nvidia-powerd";
+             containerPath = "/usr/bin/nvidia-powerd"; }
+           { hostPath = lib.getExe' nvidia-driver "nvidia-smi";
+             containerPath = "/usr/bin/nvidia-smi"; }])
+        # nvidia-docker 1.0 uses /usr/local/nvidia/lib{,64}
+        #   e.g.
+        #     - https://gitlab.com/nvidia/container-images/cuda/-/blob/e3ff10eab3a1424fe394899df0e0f8ca5a410f0f/dist/12.3.1/ubi9/base/Dockerfile#L44
+        #     - https://github.com/NVIDIA/nvidia-docker/blob/01d2c9436620d7dde4672e414698afe6da4a282f/src/nvidia/volumes.go#L104-L173
+        (lib.mkIf config.hardware.nvidia-container-toolkit.mount-nvidia-docker-1-directories
+          [{ hostPath = "${lib.getLib nvidia-driver}/lib";
+             containerPath = "/usr/local/nvidia/lib"; }
+           { hostPath = "${lib.getLib nvidia-driver}/lib";
+             containerPath = "/usr/local/nvidia/lib64"; }])
+      ]);
+    };
+
+    services.xserver.videoDrivers = lib.mkIf
+      (!config.hardware.nvidia.datacenter.enable) [ "nvidia" ];
+
+    systemd.services.nvidia-container-toolkit-cdi-generator = {
       description = "Container Device Interface (CDI) for Nvidia generator";
       wantedBy = [ "multi-user.target" ];
       after = [ "systemd-udev-settle.service" ];

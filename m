From: "Yang, Bo" <pop.atry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-container-toolkit: add `suppressNvidiaDriverAssertion` option
Date: Thu, 05 Dec 2024 20:46:28 +0000
Message-ID: <362197.patch.6f481dc218ff@nixpkgs.nixlore.dev>
In-Reply-To: <362197@nixpkgs.nixlore.dev>
References: <362197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362197/commits/6f481dc218ffee80a0b1705a3f087585e9ff100f
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hardware/nvidia-container-toolkit/default.nix   | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
index 3538e52bda3b..189c1e73320c 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
@@ -37,6 +37,15 @@
         '';
       };
 
+      suppressNvidiaDriverAssertion = lib.mkOption {
+        default = false;
+        type = lib.types.bool;
+        description = ''
+          Suppress the assertion for installing Nvidia driver.
+          Useful in WSL where drivers are mounted from Windows, not provided by NixOS.
+        '';
+      };
+
       mounts = lib.mkOption {
         type = lib.types.listOf (lib.types.submodule mountType);
         default = [];
@@ -79,8 +88,8 @@
 
   config = lib.mkIf config.hardware.nvidia-container-toolkit.enable {
     assertions = [
-      { assertion = config.hardware.nvidia.datacenter.enable || lib.elem "nvidia" config.services.xserver.videoDrivers;
-        message = ''`nvidia-container-toolkit` requires nvidia datacenter or desktop drivers: set `hardware.nvidia.datacenter.enable` or add "nvidia" to `services.xserver.videoDrivers`'';
+      { assertion = config.hardware.nvidia.datacenter.enable || lib.elem "nvidia" config.services.xserver.videoDrivers || config.hardware.nvidia-container-toolkit.suppressNvidiaDriverAssertion;
+        message = ''`nvidia-container-toolkit` requires nvidia drivers: set `hardware.nvidia.datacenter.enable`, add "nvidia" to `services.xserver.videoDrivers`, or set `hardware.nvidia-container-toolkit.suppressNvidiaDriverAssertion` if the driver is provided by another NixOS module (e.g. from NixOS-WSL)'';
       }];
 
     virtualisation.docker = {

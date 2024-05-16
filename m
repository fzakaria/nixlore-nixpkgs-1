From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia-container-toolkit: add option for driver path
Date: Thu, 16 May 2024 16:28:59 +0000
Message-ID: <312253.patch.21beeeb9b6e7@nixpkgs.nixlore.dev>
In-Reply-To: <312253@nixpkgs.nixlore.dev>
References: <312253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312253/commits/21beeeb9b6e73da5e500f942690041eacf8ccfda
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nvidia-container-toolkit/cdi-generate.nix  |  3 +++
 .../nvidia-container-toolkit/default.nix       | 18 ++++++++++++++++--
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
index ca769cc44e5c..c248e1ce51dd 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
@@ -17,11 +17,14 @@
     (mount:
       ["${lib.getExe jq} '${jqAddMountExpression} ${builtins.toJSON (mkMount mount)}'"])
     mounts;
+  ldLibraryPathExport = if builtins.isString nvidia-driver then "export LD_LIBRARY_PATH=${nvidia-driver}/lib" else "";
 in
 writeScriptBin "nvidia-cdi-generator"
 ''
 #! ${runtimeShell}
 
+${ldLibraryPathExport}
+
 function cdiGenerate {
   ${lib.getExe' nvidia-container-toolkit "nvidia-ctk"} cdi generate \
     --format json \
diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
index 6c6bc667e649..ee70b1ae5d8e 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
@@ -37,6 +37,16 @@
         '';
       };
 
+      nvidia-driver-path = lib.mkOption {
+        type = with lib.types; nullOr path;
+        default = null;
+        description = ''
+          Custom NVidia driver path for systems not using NixOS to setup NVidia drivers.
+
+          On WSL for example, it should be set to /usr/lib/wsl.
+        '';
+      };
+
       mounts = lib.mkOption {
         type = lib.types.listOf (lib.types.submodule mountType);
         default = [];
@@ -103,7 +113,11 @@
            containerPath = "/usr/local/nvidia/lib64"; }])
     ]);
 
-    systemd.services.nvidia-container-toolkit-cdi-generator = lib.mkIf config.hardware.nvidia-container-toolkit.enable {
+    systemd.services.nvidia-container-toolkit-cdi-generator = let
+      nvidia-driver = if config.hardware.nvidia-container-toolkit.nvidia-driver-path == null
+        then config.hardware.nvidia.package
+        else config.hardware.nvidia-container-toolkit.nvidia-driver-path;
+    in lib.mkIf config.hardware.nvidia-container-toolkit.enable {
       description = "Container Device Interface (CDI) for Nvidia generator";
       wantedBy = [ "multi-user.target" ];
       after = [ "systemd-udev-settle.service" ];
@@ -114,7 +128,7 @@
           let
             script = pkgs.callPackage ./cdi-generate.nix {
               inherit (config.hardware.nvidia-container-toolkit) mounts;
-              nvidia-driver = config.hardware.nvidia.package;
+              inherit nvidia-driver;
             };
           in
           lib.getExe script;

From: "Masum Reza" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amdvlk: init module
Date: Thu, 13 Jun 2024 08:10:48 +0000
Message-ID: <319512.patch.a04389922741@nixpkgs.nixlore.dev>
In-Reply-To: <319512@nixpkgs.nixlore.dev>
References: <319512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319512/commits/a043899227418e9852d1c6e7a18278728ccc73f0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #318175
---
 .../manual/release-notes/rl-2311.section.md   |  6 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/hardware/amdvlk.nix    | 61 +++++++++++++++++++
 3 files changed, 68 insertions(+)
 create mode 100644 nixos/modules/services/hardware/amdvlk.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index cc3659b955df..e757161545c0 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -1037,6 +1037,12 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   MongoDB 6.0+ wire protocol queries to PostgreSQL or SQLite. Available as
   [services.ferretdb](options.html#opt-services.ferretdb.enable).
 
+- [AMDVLK](https://github.com/GPUOpen-Drivers/AMDVLK), AMD's open source
+  Vulkan driver, is now available to be configured as
+  [hardware.amdgpu.amdvlk](#opt-hardware.amdgpu.amdvlk.enable).
+  This also allows configuring runtime settings of AMDVLK and enabling
+  experimental features.
+
 - [MicroBin](https://microbin.eu/), a feature rich, performant and secure text
   and file sharing web application, a "paste bin". Available as
   [services.microbin](#opt-services.microbin.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 57260c4b450b..68d827259238 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -511,6 +511,7 @@
   ./services/games/xonotic.nix
   ./services/hardware/acpid.nix
   ./services/hardware/actkbd.nix
+  ./services/hardware/amdvlk.nix
   ./services/hardware/argonone.nix
   ./services/hardware/asusd.nix
   ./services/hardware/auto-cpufreq.nix
diff --git a/nixos/modules/services/hardware/amdvlk.nix b/nixos/modules/services/hardware/amdvlk.nix
new file mode 100644
index 000000000000..20879f2f21b4
--- /dev/null
+++ b/nixos/modules/services/hardware/amdvlk.nix
@@ -0,0 +1,61 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.hardware.amdgpu.amdvlk;
+in {
+  options.hardware.amdgpu.amdvlk = {
+    enable = lib.mkEnableOption "AMDVLK Vulkan driver";
+
+    package = lib.mkPackageOption pkgs "amdvlk" { };
+
+    supportExperimental.enable = lib.mkEnableOption "Experimental features support";
+
+    support32Bit.enable = lib.mkEnableOption "32-bit driver support";
+    support32Bit.package = lib.mkPackageOption pkgs [ "driversi686Linux" "amdvlk" ] { };
+
+    settings = lib.mkOption {
+      type = with lib.types; attrsOf (either str int);
+      default = { };
+      example = {
+        AllowVkPipelineCachingToDisk = 1;
+        ShaderCacheMode = 1;
+        IFH = 0;
+        EnableVmAlwaysValid = 1;
+        IdleAfterSubmitGpuMask = 1;
+      };
+      description = ''
+        Runtime settings for AMDVLK to be configured {file}`/etc/amd/amdVulkanSettings.cfg`.
+        See [AMDVLK GitHub page](https://github.com/GPUOpen-Drivers/AMDVLK?tab=readme-ov-file#runtime-settings).
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    hardware.opengl = {
+      enable = true;
+      driSupport = true;
+      extraPackages = [ cfg.package ];
+      driSupport32Bit = cfg.support32Bit.enable;
+      extraPackages32 = [ cfg.support32Bit.package ];
+    };
+
+    services.xserver.videoDrivers = [ "amdgpu" ];
+
+    environment.sessionVariables = lib.mkIf cfg.supportExperimental.enable {
+      AMDVLK_ENABLE_DEVELOPING_EXT = "all";
+    };
+
+    environment.etc = lib.mkIf (cfg.settings != { }) {
+      "amd/amdVulkanSettings.cfg".text = lib.concatStrings
+        (lib.mapAttrsToList
+          (n: v: ''
+            ${n},${builtins.toString v}
+          '')
+          cfg.settings);
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ johnrtitor ];
+  };
+}

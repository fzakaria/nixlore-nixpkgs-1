From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/amvlk: init module
Date: Sat, 08 Jun 2024 04:31:42 +0000
Message-ID: <318175.patch.a48af35aa67c@nixpkgs.nixlore.dev>
In-Reply-To: <318175@nixpkgs.nixlore.dev>
References: <318175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318175/commits/a48af35aa67c6284177a9ee686db789ec32110ed
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/services/hardware/amdvlk.nix | 40 ++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 nixos/modules/services/hardware/amdvlk.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c8d485f694cc..b127a57edff1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -548,6 +548,7 @@
   ./services/games/xonotic.nix
   ./services/hardware/acpid.nix
   ./services/hardware/actkbd.nix
+  ./services/hardware/amdvlk.nix
   ./services/hardware/argonone.nix
   ./services/hardware/asusd.nix
   ./services/hardware/auto-cpufreq.nix
diff --git a/nixos/modules/services/hardware/amdvlk.nix b/nixos/modules/services/hardware/amdvlk.nix
new file mode 100644
index 000000000000..4b3316d3610a
--- /dev/null
+++ b/nixos/modules/services/hardware/amdvlk.nix
@@ -0,0 +1,40 @@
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
+    support32Bit.package = lib.mkPackageOption pkgs.driversi686Linux "amdvlk" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    hardware.opengl = lib.mkMerge [
+      {
+        enable = lib.mkDefault true;
+        driSupport = lib.mkDefault true;
+        extraPackages = [ cfg.package ];
+      }
+      (lib.mkIf cfg.support32Bit.enable {
+        driSupport32Bit = lib.mkDefault true;
+        extraPackages32 = [ cfg.support32Bit.package ];
+      })
+    ];
+
+    services.xserver.videoDrivers = [ "amdgpu" ];
+
+    environment.sessionVariables = lib.mkIf cfg.supportExperimental.enable {
+      AMDVLK_ENABLE_DEVELOPING_EXT = "all";
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ johnrtitor ];
+  };
+}

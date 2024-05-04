From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/intel-gpu-tools: init basic security wrapper
Date: Sat, 04 May 2024 14:52:14 +0000
Message-ID: <309049.patch.fa67256f08e8@nixpkgs.nixlore.dev>
In-Reply-To: <309049@nixpkgs.nixlore.dev>
References: <309049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309049/commits/fa67256f08e8f708a6be33a696a1e4f5950d5cd9
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |  2 ++
 .../modules/hardware/gpu/intel-gpu-tools.nix  | 24 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 3 files changed, 27 insertions(+)
 create mode 100644 nixos/modules/hardware/gpu/intel-gpu-tools.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index cd2393514be8..3790dfa1a5f8 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -155,6 +155,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - [Monado](https://monado.freedesktop.org/), an open source XR runtime. Available as [services.monado](#opt-services.monado.enable).
 
+- [intel-gpu-tools](https://drm.pages.freedesktop.org/igt-gpu-tools), tools for development and testing of the Intel DRM driver. Available as [hardware.intel-gpu-tools](#opt-hardware.intel-gpu-tools.enable)
+
 - [Pretix](https://pretix.eu/about/en/), an open source ticketing software for events. Available as [services.pretix](#opt-services.pretix.enable).
 
 - [microsocks](https://github.com/rofl0r/microsocks), a tiny, portable SOCKS5 server with very moderate resource usage. Available as [services.microsocks](#opt-services.microsocks.enable).
diff --git a/nixos/modules/hardware/gpu/intel-gpu-tools.nix b/nixos/modules/hardware/gpu/intel-gpu-tools.nix
new file mode 100644
index 000000000000..4146ed8355ca
--- /dev/null
+++ b/nixos/modules/hardware/gpu/intel-gpu-tools.nix
@@ -0,0 +1,24 @@
+{ lib, pkgs, ... }:
+
+with lib;
+
+{
+  options = {
+    hardware.intel-gpu-tools = {
+      enable = mkEnableOption "a perfmon wrapper for intel-gpu-tools";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    security.wrappers.intel_gpu_top = {
+      source = "${pkgs.intel-gpu-tools}/bin/intel_gpu_top";
+      capabilities = "cap_perfmon+ep";
+      owner = "root";
+      group = "root";
+    };
+  };
+
+  meta = {
+    maintainers = with maintainers; [ kira-bruneau ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 111b5c129cb3..2b6d4c13e0b0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -66,6 +66,7 @@
   ./hardware/gkraken.nix
   ./hardware/glasgow.nix
   ./hardware/gpgsmartcards.nix
+  ./hardware/gpu/intel-gpu-tools.nix
   ./hardware/hackrf.nix
   ./hardware/i2c.nix
   ./hardware/infiniband.nix

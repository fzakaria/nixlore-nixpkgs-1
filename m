From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zram: add recommendedSysctlSettings
Date: Fri, 17 Nov 2023 15:05:40 +0000
Message-ID: <268121.patch.c03fd03b5ea0@nixpkgs.nixlore.dev>
In-Reply-To: <268121@nixpkgs.nixlore.dev>
References: <268121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268121/commits/c03fd03b5ea0b8691dc68f22a684e5580bd0eb02
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/zram.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
index ec8b4ed6e931..0cfa7a488ea0 100644
--- a/nixos/modules/config/zram.nix
+++ b/nixos/modules/config/zram.nix
@@ -92,6 +92,15 @@ in
           as there's no gain from keeping them in RAM.
         '';
       };
+
+      recommendedSysctlSettings = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Enable sysctl settings from https://wiki.archlinux.org/title/Zram#Optimizing_swap_on_zram.
+          May set values which aren't ideal for non-zram swap
+        '';
+      };
     };
 
   };
@@ -105,6 +114,22 @@ in
       }
     ];
 
+    # https://wiki.archlinux.org/title/Zram#Optimizing_swap_on_zram
+    boot.kernel.sysctl = lib.mkIf cfg.recommendedSysctlSettings {
+      # https://github.com/pop-os/default-settings/blob/041cd94158142d6a34d2e684c847ac239a5ba086/etc/sysctl.d/10-pop-default-settings.conf#L2-L3
+      # These values are what PopOS always uses, Perhaps they could be moved to `nixos/modules/config/sysctl.nix`
+      "vm.watermark_boost_factor" = 0;
+      "vm.watermark_scale_factor" = 125;
+      # See https://github.com/pop-os/default-settings/blob/041cd94158142d6a34d2e684c847ac239a5ba086/usr/bin/pop-zram-config
+      # and https://web.archive.org/web/20231027213550/https://old.reddit.com/r/Fedora/comments/mzun99/new_zram_tuning_benchmarks/
+      # These values are what PopOS uses when setting up zram
+      # > Number of consecutive pages to read in advance. Higher values increase compression
+      # > for zram devices, but at the cost of significantly reduced IOPS and higher latency.
+      # > It is highly recommended to use 0 for zstd; and 1 for speedier algorithms.
+      "vm.page-cluster" = if cfg.algorithm == "zstd" then 0 else 1;
+      "vm.swappiness" = 180;
+    };
+
     services.zram-generator.enable = true;
 
     services.zram-generator.settings = lib.listToAttrs

From: "Tamara Schmitz" <tamara.zoe.schmitz@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zramSwap: update description, by default disable zSwap, optional sysctls
Date: Thu, 24 Oct 2024 19:19:07 +0000
Message-ID: <351002.patch.8ccdf3e06ca4@nixpkgs.nixlore.dev>
In-Reply-To: <351002@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002/commits/8ccdf3e06ca497fe02e18e83ae7adeaf3b116652
X-GitHub-Login: tamara-schmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/zram.nix | 43 +++++++++++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
index 1846ac51eea6..3dfae1c723d5 100644
--- a/nixos/modules/config/zram.nix
+++ b/nixos/modules/config/zram.nix
@@ -24,10 +24,21 @@ in
         type = lib.types.bool;
         description = ''
           Enable in-memory compressed devices and swap space provided by the zram
-          kernel module.
+          kernel module. This is useful if you prefer to avoid setting up a
+          swap partition or swap file stored on a storage device.
+
           See [
             https://www.kernel.org/doc/Documentation/blockdev/zram.txt
           ](https://www.kernel.org/doc/Documentation/blockdev/zram.txt).
+
+          If you intend to use swap on-disk as well, then instead of using zramSwap,
+          consider enabling
+          [zswap](https://www.kernel.org/doc/html/latest/admin-guide/mm/zswap.html).
+          Zswap applies more suitable heuristics in this case when using disk swap.
+
+          Zswap can be enabled using `boot.kernelParams = [ "zswap.enabled=1" ];`.
+
+          Do keep zswap disabled when using this zramSwap module though.
         '';
       };
 
@@ -92,6 +103,29 @@ in
           as there's no gain from keeping them in RAM.
         '';
       };
+
+      recommendedTuningSettings = lib.mkOption {
+        default = true;
+        type = lib.types.bool;
+        description = ''
+          Applies some sysctls to optimize the virtual memory subsystem
+          for zramSwap.
+
+          - `vm.swappiness = 150` increase swapping aka compression to be
+            able to cache more file page data
+          - `vm.watermark_boost_factor = 0` watermark boosting can cause unpredictable stalls as seen here:
+            https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1861359
+          - `vm.watermark_scale_factor = 125` initiate kswapd much earlier
+            as zram will also apply pressure when requesting memory for
+            compressed swap
+          - `vm.page-cluster = 0` disables page prefetching
+
+          This option when enabled, sets these sysctls when you also
+          enable the zramSwap module.
+
+          When zramSwap is enabled, this defaults to `true`.
+        '';
+      };
     };
 
   };
@@ -125,6 +159,11 @@ in
         })
         devices);
 
+    boot.kernel.sysctl = lib.mkIf cfg.recommendedTuningSettings {
+        "vm.swappiness" = 150;
+        "vm.watermark_boost_factor" = 0;
+        "vm.watermark_scale_factor" = 125;
+        "vm.page-cluster" = 0;
+    };
   };
-
 }

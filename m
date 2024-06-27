From: "slavachertanovo" <56188502+slavachertanovo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update rtl-sdr.nix
Date: Thu, 27 Jun 2024 23:42:38 +0000
Message-ID: <323043.patch.3838b8043f2c@nixpkgs.nixlore.dev>
In-Reply-To: <323043@nixpkgs.nixlore.dev>
References: <323043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323043/commits/3838b8043f2ce277b38a8c8361a650c5ddfedd1b
X-GitHub-Login: slavachertanovo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding few more blacklisted modules for RTL SDR devices
---
 nixos/modules/hardware/rtl-sdr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/rtl-sdr.nix b/nixos/modules/hardware/rtl-sdr.nix
index e85fc04e29bb..5a399eb6671b 100644
--- a/nixos/modules/hardware/rtl-sdr.nix
+++ b/nixos/modules/hardware/rtl-sdr.nix
@@ -16,7 +16,7 @@ in {
   };
 
   config = lib.mkIf cfg.enable {
-    boot.blacklistedKernelModules = [ "dvb_usb_rtl28xxu" "e4000" "rtl2832" ];
+    boot.blacklistedKernelModules = [ "dvb_usb_rtl28xxu" "e4000" "rtl2832" "rtl2830" "rtl2838" ];
     services.udev.packages = [ pkgs.rtl-sdr ];
     users.groups.plugdev = {};
   };

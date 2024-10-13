From: "ChristianBingman" <christianbingman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] More docs cleanup
Date: Sun, 13 Oct 2024 16:17:01 +0000
Message-ID: <348301.patch.fde30feb13c3@nixpkgs.nixlore.dev>
In-Reply-To: <348301@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301/commits/fde30feb13c32be9542a7ab48bce1f6e64d919db
X-GitHub-Login: ChristianBingman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/usbipd.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/usbipd.nix b/nixos/modules/services/hardware/usbipd.nix
index 8d5fbeb4e31f..fb8ba05dcb7f 100755
--- a/nixos/modules/services/hardware/usbipd.nix
+++ b/nixos/modules/services/hardware/usbipd.nix
@@ -11,9 +11,11 @@ let
     options = {
       productid = mkOption {
         type = types.str;
+        description = "The product id of the device";
       };
       vendorid = mkOption {
         type = types.str;
+        description = "The vendor id of the device";
       };
     };
   };
@@ -30,10 +32,10 @@ in
       type = types.listOf device;
       default = [ ];
       description = "List of USB devices to watch and automatically export.";
-      example = {
+      example = [{
         productid = "xxxx";
         vendorid = "xxxx";
-      };
+      }];
     };
     openFirewall = mkOption {
       type = types.bool;

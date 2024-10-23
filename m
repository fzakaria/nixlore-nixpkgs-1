From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/clatd: add enableNetworkManagerIntegration option
Date: Wed, 23 Oct 2024 11:00:48 +0000
Message-ID: <350688.patch.18be9ca67f63@nixpkgs.nixlore.dev>
In-Reply-To: <350688@nixpkgs.nixlore.dev>
References: <350688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350688/commits/18be9ca67f637109af162dd791880c5d63aad8bb
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/clatd.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/services/networking/clatd.nix b/nixos/modules/services/networking/clatd.nix
index 09f7fdfb6e9e..376f62cb888d 100644
--- a/nixos/modules/services/networking/clatd.nix
+++ b/nixos/modules/services/networking/clatd.nix
@@ -13,6 +13,11 @@ in
 
       package = lib.mkPackageOption pkgs "clatd" { };
 
+      enableNetworkManagerIntegration = lib.mkEnableOption "NetworkManager integration" // {
+        default = config.networking.networkmanager.enable;
+        defaultText = "config.networking.networkmanager.enable";
+      };
+
       settings = lib.mkOption {
         type = lib.types.submodule ({ name, ... }: {
           freeformType = settingsFormat.type;
@@ -75,5 +80,17 @@ in
         ];
       };
     };
+
+    networking.networkmanager.dispatcherScripts = cfg.enableNetworkManagerIntegration [
+      {
+        type = "basic";
+        # https://github.com/toreanderson/clatd/blob/master/scripts/clatd.networkmanager
+        source = pkgs.writeShellScript "restart-clatd" ''
+          [ "$DEVICE_IFACE" = "clat" ] && exit 0
+          [ "$2" != "up" ] && [ "$2" != "down" ] && exit 0
+          ${pkgs.systemd}/bin/systemctl restart clatd.service
+        '';
+      }
+    ];
   };
 }

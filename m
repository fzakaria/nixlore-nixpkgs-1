From: "Rob Sears" <github@robsears.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] `package` reference was removed in 03d57d7
Date: Fri, 09 Aug 2024 17:25:38 +0000
Message-ID: <333504.patch.578e603ae0da@nixpkgs.nixlore.dev>
In-Reply-To: <333504@nixpkgs.nixlore.dev>
References: <333504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333504/commits/578e603ae0da0d51e75ce1309c8f56a169ab5757
X-GitHub-Login: robsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wpa_supplicant.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 4ea68d33416c..b068f2227310 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -517,8 +517,8 @@ in {
 
     hardware.wirelessRegulatoryDatabase = true;
 
-    environment.systemPackages = [ package ];
-    services.dbus.packages = optional cfg.dbusControlled package;
+    environment.systemPackages = [ pkgs.wpa_supplicant ];
+    services.dbus.packages = optional cfg.dbusControlled pkgs.wpa_supplicant;
 
     systemd.services =
       if cfg.interfaces == []

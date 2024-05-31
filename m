From: "Frank Doepper" <fd@taz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frr: warn user about mgmtd managed config
Date: Fri, 31 May 2024 16:07:34 +0000
Message-ID: <316203.patch.fc26d8118450@nixpkgs.nixlore.dev>
In-Reply-To: <316203@nixpkgs.nixlore.dev>
References: <316203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316203/commits/fc26d81184501741e7fd61ba98e7f0e98b3a189c
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drop a warning when a config is used which is migrated to mgmtd

quick fix for #316163
---
 nixos/modules/services/networking/frr.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
index df2b4035d2f0..9678bfac886c 100644
--- a/nixos/modules/services/networking/frr.nix
+++ b/nixos/modules/services/networking/frr.nix
@@ -25,6 +25,10 @@ let
     "fabric"
   ];
 
+  managedServices = [
+    "static"
+  ];
+
   allServices = services ++ [ "zebra" "mgmt" ];
 
   isEnabled = service: cfg.${service}.enable;
@@ -227,6 +231,11 @@ in
        in
          listToAttrs (map frrService (filter isEnabled allServices));
 
+    warnings =
+      if ((any (x: cfg.${x}.config != "") managedServices) || (any (x: cfg.${x}.configFile != null) managedServices))
+      then [ ("frr: config of " + (toString managedServices) + " have to be moved into mgmt.config") ]
+      else [];
+
   };
 
   meta.maintainers = with lib.maintainers; [ woffs ];

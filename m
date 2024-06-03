From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bluetooth: Allow to enable experimental features
Date: Mon, 03 Jun 2024 23:40:30 +0000
Message-ID: <317048.patch.baef545fc50d@nixpkgs.nixlore.dev>
In-Reply-To: <317048@nixpkgs.nixlore.dev>
References: <317048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317048/commits/baef545fc50d28faa05798e79719769e95640925
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experimental features are guarded by command line options.
This adds an option to enable all experimental features.
---
 nixos/modules/services/hardware/bluetooth.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index a73cc970576a..4a81fcda68d0 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -87,6 +87,8 @@ in
         };
         description = "Set configuration for the network service (/etc/bluetooth/network.conf).";
       };
+
+      experimental = mkEnableOption "experimental D-Bus interface and kernel features";
     };
   };
 
@@ -116,7 +118,8 @@ in
           # if/when the bluez derivation is changed.
           args = [ "-f" "/etc/bluetooth/main.conf" ]
             ++ optional hasDisabledPlugins
-            "--noplugin=${concatStringsSep "," cfg.disabledPlugins}";
+            "--noplugin=${concatStringsSep "," cfg.disabledPlugins}"
+            ++ optionals cfg.experimental ["-E" "-K"];
         in
         {
           wantedBy = [ "bluetooth.target" ];

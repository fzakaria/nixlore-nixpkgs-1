From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bluetooth: fix restartIfChanged
Date: Tue, 08 Apr 2025 20:40:38 +0000
Message-ID: <397210.patch.96fb883ec477@nixpkgs.nixlore.dev>
In-Reply-To: <397210@nixpkgs.nixlore.dev>
References: <397210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397210/commits/96fb883ec47739a6eabb4fb2c9e4c6b086a170f5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

X-RestartIfChanged must be in the Service section, not in Unit and we also have a shortcut for that.

https://github.com/NixOS/nixpkgs/blob/8cc0451ead532078052ac7d3aa82e23572047acf/nixos/lib/systemd-lib.nix#L796
---
 nixos/modules/services/hardware/bluetooth.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index d8907d554d33..ebe10199bb78 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -143,6 +143,8 @@ in
           {
             wantedBy = [ "bluetooth.target" ];
             aliases = [ "dbus-org.bluez.service" ];
+            # restarting can leave people without a mouse/keyboard
+            restartIfChanged = false;
             serviceConfig = {
               ExecStart = [
                 ""
@@ -171,8 +173,6 @@ in
 
               PrivateNetwork = false; # tethering
             };
-            # restarting can leave people without a mouse/keyboard
-            unitConfig.X-RestartIfChanged = false;
           };
       }
       // (optionalAttrs cfg.hsphfpd.enable {

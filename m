From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/44] nixos/services.usbrelayd: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:37 +0000
Message-ID: <335647.patch.3344c302e25f@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/3344c302e25f7e7e7a493e2dfebec42373709079
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/usbrelayd.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/usbrelayd.nix b/nixos/modules/services/hardware/usbrelayd.nix
index 31e56ab1d16c..38047c4e44ca 100644
--- a/nixos/modules/services/hardware/usbrelayd.nix
+++ b/nixos/modules/services/hardware/usbrelayd.nix
@@ -1,13 +1,12 @@
 { config, lib, pkgs, ... }:
-with lib;
 let
   cfg = config.services.usbrelayd;
 in
 {
-  options.services.usbrelayd = with types; {
-    enable = mkEnableOption "USB Relay MQTT daemon";
+  options.services.usbrelayd = with lib.types; {
+    enable = lib.mkEnableOption "USB Relay MQTT daemon";
 
-    broker = mkOption {
+    broker = lib.mkOption {
       type = str;
       description = "Hostname or IP address of your MQTT Broker.";
       default = "127.0.0.1";
@@ -17,14 +16,14 @@ in
       ];
     };
 
-    clientName = mkOption {
+    clientName = lib.mkOption {
       type = str;
       description = "Name, your client connects as.";
       default = "MyUSBRelay";
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     environment.etc."usbrelayd.conf".text = ''
       [MQTT]

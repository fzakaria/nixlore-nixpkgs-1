From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/govee2mqtt: start after network-online top hopefully have DNS
Date: Mon, 09 Jun 2025 14:29:08 +0000
Message-ID: <415323.patch.d6591b28b19b@nixpkgs.nixlore.dev>
In-Reply-To: <415323@nixpkgs.nixlore.dev>
References: <415323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415323/commits/d6591b28b19b1ce1caa589c2be9d98b6d10c5a9f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it crash loops
---
 nixos/modules/services/home-automation/govee2mqtt.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/govee2mqtt.nix b/nixos/modules/services/home-automation/govee2mqtt.nix
index fe4063935adc..afdff7b8e047 100644
--- a/nixos/modules/services/home-automation/govee2mqtt.nix
+++ b/nixos/modules/services/home-automation/govee2mqtt.nix
@@ -52,7 +52,11 @@ in
     systemd.services.govee2mqtt = {
       description = "Govee2MQTT Service";
       wantedBy = [ "multi-user.target" ];
-      after = [ "networking.target" ];
+      after = [
+        "networking.target"
+        "network-online.target"
+      ];
+      requires = [ "network-online.target" ];
       serviceConfig = {
         CacheDirectory = "govee2mqtt";
         Environment = [

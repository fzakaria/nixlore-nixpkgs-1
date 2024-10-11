From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/dbus: inline once used homeDir
Date: Fri, 11 Oct 2024 13:14:24 +0000
Message-ID: <347923.patch.d957526c0651@nixpkgs.nixlore.dev>
In-Reply-To: <347923@nixpkgs.nixlore.dev>
References: <347923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347923/commits/d957526c0651240658dbf004a5a3e29d68de2459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/dbus.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index d84136125f93..799196eefcc9 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -6,8 +6,6 @@ let
 
   cfg = config.services.dbus;
 
-  homeDir = "/run/dbus";
-
   configDir = pkgs.makeDBusConf {
     inherit (cfg) apparmor;
     suidHelper = "${config.security.wrapperDir}/dbus-daemon-launch-helper";
@@ -94,7 +92,7 @@ in
       users.users.messagebus = {
         uid = config.ids.uids.messagebus;
         description = "D-Bus system message bus daemon user";
-        home = homeDir;
+        home = "/run/dbus";
         homeMode = "0755";
         group = "messagebus";
       };

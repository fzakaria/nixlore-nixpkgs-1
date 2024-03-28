From: "LDprg" <71488985+LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbus-broker: Add dbus for dbus tools to environment.systemPackages
Date: Thu, 28 Mar 2024 19:18:11 +0000
Message-ID: <299812.patch.95466af8df4c@nixpkgs.nixlore.dev>
In-Reply-To: <299812@nixpkgs.nixlore.dev>
References: <299812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299812/commits/95466af8df4c5d847e4991401173a79a98786051
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/dbus.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index 5efd19e982ce..e57a13e8de96 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -101,6 +101,11 @@ in
 
       users.groups.messagebus.gid = config.ids.gids.messagebus;
 
+      # Install dbus for dbus tools even when using dbus-broker
+      environment.systemPackages = [
+        pkgs.dbus
+      ];
+
       # You still need the dbus reference implementation installed to use dbus-broker
       systemd.packages = [
         pkgs.dbus
@@ -132,10 +137,6 @@ in
     })
 
     (mkIf (cfg.implementation == "dbus") {
-      environment.systemPackages = [
-        pkgs.dbus
-      ];
-
       security.wrappers.dbus-daemon-launch-helper = {
         source = "${pkgs.dbus}/libexec/dbus-daemon-launch-helper";
         owner = "root";

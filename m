From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rtkit: Add option for rtkit-daemon command-line args
Date: Thu, 28 Mar 2024 09:05:48 +0000
Message-ID: <299696.patch.e2139b903b78@nixpkgs.nixlore.dev>
In-Reply-To: <299696@nixpkgs.nixlore.dev>
References: <299696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299696/commits/e2139b903b78488b2857445545f655c7c818561d
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/rtkit.nix | 35 ++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/security/rtkit.nix b/nixos/modules/security/rtkit.nix
index ad8746808e85..3622164a88e0 100644
--- a/nixos/modules/security/rtkit.nix
+++ b/nixos/modules/security/rtkit.nix
@@ -1,11 +1,15 @@
 # A module for ‘rtkit’, a DBus system service that hands out realtime
 # scheduling priority to processes that ask for it.
 
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
-{
+let
+  cfg = config.security.rtkit;
+  package = pkgs.rtkit;
+
+in {
 
   options = {
 
@@ -20,19 +24,38 @@ with lib;
       '';
     };
 
+    security.rtkit.args = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      description = ''
+        Command-line options for `rtkit-daemon`.
+      '';
+      example = [
+        "--our-realtime-priority=29"
+        "--max-realtime-priority=28"
+      ];
+    };
+
   };
 
 
-  config = mkIf config.security.rtkit.enable {
+  config = mkIf cfg.enable {
 
     security.polkit.enable = true;
 
     # To make polkit pickup rtkit policies
-    environment.systemPackages = [ pkgs.rtkit ];
+    environment.systemPackages = [ package ];
+
+    services.dbus.packages = [ package ];
 
-    systemd.packages = [ pkgs.rtkit ];
+    systemd.packages = [ package ];
 
-    services.dbus.packages = [ pkgs.rtkit ];
+    systemd.services.rtkit-daemon = {
+      serviceConfig.ExecStart = [
+        ""  # Resets command from upstream unit.
+        "${package}/libexec/rtkit-daemon ${utils.escapeSystemdExecArgs cfg.args}"
+      ];
+    };
 
     users.users.rtkit =
       {

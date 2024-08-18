From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] nixos/services.system-config-printer: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:22 +0000
Message-ID: <335603.patch.63f72067f852@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/63f72067f85286db833d534f5de02719c38a31aa
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/system-config-printer.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/desktops/system-config-printer.nix b/nixos/modules/services/desktops/system-config-printer.nix
index 55f27b0e6534..6a8ff8dd19c6 100644
--- a/nixos/modules/services/desktops/system-config-printer.nix
+++ b/nixos/modules/services/desktops/system-config-printer.nix
@@ -1,7 +1,4 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 {
 
   ###### interface
@@ -10,7 +7,7 @@ with lib;
 
     services.system-config-printer = {
 
-      enable = mkEnableOption "system-config-printer, a service for CUPS administration used by printing interfaces";
+      enable = lib.mkEnableOption "system-config-printer, a service for CUPS administration used by printing interfaces";
 
     };
 
@@ -19,7 +16,7 @@ with lib;
 
   ###### implementation
 
-  config = mkIf config.services.system-config-printer.enable {
+  config = lib.mkIf config.services.system-config-printer.enable {
 
     services.dbus.packages = [
       pkgs.system-config-printer

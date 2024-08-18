From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] nixos/services.joycond: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:53 +0000
Message-ID: <335603.patch.f5c96d88c1d8@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/f5c96d88c1d87fa801c831abde2113a1217af993
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/joycond.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/hardware/joycond.nix b/nixos/modules/services/hardware/joycond.nix
index 106c19243c49..b6d2b8328af7 100644
--- a/nixos/modules/services/hardware/joycond.nix
+++ b/nixos/modules/services/hardware/joycond.nix
@@ -1,19 +1,15 @@
 { config, lib, pkgs, ... }:
-
 let
   cfg = config.services.joycond;
 in
-
-with lib;
-
 {
   options.services.joycond = {
-    enable = mkEnableOption "support for Nintendo Pro Controllers and Joycons";
+    enable = lib.mkEnableOption "support for Nintendo Pro Controllers and Joycons";
 
-    package = mkPackageOption pkgs "joycond" { };
+    package = lib.mkPackageOption pkgs "joycond" { };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
     services.udev.packages = [ cfg.package ];

From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] nixos/services.bolt: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:45 +0000
Message-ID: <335603.patch.555402cee58e@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/555402cee58ec55418fa76de284e8072c7ecba31
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/bolt.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/hardware/bolt.nix b/nixos/modules/services/hardware/bolt.nix
index 729273f94f12..f005d24e0883 100644
--- a/nixos/modules/services/hardware/bolt.nix
+++ b/nixos/modules/services/hardware/bolt.nix
@@ -1,15 +1,12 @@
 { config, lib, pkgs, ...}:
-
-with lib;
-
 let
   cfg = config.services.hardware.bolt;
 in
 {
   options = {
     services.hardware.bolt = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable Bolt, a userspace daemon to enable
@@ -19,11 +16,11 @@ in
         '';
       };
 
-      package = mkPackageOption pkgs "bolt" { };
+      package = lib.mkPackageOption pkgs "bolt" { };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     services.udev.packages = [ cfg.package ];
     systemd.packages = [ cfg.package ];

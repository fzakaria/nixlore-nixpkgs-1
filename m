From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] nixos/services.pacemaker: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:39 +0000
Message-ID: <335631.patch.7b141e6b8f11@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/7b141e6b8f11be0f1a9b908d8e0a159fe3f75f69
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/pacemaker/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/cluster/pacemaker/default.nix b/nixos/modules/services/cluster/pacemaker/default.nix
index 005a952e8025..92cd9311eb7d 100644
--- a/nixos/modules/services/cluster/pacemaker/default.nix
+++ b/nixos/modules/services/cluster/pacemaker/default.nix
@@ -1,19 +1,17 @@
 { config, lib, pkgs, ... }:
-
-with lib;
 let
   cfg = config.services.pacemaker;
 in
 {
   # interface
   options.services.pacemaker = {
-    enable = mkEnableOption "pacemaker";
+    enable = lib.mkEnableOption "pacemaker";
 
-    package = mkPackageOption pkgs "pacemaker" { };
+    package = lib.mkPackageOption pkgs "pacemaker" { };
   };
 
   # implementation
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [ {
       assertion = config.services.corosync.enable;
       message = ''

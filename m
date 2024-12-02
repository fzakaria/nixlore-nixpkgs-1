From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/53] nixos/services.ngircd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:39 +0000
Message-ID: <361256.patch.e73668525d21@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/e73668525d210195f2f6def66de0d8e6edfc250b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ngircd.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/ngircd.nix b/nixos/modules/services/networking/ngircd.nix
index 5b2009e04915..0b578f2db6b0 100644
--- a/nixos/modules/services/networking/ngircd.nix
+++ b/nixos/modules/services/networking/ngircd.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.ngircd;
 
@@ -26,19 +23,19 @@ in
 {
   options = {
     services.ngircd = {
-      enable = mkEnableOption "the ngircd IRC server";
+      enable = lib.mkEnableOption "the ngircd IRC server";
 
-      config = mkOption {
+      config = lib.mkOption {
         description = "The ngircd configuration (see ngircd.conf(5)).";
 
-        type = types.lines;
+        type = lib.types.lines;
       };
 
-      package = mkPackageOption pkgs "ngircd" { };
+      package = lib.mkPackageOption pkgs "ngircd" { };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     #!!! TODO: Use ExecReload (see https://github.com/NixOS/nixpkgs/issues/1988)
     systemd.services.ngircd = {
       description = "The ngircd IRC server";

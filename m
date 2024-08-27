From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/56] nixos/services.scion: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:38 +0000
Message-ID: <337780.patch.4ab2b6f75216@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/4ab2b6f752163bcc446c28d5863912f2086800fa
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/scion/scion.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/scion/scion.nix b/nixos/modules/services/networking/scion/scion.nix
index 25787dc92f2d..697884bdfa55 100644
--- a/nixos/modules/services/networking/scion/scion.nix
+++ b/nixos/modules/services/networking/scion/scion.nix
@@ -4,18 +4,15 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.scion;
 in
 {
   options.services.scion = {
-    enable = mkEnableOption "all of the scion components and services";
-    package = mkPackageOption pkgs "scion" { };
-    stateless = mkOption {
-      type = types.bool;
+    enable = lib.mkEnableOption "all of the scion components and services";
+    package = lib.mkPackageOption pkgs "scion" { };
+    stateless = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         Setting this value to false (stateful) can lead to improved caching and
@@ -30,15 +27,15 @@ in
         If false, use /var/lib/scion-* is used for data
       '';
     };
-    bypassBootstrapWarning = mkOption {
-      type = types.bool;
+    bypassBootstrapWarning = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         bypass Nix warning about SCION PKI bootstrapping
       '';
     };
   };
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [
       cfg.package
     ];

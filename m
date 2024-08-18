From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] nixos/networking.iproute2: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:22 +0000
Message-ID: <335603.patch.e514851c46e4@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/e514851c46e48e1b1b1d65f4ae430c909ea2e8fa
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/iproute2.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/config/iproute2.nix b/nixos/modules/config/iproute2.nix
index 90f53c0eab69..1fa28a7a4c64 100644
--- a/nixos/modules/config/iproute2.nix
+++ b/nixos/modules/config/iproute2.nix
@@ -1,15 +1,12 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.networking.iproute2;
 in
 {
   options.networking.iproute2 = {
-    enable = mkEnableOption "copying IP route configuration files";
-    rttablesExtraConfig = mkOption {
-      type = types.lines;
+    enable = lib.mkEnableOption "copying IP route configuration files";
+    rttablesExtraConfig = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       description = ''
         Verbatim lines to add to /etc/iproute2/rt_tables
@@ -17,7 +14,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.etc."iproute2/rt_tables.d/nixos.conf" = {
       mode = "0644";
       text = cfg.rttablesExtraConfig;

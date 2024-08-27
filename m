From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/56] nixos/services.target: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:27 +0000
Message-ID: <337780.patch.f3b9b0cc31c2@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/f3b9b0cc31c2e68e1205db44f2f11b2a21a33f95
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/iscsi/target.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/iscsi/target.nix b/nixos/modules/services/networking/iscsi/target.nix
index bfc229376895..743a02d42e65 100644
--- a/nixos/modules/services/networking/iscsi/target.nix
+++ b/nixos/modules/services/networking/iscsi/target.nix
@@ -4,19 +4,16 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.target;
 in
 {
   ###### interface
   options = {
-    services.target = with types; {
-      enable = mkEnableOption "the kernel's LIO iscsi target";
+    services.target = with lib.types; {
+      enable = lib.mkEnableOption "the kernel's LIO iscsi target";
 
-      config = mkOption {
+      config = lib.mkOption {
         type = attrs;
         default = { };
         description = ''
@@ -28,7 +25,7 @@ in
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.etc."target/saveconfig.json" = {
       text = builtins.toJSON cfg.config;
       mode = "0600";

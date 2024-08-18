From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] nixos/hardware.infiniband: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:53 +0000
Message-ID: <335603.patch.e880cd154931@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/e880cd15493165069b438e95513614ff0652952f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/infiniband.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/hardware/infiniband.nix b/nixos/modules/hardware/infiniband.nix
index 6780aee9f36b..b09453116cf9 100644
--- a/nixos/modules/hardware/infiniband.nix
+++ b/nixos/modules/hardware/infiniband.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.hardware.infiniband;
@@ -31,9 +28,9 @@ in
 
 {
   options.hardware.infiniband = {
-    enable = mkEnableOption "Infiniband support";
-    guids = mkOption {
-      type = with types; listOf str;
+    enable = lib.mkEnableOption "Infiniband support";
+    guids = lib.mkOption {
+      type = with lib.types; listOf str;
       default = [];
       example = [ "0xe8ebd30000eee2e1" ];
       description = ''
@@ -42,7 +39,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     boot.initrd.kernelModules = [
       "mlx5_core" "mlx5_ib" "ib_cm"
       "rdma_cm" "rdma_ucm" "rpcrdma"

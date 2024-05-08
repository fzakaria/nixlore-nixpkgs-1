From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/monado: add enableUltraleap option
Date: Wed, 08 May 2024 15:23:32 +0000
Message-ID: <310138.patch.7a7d1288181b@nixpkgs.nixlore.dev>
In-Reply-To: <310138@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138/commits/7a7d1288181bc47a1461a71c22f79d780f30e9f1
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/hardware/monado.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
index 137b63c77420..619da063c7de 100644
--- a/nixos/modules/services/hardware/monado.nix
+++ b/nixos/modules/services/hardware/monado.nix
@@ -22,7 +22,11 @@ in
   options.services.monado = {
     enable = mkEnableOption "Monado user service";
 
-    package = mkPackageOption pkgs "monado" { };
+    package =
+      mkPackageOption pkgs "monado" { }
+      // mkOption {
+        apply = pkg: pkg.override { ultraleapSupport = cfg.enableUltraleap; };
+      };
 
     defaultRuntime = mkOption {
       type = types.bool;
@@ -52,6 +56,8 @@ in
     highPriority =
       mkEnableOption "high priority capability for monado-service"
       // mkOption { default = true; };
+
+    enableUltraleap = mkEnableOption "Ultraleap hand tracking Monado driver and system service";
   };
 
   config = mkIf cfg.enable {
@@ -66,6 +72,10 @@ in
 
     services.udev.packages = with pkgs; [ xr-hardware ];
 
+    services.ultraleap = mkIf cfg.enableUltraleap {
+      enable = mkDefault true;
+    };
+
     systemd.user = {
       services.monado = {
         description = "Monado XR runtime service module";

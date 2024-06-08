From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/amdvlk: cleanup
Date: Sat, 08 Jun 2024 04:31:44 +0000
Message-ID: <318175.patch.56123e0d5b87@nixpkgs.nixlore.dev>
In-Reply-To: <318175@nixpkgs.nixlore.dev>
References: <318175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318175/commits/56123e0d5b87a743df1aa82e5ad462cfbaaaa1b7
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove mkDefault: Users should know if 32Bit config is disabled and enable it accordingly
settings: type should be either integer or string
---
 nixos/modules/services/hardware/amdvlk.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/hardware/amdvlk.nix b/nixos/modules/services/hardware/amdvlk.nix
index aeb1d3386021..20879f2f21b4 100644
--- a/nixos/modules/services/hardware/amdvlk.nix
+++ b/nixos/modules/services/hardware/amdvlk.nix
@@ -11,10 +11,10 @@ in {
     supportExperimental.enable = lib.mkEnableOption "Experimental features support";
 
     support32Bit.enable = lib.mkEnableOption "32-bit driver support";
-    support32Bit.package = lib.mkPackageOption pkgs.driversi686Linux "amdvlk" { };
+    support32Bit.package = lib.mkPackageOption pkgs [ "driversi686Linux" "amdvlk" ] { };
 
     settings = lib.mkOption {
-      type = lib.types.attrs;
+      type = with lib.types; attrsOf (either str int);
       default = { };
       example = {
         AllowVkPipelineCachingToDisk = 1;
@@ -31,17 +31,13 @@ in {
   };
 
   config = lib.mkIf cfg.enable {
-    hardware.opengl = lib.mkMerge [
-      {
-        enable = lib.mkDefault true;
-        driSupport = lib.mkDefault true;
-        extraPackages = [ cfg.package ];
-      }
-      (lib.mkIf cfg.support32Bit.enable {
-        driSupport32Bit = lib.mkDefault true;
-        extraPackages32 = [ cfg.support32Bit.package ];
-      })
-    ];
+    hardware.opengl = {
+      enable = true;
+      driSupport = true;
+      extraPackages = [ cfg.package ];
+      driSupport32Bit = cfg.support32Bit.enable;
+      extraPackages32 = [ cfg.support32Bit.package ];
+    };
 
     services.xserver.videoDrivers = [ "amdgpu" ];
 

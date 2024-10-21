From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] improvements
Date: Mon, 21 Oct 2024 06:59:00 +0000
Message-ID: <350161.patch.06493ed5c1b4@nixpkgs.nixlore.dev>
In-Reply-To: <350161@nixpkgs.nixlore.dev>
References: <350161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350161/commits/06493ed5c1b4f85001fdd2fb56cf6fa92d41c5af
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/acceleration/default.nix |  2 ++
 nixos/modules/programs/steam.nix                | 16 +++++++++-------
 2 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/hardware/acceleration/default.nix b/nixos/modules/hardware/acceleration/default.nix
index 51e9a40b29fd..aee0fedb5ba9 100644
--- a/nixos/modules/hardware/acceleration/default.nix
+++ b/nixos/modules/hardware/acceleration/default.nix
@@ -34,11 +34,13 @@ in
 
         If there is an option for your driver in {option}`hardware.drivers`, you should use that instead.
       '';
+      default = [ ];
     };
 
     support32Bit =
       mkEnableOption "32 bit drivers usable by 32 bit applications"
       // mkOption { default = false; };
+
     setLdLibraryPath = mkOption {
       type = types.bool;
       internal = true;
diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index dab8425721c5..e0305fe16acc 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -50,10 +50,8 @@ in {
         }) // (prev.extraEnv or {});
         extraLibraries = pkgs: let
           prevLibs = if prev ? extraLibraries then prev.extraLibraries pkgs else [ ];
-          additionalLibs = with config.hardware.graphics;
-            if pkgs.stdenv.hostPlatform.is64bit
-            then [ package ] ++ extraPackages
-            else [ package32 ] ++ extraPackages32;
+          # TODO The finished packages need to be exposed somehow?
+          additionalLibs = map (selector: selector pkgs) config.hardware.acceleration.packages;
         in prevLibs ++ additionalLibs;
         extraPkgs = p: (cfg.extraPackages ++ lib.optionals (prev ? extraPkgs) (prev.extraPkgs p));
       } // lib.optionalAttrs (cfg.gamescopeSession.enable && gamescopeCfg.capSysNice)
@@ -176,9 +174,13 @@ in {
   };
 
   config = lib.mkIf cfg.enable {
-    hardware.graphics = { # this fixes the "glXChooseVisual failed" bug, context: https://github.com/NixOS/nixpkgs/issues/47932
-      enable = true;
-      enable32Bit = true;
+    hardware.acceleration = {
+      # Steam games require OGL and VK
+      api.opengl.enable = lib.mkDefault true;
+      # api.vulkan.enable = mkDefault true; # TODO
+
+      # Some games are 32bit-only
+      support32Bit = lib.mkDefault true;
     };
 
     security.wrappers = lib.mkIf (cfg.gamescopeSession.enable && gamescopeCfg.capSysNice) {

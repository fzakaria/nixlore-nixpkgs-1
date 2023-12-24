From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/xserver: update the obsolete references to hardware.opengl
Date: Sun, 24 Dec 2023 22:18:07 +0000
Message-ID: <276558.patch.8d1ae14bce5b@nixpkgs.nixlore.dev>
In-Reply-To: <276558@nixpkgs.nixlore.dev>
References: <276558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276558/commits/8d1ae14bce5b9104af4f18f40e971d8a18b429ab
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 4a8f2f61caaf..48c6a09881eb 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -661,7 +661,7 @@ in
                     || dmConf.lightdm.enable);
       in mkIf (noDmUsed) (mkDefault false);
 
-    hardware.opengl.enable = mkDefault true;
+    hardware.impure-drivers.enable = mkDefault true;
 
     services.xserver.videoDrivers = mkIf (cfg.videoDriver != null) [ cfg.videoDriver ];
 
@@ -759,8 +759,8 @@ in
         restartIfChanged = false;
 
         environment =
-          optionalAttrs config.hardware.opengl.setLdLibraryPath
-            { LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.addOpenGLRunpath.driverLink ]; }
+          optionalAttrs config.impure-drivers.setLdLibraryPath
+            { LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.addDriverRunpath.driverLink ]; }
           // cfg.displayManager.job.environment;
 
         preStart =

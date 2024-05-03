From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/libinput: add conditions for X11 only things
Date: Fri, 03 May 2024 11:33:18 +0000
Message-ID: <308777.patch.0da14703efc0@nixpkgs.nixlore.dev>
In-Reply-To: <308777@nixpkgs.nixlore.dev>
References: <308777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308777/commits/0da14703efc0984b25db0d21fe2168d1d4055063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/libinput.nix | 41 ++++++++++++--------
 1 file changed, 25 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/hardware/libinput.nix b/nixos/modules/services/hardware/libinput.nix
index d9d68d79ad61..5be38fbadb09 100644
--- a/nixos/modules/services/hardware/libinput.nix
+++ b/nixos/modules/services/hardware/libinput.nix
@@ -4,6 +4,7 @@ with lib;
 
 let
   cfg = config.services.libinput;
+  xcfg = config.services.xserver;
 
   xorgBool = v: if v then "on" else "off";
 
@@ -325,8 +326,12 @@ in {
 
   options = {
     services.libinput = {
-      enable = mkEnableOption "libinput" // {
-        default = config.services.xserver.enable;
+      enable = mkEnableOption ''libinput.
+        ::: {.note}
+        The mouse and touchpad suboptions only work on X11.
+        :::
+      '' // {
+        default = xcfg.enable;
         defaultText = lib.literalExpression "config.services.xserver.enable";
       };
       mouse = mkConfigForDevice "mouse";
@@ -334,22 +339,26 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
-    services.xserver.modules = [ pkgs.xorg.xf86inputlibinput ];
+  config = mkIf cfg.enable (lib.mkMerge [
+    {
+      services.udev.packages = [ pkgs.libinput.out ];
+    }
 
-    environment.systemPackages = [ pkgs.xorg.xf86inputlibinput ];
+    (mkIf xcfg.enable {
+      services.xserver.modules = [ pkgs.xorg.xf86inputlibinput ];
 
-    environment.etc =
-      let cfgPath = "X11/xorg.conf.d/40-libinput.conf";
-      in {
-        ${cfgPath}.source = pkgs.xorg.xf86inputlibinput.out + "/share/" + cfgPath;
-      };
+      environment.systemPackages = [ pkgs.xorg.xf86inputlibinput ];
 
-    services.udev.packages = [ pkgs.libinput.out ];
+      environment.etc =
+        let cfgPath = "X11/xorg.conf.d/40-libinput.conf";
+        in {
+          ${cfgPath}.source = pkgs.xorg.xf86inputlibinput.out + "/share/" + cfgPath;
+        };
 
-    services.xserver.inputClassSections = [
-      (mkX11ConfigForDevice "mouse" "Pointer")
-      (mkX11ConfigForDevice "touchpad" "Touchpad")
-    ];
-  };
+      services.xserver.inputClassSections = [
+        (mkX11ConfigForDevice "mouse" "Pointer")
+        (mkX11ConfigForDevice "touchpad" "Touchpad")
+      ];
+    })
+  ]);
 }

From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kmscon: run agetty under kmscon
Date: Thu, 20 Mar 2025 14:18:50 +0000
Message-ID: <391574.patch.0b68ffcf72d7@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574/commits/0b68ffcf72d7f2563ae40557d37e69d67a783108
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/ttys/getty.nix  | 12 ++++
 nixos/modules/services/ttys/kmscon.nix | 85 ++++++++++++++++++--------
 2 files changed, 70 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
index 01d2858602b6..69558d932162 100644
--- a/nixos/modules/services/ttys/getty.nix
+++ b/nixos/modules/services/ttys/getty.nix
@@ -125,6 +125,18 @@ in
         '';
       };
 
+      kmscon = mkOption {
+        type = types.str;
+        default = gettyCmd "--noclear - -- $$TERM";
+        readOnly = true;
+        visible = false;
+        description = ''
+          This is a read-only option.
+
+          This passes through the arguments required to run agetty under kmscon.
+        '';
+      };
+
     };
 
   };
diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index 70d3e15e6e36..c85ce7100432 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -16,8 +16,7 @@ let
     ;
 
   cfg = config.services.kmscon;
-
-  autologinArg = lib.optionalString (cfg.autologinUser != null) "-f ${cfg.autologinUser}";
+  gettyCmd = config.services.getty.kmscon;
 
   configDir = pkgs.writeTextFile {
     name = "kmscon-config";
@@ -26,19 +25,26 @@ let
   };
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "kmscon" "autologinUser" ] ''
+      Autologin is now handled by the agetty module.
+
+      Check `services.getty.autologinUser` instead.
+    '')
+  ];
+
   options = {
     services.kmscon = {
       enable = mkEnableOption ''
-        kmscon as the virtual console instead of gettys.
-        kmscon is a kms/dri-based userspace virtual terminal implementation.
-        It supports a richer feature set than the standard linux console VT,
-        including full unicode support, and when the video card supports drm
-        should be much faster
+        Use kmscon instead of autovt.
+
+        Kmscon is a simple terminal emulator based on linux kernel mode setting (KMS).
+        It is an attempt to replace the in-kernel VT implementation with a userspace console.
       '';
 
       package = mkPackageOption pkgs "kmscon" { };
 
-      hwRender = mkEnableOption "3D hardware acceleration to render the console";
+      hwRender = mkEnableOption "Enable hardware acceleration + DRM backend";
 
       fonts = mkOption {
         description = "Fonts used by kmscon, in order of priority.";
@@ -63,7 +69,7 @@ in
           nullOr (nonEmptyListOf fontType);
       };
 
-      useXkbConfig = mkEnableOption "" // {
+      useXkbConfig = mkEnableOption "Use XKB" // {
         description = "Whether to configure keymap from xserver keyboard settings.";
       };
 
@@ -80,35 +86,60 @@ in
         default = "";
         example = "--term xterm-256color";
       };
-
-      autologinUser = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = ''
-          Username of the account that will be automatically logged in at the console.
-          If unspecified, a login prompt is shown as usual.
-        '';
-      };
     };
   };
 
   config = mkIf cfg.enable {
-    systemd.packages = [ cfg.package ];
+    meta.maintainers = with lib.maintainers; [ hustlerone ];
+    systemd.packages = [
+      cfg.package
+    ];
 
     systemd.services."kmsconvt@" = {
+      description = "KMS System Console on %I";
+      documentation = [ "man:kmscon(1)" ];
+
+      before = [
+        "getty.target"
+      ];
+
       after = [
-        "systemd-logind.service"
-        "systemd-vconsole-setup.service"
+        "systemd-user-sessions.service"
+        "plymouth-quit-wait.service"
+        "rc-local.service"
       ];
-      requires = [ "systemd-logind.service" ];
 
-      serviceConfig.ExecStart = [
-        ""
-        ''
-          ${cfg.package}/bin/kmscon "--vt=%I" ${cfg.extraOptions} --seats=seat0 --no-switchvt --configdir ${configDir} --login -- ${pkgs.shadow}/bin/login -p ${autologinArg}
-        ''
+      conflicts = [
+        "getty@%i.service"
       ];
 
+      onFailure = [
+        "getty@%i.service"
+      ];
+
+      wantedBy = [
+        "getty.target"
+      ];
+
+      unitConfig = {
+        IgnoreOnIsolate = "yes";
+        ConditionPathExists = "/dev/tty0";
+      };
+
+      serviceConfig = {
+        ExecStart = "${pkgs.kmscon}/bin/kmscon --vt=%I --seats=seat0 --no-switchvt ${
+          lib.optionalString (!cfg.hwRender) "--no-drm"
+        } --configdir ${configDir} --login -- ${gettyCmd}";
+
+        ## I know that usually we'd be using /bin/login directly, but this is what upstream's doing.
+
+        UtmpIdentifier = "%I";
+        TTYPath = "/dev/%I";
+        TTYReset = true;
+        TTYVHangup = true;
+        TTYVTDisallocate = true;
+      };
+
       restartIfChanged = false;
       aliases = [ "autovt@.service" ];
     };

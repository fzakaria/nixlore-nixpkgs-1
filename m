From: "Jonathan Conder" <jono.conder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Mon, 05 Feb 2024 23:19:29 +0000
Message-ID: <286587.patch.2747c3e37d40@nixpkgs.nixlore.dev>
In-Reply-To: <286587@nixpkgs.nixlore.dev>
References: <286587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587/commits/2747c3e37d4069f31c01930071713258fe4c81cd
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/gdm.nix     | 43 +++++++++++++++----
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 6a915a3f2f09..ff9b1673f433 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -71,12 +71,24 @@ in
       debug = mkEnableOption "debugging messages in GDM";
 
       # Auto login options specific to GDM
-      autoLogin.delay = mkOption {
-        type = types.int;
-        default = 0;
-        description = ''
-          Seconds of inactivity after which the autologin will be performed.
-        '';
+      autoLogin = {
+        delay = mkOption {
+          type = types.int;
+          default = 0;
+          description = ''
+            Seconds of inactivity after which the autologin will be performed.
+          '';
+        };
+
+        keyname = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          example = "cryptsetup";
+          description = ''
+            Keyname to set as PAM authtok (to unlock gnome-keyring). See also:
+            {manpage}`pam_systemd_loadkey(8)`.
+          '';
+        };
       };
 
       wayland = mkOption {
@@ -284,7 +296,16 @@ in
     environment.etc."gdm/Xsession".source = config.services.displayManager.sessionData.wrapper;
 
     # GDM LFS PAM modules, adapted somehow to NixOS
-    security.pam.services = {
+    security.pam.services = let
+      # Formats a string for use in `module-arguments`. See `man pam.conf`.
+      formatModuleArgument = token:
+        if lib.hasInfix " " token
+        then "[${lib.replaceStrings ["]"] ["\\]"] token}]"
+        else token;
+
+      keyname = formatModuleArgument "keyname=${cfg.gdm.autoLogin.keyname}";
+      loadkeyArgs = lib.optionalString (cfg.gdm.autoLogin.keyname != null) " ${keyname}";
+    in {
       gdm-launch-environment.text = ''
         auth     required       pam_succeed_if.so audit quiet_success user = gdm
         auth     optional       pam_permit.so
@@ -311,8 +332,10 @@ in
       gdm-autologin.text = ''
         auth      requisite     pam_nologin.so
         auth      required      pam_succeed_if.so uid >= 1000 quiet
+        ${lib.optionalString config.boot.initrd.systemd.enable ''
+          auth       optional ${config.systemd.package}/lib/security/pam_systemd_loadkey.so${loadkeyArgs}
+        ''}
         ${lib.optionalString pamCfg.login.enableGnomeKeyring ''
-          auth       [success=ok default=1]      ${pkgs.gnome.gdm}/lib/security/pam_gdm.so
           auth       optional                    ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so
         ''}
         auth      required      pam_permit.so
@@ -335,8 +358,10 @@ in
         auth       requisite                   pam_faillock.so      preauth
         auth       required                    ${pkgs.fprintd}/lib/security/pam_fprintd.so
         auth       required                    pam_env.so
+        ${lib.optionalString config.boot.initrd.systemd.enable ''
+          auth       optional ${config.systemd.package}/lib/security/pam_systemd_loadkey.so${loadkeyArgs}
+        ''}
         ${lib.optionalString pamCfg.login.enableGnomeKeyring ''
-          auth       [success=ok default=1]      ${pkgs.gnome.gdm}/lib/security/pam_gdm.so
           auth       optional                    ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so
         ''}
 

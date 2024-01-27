From: "avitex" <theavitex@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add component options for gnome-keyring pam module
Date: Sat, 27 Jan 2024 06:08:39 +0000
Message-ID: <284173.patch.605b845c86cc@nixpkgs.nixlore.dev>
In-Reply-To: <284173@nixpkgs.nixlore.dev>
References: <284173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284173/commits/605b845c86cc6ebcb67aa40b8bd276e925afc97b
X-GitHub-Login: avitex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 111be7057afc..eb09f1da1675 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -94,7 +94,7 @@ let
 
   parentConfig = config;
 
-  pamOpts = { config, name, ... }: let cfg = config; in let config = parentConfig; in {
+  pamOpts = { config, options, name, ... }: let cfg = config; in let config = parentConfig; in {
 
     options = {
 
@@ -500,6 +500,15 @@ let
         '';
       };
 
+      gnomeKeyringComponents = lib.genAttrs ["ssh" "secrets" "pkcs11"] (name: mkOption {
+        default = true;
+        type = types.bool;
+        description = lib.mdDoc ''
+          If enabled, the ${name} component will be enabled in the gnome-keyring-daemon
+          started by pam_gnome_keyring.
+        '';
+      });
+
       failDelay = {
         enable = mkOption {
           type = types.bool;
@@ -624,6 +633,12 @@ let
           (map (rule: nameValuePair rule.name (removeAttrs rule [ "name" ])))
           listToAttrs
         ];
+        gnomeKeyringComponents = lib.filter
+          (component: cfg.gnomeKeyringComponents.${component})
+          (lib.attrNames options.gnomeKeyringComponents);
+        gnomeKeyringComponentsArgs = lib.optionals ((lib.length gnomeKeyringComponents) > 0) [
+          ("--components=" + (lib.concatStringsSep "," gnomeKeyringComponents))
+        ];
       in {
         account = autoOrderRules [
           { name = "ldap"; enable = use_ldap; control = "sufficient"; modulePath = "${pam_ldap}/lib/security/pam_ldap.so"; }
@@ -725,7 +740,7 @@ let
               { name = "kwallet5"; enable = cfg.enableKwallet; control = "optional"; modulePath = "${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so"; settings = {
                 kwalletd = "${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5";
               }; }
-              { name = "gnome_keyring"; enable = cfg.enableGnomeKeyring; control = "optional"; modulePath = "${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so"; }
+              { name = "gnome_keyring"; enable = cfg.enableGnomeKeyring; control = "optional"; modulePath = "${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so"; args = gnomeKeyringComponentsArgs; }
               { name = "gnupg"; enable = cfg.gnupg.enable; control = "optional"; modulePath = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so"; settings = {
                 store-only = cfg.gnupg.storeOnly;
               }; }
@@ -790,7 +805,7 @@ let
           { name = "krb5"; enable = config.security.pam.krb5.enable; control = "sufficient"; modulePath = "${pam_krb5}/lib/security/pam_krb5.so"; settings = {
             use_first_pass = true;
           }; }
-          { name = "gnome_keyring"; enable = cfg.enableGnomeKeyring; control = "optional"; modulePath = "${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so"; settings = {
+          { name = "gnome_keyring"; enable = cfg.enableGnomeKeyring; control = "optional"; modulePath = "${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so"; args = gnomeKeyringComponentsArgs; settings = {
             use_authtok = true;
           }; }
         ];
@@ -861,7 +876,7 @@ let
           { name = "kwallet5"; enable = cfg.enableKwallet; control = "optional"; modulePath = "${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so"; settings = {
             kwalletd = "${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5";
           }; }
-          { name = "gnome_keyring"; enable = cfg.enableGnomeKeyring; control = "optional"; modulePath = "${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so"; settings = {
+          { name = "gnome_keyring"; enable = cfg.enableGnomeKeyring; control = "optional"; modulePath = "${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so"; args = gnomeKeyringComponentsArgs; settings = {
             auto_start = true;
           }; }
           { name = "gnupg"; enable = cfg.gnupg.enable; control = "optional"; modulePath = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so"; settings = {

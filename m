From: "avitex" <theavitex@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] disable SSH component in gnome-keyring PAM module if using SSH support in gpg-agent
Date: Sat, 27 Jan 2024 06:08:40 +0000
Message-ID: <284173.patch.e0c893971b4e@nixpkgs.nixlore.dev>
In-Reply-To: <284173@nixpkgs.nixlore.dev>
References: <284173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284173/commits/e0c893971b4edea491a75f5a76fa258e6290dde2
X-GitHub-Login: avitex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index eb09f1da1675..c323256f7c7b 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1,7 +1,7 @@
 # This module provides configuration for the PAM (Pluggable
 # Authentication Modules) system.
 
-{ config, lib, pkgs, ... }:
+{ config, options, lib, pkgs, ... }:
 
 with lib;
 
@@ -500,14 +500,17 @@ let
         '';
       };
 
-      gnomeKeyringComponents = lib.genAttrs ["ssh" "secrets" "pkcs11"] (name: mkOption {
+      gnomeKeyringComponents = lib.genAttrs ["ssh" "secrets" "pkcs11"] (name: mkOption ({
         default = true;
         type = types.bool;
         description = lib.mdDoc ''
           If enabled, the ${name} component will be enabled in the gnome-keyring-daemon
           started by pam_gnome_keyring.
         '';
-      });
+      } // (lib.optionalAttrs (name == "ssh") {
+        default = !config.programs.gnupg.agent.enableSSHSupport;
+        defaultText = lib.literalExpression "!config.programs.gnupg.agent.enableSSHSupport";
+      })));
 
       failDelay = {
         enable = mkOption {

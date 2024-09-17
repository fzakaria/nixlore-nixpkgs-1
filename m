From: "Spencer Heywood" <github@heywoodlh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: option to disable fprint if laptop lid is closed
Date: Tue, 17 Sep 2024 23:37:33 +0000
Message-ID: <342676.patch.5cbca694baed@nixpkgs.nixlore.dev>
In-Reply-To: <342676@nixpkgs.nixlore.dev>
References: <342676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342676/commits/5cbca694baed6aa9b9cf1401b548d6adae10c32b
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix              | 23 +++++++++++++++++++++
 nixos/modules/services/security/fprintd.nix | 18 ++++++++++++++++
 2 files changed, 41 insertions(+)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index e0834c54d91f..23ad1efc7e16 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -267,6 +267,15 @@ let
         '';
       };
 
+      fprintAuthSkipLidClose = lib.mkOption {
+        default = config.services.fprintd.lid.authSkipLidClose;
+        defaultText = lib.literalExpression "config.services.fprintd.lid.authSkipLidClose";
+        type = lib.types.bool;
+        description = ''
+          If set, fprint will not be used while the laptop lid is closed.
+        '';
+      };
+
       oathAuth = lib.mkOption {
         default = config.security.pam.oath.enable;
         defaultText = lib.literalExpression "config.security.pam.oath.enable";
@@ -708,6 +717,20 @@ let
           (let dp9ik = config.security.pam.dp9ik; in { name = "p9"; enable = dp9ik.enable; control = dp9ik.control; modulePath = "${pkgs.pam_dp9ik}/lib/security/pam_p9.so"; args = [
             dp9ik.authserver
           ]; })
+          (let
+            lid = pkgs.writeShellScript "fprintd-lid.sh" ''
+              if ${pkgs.gnugrep}/bin/grep -q closed ${lib.escapeShellArg config.services.fprintd.lid.path}; then
+                exit 1
+              fi
+              true
+            '';
+          in {
+            name = "fprintd-lid";
+            enable = cfg.fprintAuthSkipLidClose;
+            control = "[success=ignore default=1]";
+            modulePath = "${pkgs.linux-pam}/lib/security/pam_exec.so";
+            args = ["quiet" "${lid}"];
+          })
           { name = "fprintd"; enable = cfg.fprintAuth; control = "sufficient"; modulePath = "${config.services.fprintd.package}/lib/security/pam_fprintd.so"; }
         ] ++
           # Modules in this block require having the password set in PAM_AUTHTOK.
diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
index ea6d6189d248..5e05fbba70ab 100644
--- a/nixos/modules/services/security/fprintd.nix
+++ b/nixos/modules/services/security/fprintd.nix
@@ -38,6 +38,24 @@ in
           '';
         };
       };
+
+      lid = {
+        authSkipLidClose = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = ''
+            Disable fprint auth when laptop with built-in fingerprint reader has lid closed. Useful for docked laptops.
+          '';
+        };
+        path = lib.mkOption {
+          type = lib.types.str;
+          default = "/proc/acpi/button/lid/LID/state";
+          example = "/proc/acpi/button/lid/LID/state";
+          description = ''
+            Path to lid state file.
+          '';
+        };
+      };
     };
   };
 

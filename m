From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: Add security.pam.fprintd.enable option
Date: Wed, 07 May 2025 19:36:01 +0000
Message-ID: <405034.patch.c5e05b628d92@nixpkgs.nixlore.dev>
In-Reply-To: <405034@nixpkgs.nixlore.dev>
References: <405034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405034/commits/c5e05b628d92f37ba435d6f17453973a19032efd
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to use my fingerprint reader for `sudo` authentication _only_.

This change makes it possible to enable fingerprint auth on a per PAM service basis like:
``` nix
{
  services.fprintd.enable = true;

  # Don't enable fprintAuth for all services
  security.pam.fprintd.enable = false;

  # But only fer the sudo service
  security.pam.services.sudo.fprintAuth = true;
}
```
---
 nixos/modules/security/pam.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index ad4e32e82561..31bc73c2572b 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -296,7 +296,7 @@ let
         };
 
         fprintAuth = lib.mkOption {
-          default = config.services.fprintd.enable;
+          default = config.security.pam.fprintd.enable;
           defaultText = lib.literalExpression "config.services.fprintd.enable";
           type = lib.types.bool;
           description = ''
@@ -1784,6 +1784,20 @@ in
       };
     };
 
+    security.pam.fprintd = {
+      enable = lib.mkOption {
+        default = config.services.fprintd.enable;
+        defaultText = lib.literalExpression "config.security.fprintd.enable";
+        type = lib.types.bool;
+        description = ''
+          Enables fprintd PAM (`pam_fprintd`) module.
+
+          If set, fingerprint reader will be used (if exists and
+          your fingerprints are enrolled).
+        '';
+      };
+    };
+
     security.pam.krb5 = {
       enable = lib.mkOption {
         default = config.security.krb5.enable;

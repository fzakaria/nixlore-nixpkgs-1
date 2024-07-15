From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] fix documentation warnings
Date: Mon, 15 Jul 2024 22:26:54 +0000
Message-ID: <327498.patch.b35258d59dc2@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/b35258d59dc24d980b5f6000538cfba5c59c5f00
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/certificates/default.nix | 14 +++++++++-----
 nixos/modules/security/certificates/local.nix   | 13 +++++++++++++
 .../security/certificates/specification.nix     | 17 +++++++++++++++--
 .../security/certificates/vault/default.nix     |  3 +++
 4 files changed, 40 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/security/certificates/default.nix b/nixos/modules/security/certificates/default.nix
index 341656543d2e..83ef401cf96d 100644
--- a/nixos/modules/security/certificates/default.nix
+++ b/nixos/modules/security/certificates/default.nix
@@ -1,17 +1,21 @@
 # TODO: Make a utility library of common functions that authorities will want.
 { lib, config, options, pkgs, ... }:
 let
-  inherit (lib) evalModules mapAttrs mapAttrsToList mkOption types;
+  inherit (lib) evalModules getAttr mapAttrs mapAttrsToList mkOption types;
   # TODO: option names could probably be changed
   top = options.security.certificates;
 
   # collect all the authorities defined under
   # `security.certificates.authorities` and map to their settings
   authorities = lib.pipe
-    (evalModules { modules = top.authorities.type.getSubModules; }).options [
-    (lib.filterAttrs (name: _: name != "_module"))
-    (mapAttrs (_: value: value.settings or (mkOption { })))
-  ];
+    top.authorities.type.getSubModules
+    [
+      (modules: { inherit modules; })
+      evalModules
+      (getAttr "options")
+      (lib.filterAttrs (name: _: name != "_module"))
+      (mapAttrs (_: value: value.settings or (mkOption { })))
+    ];
 in
 {
   options.security.certificates = with types; {
diff --git a/nixos/modules/security/certificates/local.nix b/nixos/modules/security/certificates/local.nix
index 473e880ad332..05f932a641be 100644
--- a/nixos/modules/security/certificates/local.nix
+++ b/nixos/modules/security/certificates/local.nix
@@ -26,13 +26,26 @@ in
     security.certificates.authorities.local = with types; {
       roots = mkOption {
         type = attrsOf (submodule modules.root);
+        description = ''
+          Certificate Authority roots to generate for signing certificates.
+        '';
         default = { default = { CN = "Self Signed CA"; }; };
       };
       settings = mkOption {
         type = submodule modules.settings;
+        description = ''
+          Per certificate options specific to the "local" authority.
+        '';
         default = { };
       };
     };
+    # description = ''
+    #   Generates a basic Certificate Authority locally which is then used to
+    #   sign certificates.
+    #   :::{.warn}
+    #   Primarily meant for testing purposes.
+    #   :::
+    # '';
   };
   # TODO: Certificate renewal
   config =
diff --git a/nixos/modules/security/certificates/specification.nix b/nixos/modules/security/certificates/specification.nix
index 668a78890bc8..98963dec0cd2 100644
--- a/nixos/modules/security/certificates/specification.nix
+++ b/nixos/modules/security/certificates/specification.nix
@@ -88,6 +88,7 @@ let
                 default = 2048;
               };
             };
+            description = "RSA private key";
           };
           ecdsa = mkOption {
             type = submodule {
@@ -100,10 +101,20 @@ let
                 default = "prime256v1";
               };
             };
-            description = "Elliptic Curve DSA";
+            description = "Elliptic Curve DSA private key";
+          };
+        };
+        description = ''
+          The type of key-pair to generate for the certificate.
+          :::{.note}
+          The key will be generated at runtime and never exist within the store
+          :::
+        '';
+        default = {
+          rsa = {
+            size = 2048;
           };
         };
-        default = { rsa = { size = 2048; }; };
       };
       names = mkOption {
         type = attrsOf str;
@@ -150,6 +161,8 @@ in
       description = ''
         Authority used to provide the certificate.
       '';
+      defaultText = lib.literalExpression
+        "config.security.certificates.defaultAuthority";
       default = defaultAuthority;
     };
 
diff --git a/nixos/modules/security/certificates/vault/default.nix b/nixos/modules/security/certificates/vault/default.nix
index ce080e3621d2..fe55a2294f78 100644
--- a/nixos/modules/security/certificates/vault/default.nix
+++ b/nixos/modules/security/certificates/vault/default.nix
@@ -47,6 +47,9 @@ in
           };
         };
       };
+      description = ''
+        Per certificate options specific to the "vault" authority.
+      '';
       default = { };
     };
   };

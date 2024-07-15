From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] squash! nixos/security: add certificates module
Date: Mon, 15 Jul 2024 22:26:49 +0000
Message-ID: <327498.patch.7ff0561dab82@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/7ff0561dab82ab45834dfac78f26e9695145c858
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moved certificate specification to seperate file
---
 .../modules/security/certificates/default.nix | 180 +++---------------
 .../security/certificates/specification.nix   | 148 ++++++++++++++
 2 files changed, 171 insertions(+), 157 deletions(-)
 create mode 100644 nixos/modules/security/certificates/specification.nix

diff --git a/nixos/modules/security/certificates/default.nix b/nixos/modules/security/certificates/default.nix
index a11418995f9f..4f050a9d4198 100644
--- a/nixos/modules/security/certificates/default.nix
+++ b/nixos/modules/security/certificates/default.nix
@@ -9,161 +9,17 @@ let
     types;
   # TODO: option names could probably be changed
   top = options.security.certificates;
-  modules = with types; rec {
-    # Module of options for generated certificate files
-    file = {
-      options = {
-        path = mkOption {
-          type = path;
-          description = "The path to create the file at.";
-          example = "/var/lib/myservice/cert.pem";
-        };
-        owner = mkOption {
-          type = str;
-          description = "Owner of the created file";
-          default = "root";
-        };
-        group = mkOption {
-          type = str;
-          description = "Group of the created file";
-          default = "root";
-        };
-        mode = mkOption {
-          type = str;
-          description = "Octal permissions for the created file";
-          default = "0400";
-          example = "0440";
-        };
-      };
-    };
-    # Options for generated certificate
-    request = {
-      options = {
-        CN = mkOption {
-          type = str;
-          description = "Certificate Common Name";
-          example = "host.network.example";
-        };
-        hosts = mkOption {
-          description = ''
-            Subject Alternate Names for the certificate, can be provided as either
-            a list of host names or specified by type.
-          '';
-          type = coercedTo
-            (listOf str)
-            (hosts: { dns = hosts; })
-            (submodule {
-              options = {
-                dns = mkOption {
-                  type = listOf str;
-                  description =
-                    "DNS SANs.";
-                  default = [ ];
-                };
-                ip = mkOption {
-                  type = listOf str;
-                  description =
-                    "IP SANs.";
-                  default = [ ];
-                };
-              };
-            });
-          default = { };
-        };
-        key = {
-          algo = mkOption {
-            type = enum [ "rsa" "ecdsa" ];
-            description = "Key algorithim used to generate private key.";
-            defaultText = "Provider dependent";
-          };
-          size = mkOption {
-            type = ints.positive;
-            description = "Key length in bits";
-            defaultText = "Provider dependent";
-          };
-        };
-        names = mkOption {
-          type = attrsOf str;
-          description = "Additional X.509 Subject fields.";
-          example = ''
-            {
-              O = "Example Ltd";
-              C = "My Country";
-              S = "My State or Province";
-            }
-          '';
-          default = { };
-        };
-      };
-    };
-    # collect all the authorities defined under 
-    # `security.certificates.authorities` and map to their settings
-    authorities = lib.pipe
-      (evalModules {
-        modules = top.authorities.type.getSubModules;
-      }).options
-      [
-        (lib.filterAttrs (name: _: name != "_module"))
-        (mapAttrs (_: value: value.settings or (mkOption { })))
-      ];
-    # top certificate specification option
-    specification = { name, ... }: {
-      options = {
-        service = mkOption {
-          type = str;
-          description = ''
-            The systemd service that will become `active` once the certificate is
-            installed and ready for use.
-            ::: {.note}
-            This option is generally set by the authority and should not be 
-            changed by the user.
-            :::  
-          '';
-          default = "certificate@${name}";
-        };
 
-        request = mkOption {
-          type = submodule request;
-          description = ''
-            Certificate specification.
-            ::: {.note}
-            Not all authorities will support all options.
-            :::
-          '';
-        };
-
-        authority = mkOption {
-          type = attrTag authorities;
-          description = ''
-            Authority used to provide the certificate.
-          '';
-          default = config.security.certificates.defaultAuthority;
-        };
-
-        certificate = mkOption {
-          type = submodule file;
-          description = ''
-            File to place the public certificate at.
-          '';
-        };
-
-        private_key = mkOption {
-          type = submodule file;
-          description = ''
-            File to place the private key at.
-          '';
-        };
-
-        ca = mkOption {
-          type = nullOr (submodule file);
-          description = ''
-            File to place the issuers public certificate at at.
-          '';
-          default = null;
-        };
-      };
-    };
-  };
+  # collect all the authorities defined under 
+  # `security.certificates.authorities` and map to their settings
+  authorities = lib.pipe
+    (evalModules {
+      modules = top.authorities.type.getSubModules;
+    }).options
+    [
+      (lib.filterAttrs (name: _: name != "_module"))
+      (mapAttrs (_: value: value.settings or (mkOption { })))
+    ];
 in
 {
   options.security.certificates =
@@ -174,7 +30,17 @@ in
           Certificate specifications, certificates defined within here will be 
           generated and installed on the host at run time.
         '';
-        type = attrsOf (submodule modules.specification);
+        type = attrsOf (submoduleWith {
+          modules = [
+            (import ./specification.nix)
+            {
+              config._module.args = { 
+                inherit (config.security.certificates) defaultAuthority;
+                inherit authorities;
+              };
+            }
+          ];
+        });
         default = { };
       };
 
@@ -199,7 +65,7 @@ in
       # TODO: Is this a good way to do this? Is a enum str (attrNames authorities)
       # a better way to do this?
       defaultAuthority = mkOption {
-        type = attrTag modules.authorities;
+        type = attrTag authorities;
         description = ''
           Default certificate authority to use
         '';
@@ -224,7 +90,7 @@ in
               a option
             '';
           })
-          modules.authorities
+          authorities
       );
 
       systemd.targets = {
diff --git a/nixos/modules/security/certificates/specification.nix b/nixos/modules/security/certificates/specification.nix
new file mode 100644
index 000000000000..6deda27c1e95
--- /dev/null
+++ b/nixos/modules/security/certificates/specification.nix
@@ -0,0 +1,148 @@
+{ lib, name, authorities, defaultAuthority, ... }:
+let
+  inherit (lib)
+    mkOption
+    types;
+  # Module of options for generated certificate files
+  file = with types; {
+    options = {
+      path = mkOption {
+        type = path;
+        description = "The path to create the file at.";
+        example = "/var/lib/myservice/cert.pem";
+      };
+      owner = mkOption {
+        type = str;
+        description = "Owner of the created file";
+        default = "root";
+      };
+      group = mkOption {
+        type = str;
+        description = "Group of the created file";
+        default = "root";
+      };
+      mode = mkOption {
+        type = str;
+        description = "Octal permissions for the created file";
+        default = "0400";
+        example = "0440";
+      };
+    };
+  };
+  # Options for generated certificate
+  request = with types; {
+    options = {
+      CN = mkOption {
+        type = str;
+        description = "Certificate Common Name";
+        example = "host.network.example";
+      };
+      hosts = mkOption {
+        description = ''
+          Subject Alternate Names for the certificate, can be provided as either
+          a list of host names or specified by type.
+        '';
+        type = coercedTo
+          (listOf str)
+          (hosts: { dns = hosts; })
+          (submodule {
+            options = {
+              dns = mkOption {
+                type = listOf str;
+                description =
+                  "DNS SANs.";
+                default = [ ];
+              };
+              ip = mkOption {
+                type = listOf str;
+                description =
+                  "IP SANs.";
+                default = [ ];
+              };
+            };
+          });
+        default = { };
+      };
+      key = {
+        algo = mkOption {
+          type = enum [ "rsa" "ecdsa" ];
+          description = "Key algorithim used to generate private key.";
+          defaultText = "Provider dependent";
+        };
+        size = mkOption {
+          type = ints.positive;
+          description = "Key length in bits";
+          defaultText = "Provider dependent";
+        };
+      };
+      names = mkOption {
+        type = attrsOf str;
+        description = "Additional X.509 Subject fields.";
+        example = ''
+          {
+            O = "Example Ltd";
+            C = "My Country";
+            S = "My State or Province";
+          }
+        '';
+        default = { };
+      };
+    };
+  };
+in
+{
+  options = with types; {
+    service = mkOption {
+      type = str;
+      description = ''
+        The systemd service that will become `active` once the certificate is
+        installed and ready for use.
+        ::: {.note}
+        This option is generally set by the authority and should not be 
+        changed by the user.
+        :::  
+      '';
+      default = "certificate@${name}";
+    };
+
+    request = mkOption {
+      type = submodule request;
+      description = ''
+        Certificate specification.
+        ::: {.note}
+        Not all authorities will support all options.
+        :::
+      '';
+    };
+
+    authority = mkOption {
+      type = attrTag authorities;
+      description = ''
+        Authority used to provide the certificate.
+      '';
+      default = defaultAuthority;
+    };
+
+    certificate = mkOption {
+      type = submodule file;
+      description = ''
+        File to place the public certificate at.
+      '';
+    };
+
+    private_key = mkOption {
+      type = submodule file;
+      description = ''
+        File to place the private key at.
+      '';
+    };
+
+    ca = mkOption {
+      type = nullOr (submodule file);
+      description = ''
+        File to place the issuers public certificate at at.
+      '';
+      default = null;
+    };
+  };
+}

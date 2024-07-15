From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] split specification.nix and refactor specification
Date: Mon, 15 Jul 2024 22:26:58 +0000
Message-ID: <327498.patch.36104f5368ec@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/36104f5368ec7a8207c2b4b22d896a6d0b2863ce
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/security/certificates/default.nix |  37 +-
 nixos/modules/security/certificates/local.nix | 127 +++---
 .../security/certificates/specification.nix   | 368 ------------------
 .../certificates/specification/default.nix    | 298 ++++++++++++++
 .../specification/extensions/default.nix      |  71 ++++
 .../extensions/subjectAltName.nix             |  53 +++
 .../certificates/specification/privateKey.nix |  83 ++++
 .../security/certificates/vault/default.nix   | 168 ++++----
 nixos/tests/certificates/default.nix          |  40 +-
 9 files changed, 696 insertions(+), 549 deletions(-)
 delete mode 100644 nixos/modules/security/certificates/specification.nix
 create mode 100644 nixos/modules/security/certificates/specification/default.nix
 create mode 100644 nixos/modules/security/certificates/specification/extensions/default.nix
 create mode 100644 nixos/modules/security/certificates/specification/extensions/subjectAltName.nix
 create mode 100644 nixos/modules/security/certificates/specification/privateKey.nix

diff --git a/nixos/modules/security/certificates/default.nix b/nixos/modules/security/certificates/default.nix
index 64e09d8de6fc..99aeb32ecd8c 100644
--- a/nixos/modules/security/certificates/default.nix
+++ b/nixos/modules/security/certificates/default.nix
@@ -1,10 +1,9 @@
 # TODO: Make a utility library of common functions that authorities will want.
-{
-  lib,
-  config,
-  options,
-  pkgs,
-  ...
+{ lib
+, config
+, options
+, pkgs
+, ...
 }:
 let
   inherit (lib)
@@ -29,15 +28,15 @@ let
   ];
 in
 {
-  options.security.certificates = with types; {
+  options.security.certificates = {
     specifications = mkOption {
       description = ''
         Certificate specifications, certificates defined within here will be
         generated and installed on the host at run time.
       '';
-      type = attrsOf (submoduleWith {
+      type = types.attrsOf (types.submoduleWith {
         modules = [
-          (import ./specification.nix)
+          (import ./specification)
           {
             config._module.args = {
               inherit (config.security.certificates) defaultAuthority;
@@ -56,7 +55,7 @@ in
     # TODO: There's probably a better way to do this but I haven't figured
     # it out yet.
     authorities = mkOption {
-      type = submodule { };
+      type = types.submodule { };
       description = ''
         Authority modules for use in certificate specifications.
         :::{.warn}
@@ -70,7 +69,7 @@ in
     # TODO: Is this a good way to do this? Is a enum str (attrNames authorities)
     # a better way to do this?
     defaultAuthority = mkOption {
-      type = attrTag authorities;
+      type = types.attrTag authorities;
       description = ''
         Default certificate authority to use
       '';
@@ -87,13 +86,15 @@ in
     in
     {
       assertions = (
-        mapAttrsToList (name: settings: {
-          assertion = (settings._type or null) == "option";
-          message = ''
-            security.certificate.authorities.${name}.settings must be declared as
-            a option
-          '';
-        }) authorities
+        mapAttrsToList
+          (name: settings: {
+            assertion = (settings._type or null) == "option";
+            message = ''
+              security.certificate.authorities.${name}.settings must be declared as
+              a option
+            '';
+          })
+          authorities
       );
 
       systemd.targets = {
diff --git a/nixos/modules/security/certificates/local.nix b/nixos/modules/security/certificates/local.nix
index 385ce1c183d2..6a3dc4e2dfa8 100644
--- a/nixos/modules/security/certificates/local.nix
+++ b/nixos/modules/security/certificates/local.nix
@@ -1,13 +1,11 @@
-{
-  lib,
-  config,
-  pkgs,
-  ...
+{ lib
+, config
+, pkgs
+, ...
 }:
 let
   inherit (pkgs) writeText;
   inherit (lib)
-    concatStringsSep
     escapeShellArg
     filterAttrs
     mapAttrs
@@ -20,16 +18,16 @@ let
   lib-cert = import ./lib.nix { inherit lib; };
   toOpenSSLShell = lib-cert.openssl.toShell;
   cfg = config.security.certificates.authorities.local;
-  modules = with types; {
+  modules = {
     root.options = {
       CN = mkOption {
-        type = str;
+        type = types.str;
         description = "Common Name";
       };
     };
     settings.options = {
       root = mkOption {
-        type = str;
+        type = types.str;
         description = "Root certificate to use.";
         default = "default";
       };
@@ -38,9 +36,9 @@ let
 in
 {
   options = {
-    security.certificates.authorities.local = with types; {
+    security.certificates.authorities.local = {
       roots = mkOption {
-        type = attrsOf (submodule modules.root);
+        type = types.attrsOf (types.submodule modules.root);
         description = ''
           Certificate Authority roots to generate for signing certificates.
         '';
@@ -51,7 +49,7 @@ in
         };
       };
       settings = mkOption {
-        type = submodule modules.settings;
+        type = types.submodule modules.settings;
         description = ''
           Per certificate options specific to the "local" authority.
         '';
@@ -63,23 +61,25 @@ in
   config =
     let
       # config sections for defined CA roots
-      rootsConfig = mapAttrs (
-        name: root:
-        let
-          dir = "$ENV::STATE_DIRECTORY/${name}";
-        in
-        {
-          certificate = "${dir}/ca.cert.pem";
-          private_key = "${dir}/ca.key.pem";
-          database = "${dir}/index.txt";
-          serial = "${dir}/serial";
-          new_certs_dir = "${dir}";
-          policy = "policy_default";
-          default_md = "sha256";
-          default_days = 365;
-          copy_extensions = "copy";
-        }
-      ) cfg.roots;
+      rootsConfig = mapAttrs
+        (
+          name: root:
+            let
+              dir = "$ENV::STATE_DIRECTORY/${name}";
+            in
+            {
+              certificate = "${dir}/ca.cert.pem";
+              private_key = "${dir}/ca.key.pem";
+              database = "${dir}/index.txt";
+              serial = "${dir}/serial";
+              new_certs_dir = "${dir}";
+              policy = "policy_default";
+              default_md = "sha256";
+              default_days = 365;
+              copy_extensions = "copy";
+            }
+        )
+        cfg.roots;
       # config for signing certificates
       authorityConfig = {
         ca.default_ca = cfg.settings.root;
@@ -110,7 +110,6 @@ in
       opensslCnf = writeText "cert-local-config" (lib-cert.openssl.toConfigFile { } authorityConfig);
       # base service config
       baseService = {
-        wantedBy = [ "multi-user.target" ];
         path = [
           pkgs.openssl
           pkgs.util-linux
@@ -128,29 +127,31 @@ in
     {
       systemd.services = mkMerge (
         # Generate all local roots
-        (mapAttrsToList (name: root: {
-          "certificate-local@${name}" = mkMerge [
-            baseService
-            {
-              description = "Generates CA roots for ";
-              script = ''
-                mkdir -m 0700 -p ./${name}
-                touch ./${name}/index.txt
-                echo 00 > ./${name}/serial
-                ${toOpenSSLShell "req" {
-                  config = opensslCnf;
-                  x509 = true;
-                  nodes = true;
-                  days = 365;
-                  newkey = "rsa:2048";
-                  keyout = "${name}/ca.key.pem";
-                  out = "${name}/ca.cert.pem";
-                  subj = "/CN=${root.CN}";
-                }}
-              '';
-            }
-          ];
-        }) cfg.roots)
+        (mapAttrsToList
+          (name: root: {
+            "certificate-local-${name}" = mkMerge [
+              baseService
+              {
+                description = "Generates CA roots for ";
+                script = ''
+                  mkdir -m 0700 -p ./${name}
+                  touch ./${name}/index.txt
+                  echo 00 > ./${name}/serial
+                  ${toOpenSSLShell "req" {
+                    config = opensslCnf;
+                    x509 = true;
+                    nodes = true;
+                    days = 365;
+                    newkey = "rsa:2048";
+                    keyout = "${name}/ca.key.pem";
+                    out = "${name}/ca.cert.pem";
+                    subj = "/CN=${root.CN}";
+                  }}
+                '';
+              }
+            ];
+          })
+          cfg.roots)
         # Generate requested certificates
         ++ (pipe config.security.certificates.specifications [
           # Get only the specifications with local as the authority
@@ -158,14 +159,14 @@ in
           # Generate services to create the certificates
           (mapAttrsToList (
             name:
-            {
-              authority,
-              service,
-              scripts,
-              ...
+            { authority
+            , service
+            , output
+            , ...
             }:
             let
               inherit (authority.local) root;
+              inherit (output) scripts;
               path = file: escapeShellArg "./${name}/${file}";
               key = path "key.pem";
               crt = path "crt.pem";
@@ -181,17 +182,17 @@ in
               "${service}" = mkMerge [
                 baseService
                 {
-                  requires = [ "certificate-local@${root}.service" ];
-                  after = [ "certificate-local@${root}.service" ];
+                  requires = [ "certificate-local-${root}.service" ];
+                  after = [ "certificate-local-${root}.service" ];
                   # Certificate generation happens under a DynamicUser with
                   # limited permissions, installation occurs after with root
                   # permissions.
                   script = ''
                     mkdir -m 0700 -p ${path ""}
-                    ${scripts.key} > ${key}
-                    ${scripts.csr} < ${key} | flock ./lock ${signRequest} > ${crt}
+                    ${scripts.mkKey} > ${key}
+                    ${scripts.mkCSR} < ${key} | flock ./lock ${signRequest} > ${crt}
                   '';
-                  serviceConfig.ExecStartPost = [ "+${scripts.install} ${key} ${crt} ${ca}" ];
+                  serviceConfig.ExecStartPost = [ "+${scripts.doInstall} ${key} ${crt} ${ca}" ];
                 }
               ];
             }
diff --git a/nixos/modules/security/certificates/specification.nix b/nixos/modules/security/certificates/specification.nix
deleted file mode 100644
index 40e3730ce16f..000000000000
--- a/nixos/modules/security/certificates/specification.nix
+++ /dev/null
@@ -1,368 +0,0 @@
-{
-  lib,
-  config,
-  pkgs,
-  name,
-  authorities,
-  defaultAuthority,
-  ...
-}:
-let
-  inherit (lib)
-    attrNames
-    concatLines
-    elemAt
-    escapeShellArg
-    imap1
-    isList
-    listToAttrs
-    mapAttrsToList
-    mergeAttrsList
-    optional
-    pipe
-    mkOption
-    types
-    ;
-  lib-cert = import ./lib.nix { inherit lib; };
-  # Module of options for generated certificate files
-  file = with types; {
-    options = {
-      path = mkOption {
-        type = path;
-        description = "The path to create the file at.";
-        example = "/var/lib/myservice/cert.pem";
-      };
-      owner = mkOption {
-        type = str;
-        description = "Owner of the created file";
-        default = "root";
-      };
-      group = mkOption {
-        type = str;
-        description = "Group of the created file";
-        default = "root";
-      };
-      mode = mkOption {
-        type = str;
-        description = "Octal permissions for the created file";
-        default = "0400";
-        example = "0440";
-      };
-    };
-  };
-  # Options for generated certificate
-  request = with types; {
-    options = {
-      CN = mkOption {
-        type = str;
-        description = "Certificate Common Name";
-        example = "host.network.example";
-      };
-      hosts = mkOption {
-        description = ''
-          Subject Alternate Names for the certificate, can be provided as either
-          a list of host names or specified by type.
-        '';
-        type = coercedTo (listOf str) (hosts: { DNS = hosts; }) (submodule {
-          options = {
-            DNS = mkOption {
-              type = listOf str;
-              description = "DNS SANs.";
-              default = [ ];
-            };
-            IP = mkOption {
-              type = listOf str;
-              description = "IP SANs.";
-              default = [ ];
-            };
-          };
-        });
-        default = { };
-      };
-      key = mkOption {
-        type = attrTag {
-          rsa = mkOption {
-            type = submodule {
-              options.size = mkOption {
-                type = ints.positive;
-                description = ''
-                  RSA key size in bits
-                '';
-                default = 2048;
-              };
-            };
-            description = "RSA private key";
-          };
-          ecdsa = mkOption {
-            type = submodule {
-              options.curve = mkOption {
-                type = str;
-                description = ''
-                  Named elliptic curve to use for key generation.
-                  See `openssl ecparam -list_curves`
-                '';
-                default = "prime256v1";
-              };
-            };
-            description = "Elliptic Curve DSA private key";
-          };
-        };
-        description = ''
-          The type of key-pair to generate for the certificate.
-          :::{.note}
-          The key will be generated at runtime and never exist within the store
-          :::
-        '';
-        default = {
-          rsa = {
-            size = 2048;
-          };
-        };
-      };
-      names = mkOption {
-        type = attrsOf str;
-        description = "Additional X.509 Subject fields.";
-        example = ''
-          {
-            O = "Example Ltd";
-            C = "My Country";
-            S = "My State or Province";
-          }
-        '';
-        default = { };
-      };
-    };
-  };
-in
-{
-  options = with types; {
-    service = mkOption {
-      type = str;
-      description = ''
-        The systemd service that will become `active` once the certificate is
-        installed and ready for use.
-        ::: {.note}
-        This option is generally set by the authority and should not be
-        changed by the user.
-        :::
-      '';
-      default = "certificate@${name}";
-    };
-
-    request = mkOption {
-      type = submodule request;
-      description = ''
-        Certificate specification.
-        ::: {.note}
-        Not all authorities will support all options.
-        :::
-      '';
-    };
-
-    authority = mkOption {
-      type = attrTag authorities;
-      description = ''
-        Authority used to provide the certificate.
-      '';
-      defaultText = lib.literalExpression "config.security.certificates.defaultAuthority";
-      default = defaultAuthority;
-    };
-
-    certificate = mkOption {
-      type = submodule file;
-      description = ''
-        File to place the public certificate at.
-      '';
-    };
-
-    private_key = mkOption {
-      type = submodule file;
-      description = ''
-        File to place the private key at.
-      '';
-    };
-
-    ca = mkOption {
-      type = nullOr (submodule file);
-      description = ''
-        File to place the issuers public certificate at at.
-      '';
-      default = null;
-    };
-
-    # Internal options for use by authorities
-    openssl = {
-      config = mkOption {
-        type = attrsOf (
-          attrsOf (oneOf [
-            bool
-            number
-            str
-            (listOf (oneOf [
-              bool
-              number
-              str
-            ]))
-          ])
-        );
-        description = ''
-          The resultant CSR structures as a OpenSSL config file. suitable for
-          passing to `openssl req`.
-          ::: {.note}
-          This will typically be used to generate `configFile` and auto
-          generated from the certificate specification.
-          :::
-        '';
-        visible = false;
-      };
-
-      configFile = mkOption {
-        type = path;
-        description = ''
-          A OpenSSL config file that when passed to `openssl req` will result in
-          a "Certificate Signing Request" corresponding to the specification.
-          ::: {.note}
-          This will typically be auto generated from `config`
-          :::
-        '';
-        visible = false;
-      };
-    };
-
-    scripts = {
-      csr = mkOption {
-        type = pathInStore;
-        description = ''
-          A executable that when run will read the private key on stdin and output
-          a Certificate Signing Request on stdout in PEM format.
-          ::: {.warn}
-          Store objects are world readable and MUST not contain any secrets. As
-          such keys and certificates are generated at runtime not buildtime.
-          :::
-        '';
-        visible = false;
-      };
-
-      key = mkOption {
-        type = pathInStore;
-        description = ''
-          A executable that when run will produce a private key on stdout in PEM
-          format.
-          ::: {.warn}
-          Store objects are world readable and MUST not contain any secrets. As
-          such keys and certificates are generated at runtime not buildtime.
-          :::
-        '';
-      };
-
-      install = mkOption {
-        type = pathInStore;
-        description = ''
-          A executable that takes 3 path arguments to the private key file,
-          certificate file, and certificate authority certificate file. Then
-          copies those file to their destinations ensuring correct permissions.
-        '';
-      };
-    };
-  };
-
-  config =
-    let
-      openssl = cmd: args: "${pkgs.openssl}/bin/${lib-cert.openssl.toShell cmd args}";
-    in
-    {
-      openssl = {
-        config =
-          let
-            dnSect = "${name}_distringished_name";
-            extSect = "${name}_extensions";
-            sanSect = "${name}_subjectAltName";
-          in
-          {
-            "req" = {
-              prompt = "no";
-              distinguished_name = dnSect;
-              req_extensions = extSect;
-            };
-            # Distinguished Name
-            ${dnSect} = {
-              inherit (config.request) CN;
-            } // config.request.names;
-            # Extensions
-            ${extSect} = {
-              subjectAltName = "@${sanSect}";
-            };
-            # Subject Alternative Names
-            ${sanSect} = lib-cert.openssl.toMultiVals config.request.hosts;
-          };
-
-        configFile = pkgs.writeText "${name}-openssl.cnf" (
-          lib-cert.openssl.toConfigFile { } config.openssl.config
-        );
-      };
-      scripts = {
-        csr = pkgs.writeShellScript "${name}-mkcsr" (
-          openssl "req" {
-            config = config.openssl.configFile;
-            outform = "PEM";
-            batch = true;
-            new = true;
-            key = "/dev/stdin";
-          }
-        );
-
-        key = pkgs.writeShellScript "${name}-mkkey" (
-          let
-            inherit (config.request) key;
-          in
-          if (key ? rsa) then
-            openssl "genpkey" {
-              outform = "PEM";
-              algorithm = "RSA";
-              pkeyopt = "rsa_keygen_bits:${toString key.rsa.size}";
-            }
-          else if (key ? ecdsa) then
-            openssl "ecparam" {
-              outform = "PEM";
-              name = key.ecdsa.curve;
-              genkey = true;
-            }
-          else
-            abort "Unknown key type: ${elemAt (attrNames key) 0}"
-        );
-
-        install = pkgs.writeShellScript "${name}-install" (
-          let
-            install =
-              src:
-              {
-                path,
-                owner ? "$(id -u)",
-                group ? "$(id -g)",
-                mode ? "0600",
-              }:
-              "${pkgs.coreutils}/bin/install ${
-                lib.cli.toGNUCommandLineShell { } {
-                  inherit owner group mode;
-                  D = true;
-                  verbose = true;
-                  compare = true;
-                }
-              } ${src} ${escapeShellArg path}";
-          in
-          concatLines (
-            [
-              ''
-                PKEY=''${1:-/dev/null}
-                CERT=''${2:-/dev/null}
-                CA=''${3:-/dev/null}
-              ''
-            ]
-            ++ (optional (config ? private_key) (install "$PKEY" config.private_key))
-            ++ (optional (config ? private_key) (install "$CERT" config.certificate))
-            ++ (optional (config ? ca) (install "$CA" config.ca))
-          )
-        );
-      };
-    };
-}
diff --git a/nixos/modules/security/certificates/specification/default.nix b/nixos/modules/security/certificates/specification/default.nix
new file mode 100644
index 000000000000..5ecf3bdc4ac4
--- /dev/null
+++ b/nixos/modules/security/certificates/specification/default.nix
@@ -0,0 +1,298 @@
+{ lib
+, config
+, pkgs
+, name
+, authorities
+, defaultAuthority
+, ...
+}:
+let
+  inherit (lib)
+    concatLines
+    concatMapAttrs
+    escapeShellArg
+    isAttrs
+    isStringLike
+    optional
+    mapAttrs
+    mkMerge
+    mkOption
+    types
+    ;
+  lib-cert = import ../lib.nix { inherit lib; };
+in
+{
+  imports = [
+    ./privateKey.nix
+    ./extensions
+  ];
+
+  options = {
+    service = mkOption {
+      type = types.str;
+      description = ''
+        The systemd service that will become `active` once the certificate is
+        installed and ready for use.
+        ::: {.note}
+        This option is generally set by the authority and should not be
+        changed by the user.
+        :::
+      '';
+      default = "certificate-${name}";
+    };
+    subject = mkOption {
+      type = with types; attrsOf str;
+      description = "X.509 Subject fields";
+      example = ''
+        {
+          CN = "*.nixos.org";
+        }
+      '';
+    };
+    install =
+      let
+        mkFileOption = description: mkOption {
+          inherit description;
+          type = types.submodule {
+            options = {
+              path = mkOption {
+                type = types.path;
+                description = "The path to create the file at.";
+                example = "/var/lib/myservice/cert.pem";
+              };
+              owner = mkOption {
+                type = types.str;
+                description = "Owner of the created file";
+                default = "root";
+              };
+              group = mkOption {
+                type = types.str;
+                description = "Group of the created file";
+                default = "root";
+              };
+              mode = mkOption {
+                type = types.str;
+                description = "Octal permissions for the created file";
+                default = "0400";
+                example = "0440";
+              };
+            };
+          };
+        };
+      in
+      {
+        certificate = mkFileOption
+          "File to place the issued certificate at.";
+        privateKey = mkFileOption
+          "File to place the private key at.";
+        authority = mkFileOption
+          "File to place the issuers public certificate at at.";
+      };
+
+    authority = mkOption {
+      type = types.attrTag authorities;
+      description = ''
+        Authority used to provide the certificate.
+      '';
+      defaultText = lib.literalExpression "config.security.certificates.defaultAuthority";
+      default = defaultAuthority;
+    };
+    output = mkOption {
+      type = types.submodule {
+        options = {
+          openssl = {
+            config = mkOption {
+              type = with types; attrsOf (
+                attrsOf (oneOf [
+                  bool
+                  number
+                  str
+                  (listOf (oneOf [
+                    bool
+                    number
+                    str
+                  ]))
+                ])
+              );
+              description = ''
+                The resultant CSR structures as a OpenSSL config file. suitable for
+                passing to `openssl req`.
+                ::: {.note}
+                This will typically be used to generate `configFile` and auto
+                generated from the certificate specification.
+                :::
+              '';
+              visible = false;
+            };
+
+            configFile = mkOption {
+              type = types.path;
+              description = ''
+                A OpenSSL config file that when passed to `openssl req` will result in
+                a "Certificate Signing Request" corresponding to the specification.
+                ::: {.note}
+                This will typically be auto generated from `config`
+                :::
+              '';
+              visible = false;
+            };
+          };
+
+          scripts = {
+            mkCSR = mkOption {
+              type = types.pathInStore;
+              description = ''
+                A executable that when run will read the private key on stdin and output
+                a Certificate Signing Request on stdout in PEM format.
+                ::: {.warn}
+                Store objects are world readable and MUST not contain any secrets. As
+                such keys and certificates are generated at runtime not buildtime.
+                :::
+              '';
+              visible = false;
+            };
+
+            mkKey = mkOption {
+              type = types.pathInStore;
+              description = ''
+                A executable that when run will produce a private key on stdout in PEM
+                format.
+                ::: {.warn}
+                Store objects are world readable and MUST not contain any secrets. As
+                such keys and certificates are generated at runtime not buildtime.
+                :::
+              '';
+            };
+
+            doInstall = mkOption {
+              type = types.pathInStore;
+              description = ''
+                A executable that takes 3 path arguments to the private key file,
+                certificate file, and certificate authority certificate file. Then
+                copies those file to their destinations ensuring correct permissions.
+              '';
+            };
+          };
+        };
+      };
+      description = ''
+        Configuration files and scripts for generating the desired CSR as well
+        as installing the resultant certificate files. Intended for internal use
+        but may be overridden if necessary.
+      '';
+    };
+  };
+
+  config =
+    let
+      out = config.output;
+      openssl = cmd: args: "${pkgs.openssl}/bin/${lib-cert.openssl.toShell cmd args}";
+    in
+    {
+      _module.args = { inherit lib-cert; };
+      output = {
+        openssl = {
+          config = mkMerge [
+            {
+              req = {
+                prompt = "no";
+                distinguished_name = "req_distinguishedName";
+                req_extensions = "req_extensions";
+              };
+
+              # Distinguished Name (Subject)
+              req_distinguishedName = config.subject;
+
+              # Extensions
+              req_extensions = mapAttrs
+                (n: v:
+                  if isStringLike v then (toString v)
+                  else if isAttrs v && (v ? _value) then
+                    (
+                      if v.critical or true
+                      then "critical, ${v._value}"
+                      else v._value
+                    )
+                  else abort "Cannot convert extension ${n} to string")
+                config.extensions;
+            }
+            # Collect extra sections from extensions
+            (concatMapAttrs
+              (_: v:
+                if isAttrs v
+                then v._extraSections or { }
+                else { })
+              config.extensions)
+          ];
+
+          configFile = pkgs.writeText "certificate-${name}-openssl.cnf" (
+            lib-cert.openssl.toConfigFile { } out.openssl.config
+          );
+        };
+        scripts = {
+          mkCSR =
+            let
+              cfgFile = out.openssl.configFile;
+              scriptName = "certificate-${name}-mkCSR";
+              text = openssl "req" {
+                config = cfgFile;
+                outform = "PEM";
+                batch = true;
+                new = true;
+                key = "/dev/stdin";
+              };
+              app = pkgs.writeShellApplication {
+                inherit text;
+                name = scriptName;
+                runtimeInputs = [ pkgs.openssl ];
+              };
+            in
+            "${app}/bin/${scriptName}";
+
+          doInstall =
+            let
+              files = config.install;
+              install =
+                src:
+                { path
+                , owner ? "$(id -u)"
+                , group ? "$(id -g)"
+                , mode ? "0600"
+                ,
+                }:
+                "${pkgs.coreutils}/bin/install ${
+                  lib.cli.toGNUCommandLineShell { } {
+                    inherit owner group mode;
+                    D = true;
+                    verbose = true;
+                    compare = true;
+                  }
+                } \"${src}\" ${escapeShellArg path}";
+              scriptName = "certificate-${name}-doInstall";
+              text = concatLines (
+                [
+                  ''
+                    PKEY=''${1:-/dev/null}
+                    CERT=''${2:-/dev/null}
+                    CA=''${3:-/dev/null}
+                  ''
+                ]
+                ++ (optional (files ? privateKey)
+                  (install "$PKEY" files.privateKey))
+                ++ (optional (files ? certificate)
+                  (install "$CERT" files.certificate))
+                ++ (optional (files ? authority)
+                  (install "$CA" files.authority))
+              );
+              app = pkgs.writeShellApplication {
+                inherit text;
+                name = scriptName;
+                runtimeInputs = [ pkgs.openssl ];
+              };
+            in
+            "${app}/bin/${scriptName}";
+
+        };
+      };
+    };
+}
diff --git a/nixos/modules/security/certificates/specification/extensions/default.nix b/nixos/modules/security/certificates/specification/extensions/default.nix
new file mode 100644
index 000000000000..cce87bd4644f
--- /dev/null
+++ b/nixos/modules/security/certificates/specification/extensions/default.nix
@@ -0,0 +1,71 @@
+{ lib, ... }:
+let
+  inherit (lib)
+    mkOption
+    types;
+  extensionOptions.options = {
+    critical = mkOption {
+      type = types.bool;
+      description = ''
+        Mark extension as critical. Critical extensions MUST be handled by
+        clients attempting to validate the certificate.
+
+        ::{.note}
+        It is generally safe to make standard extensions as critical but may
+        cause issues for older or non-standard X.509 implementations.
+        :::
+      '';
+      default = true;
+    };
+    _value = mkOption {
+      type = types.str;
+      description = ''
+        The value to be assigned to the extensions corresponding
+        attribute within the final CSR generator OpenSSL config.
+      '';
+      internal = true;
+    };
+    _extraSections = mkOption {
+      type = with types; attrsOf (attrsOf str);
+      description = ''
+        Extra sections to be created within the OpenSSL config file. Uses a
+        INI-style atrribute layout.
+      '';
+    };
+  };
+in
+{
+  options.extensions = mkOption {
+    type = types.submodule {
+      freeformType = with types; attrsOf
+        (oneOf [
+          str
+          (listOf str)
+        ]);
+      imports = [
+        {
+          config._module.args = {
+            inherit extensionOptions;
+          };
+        }
+        ./subjectAltName.nix
+      ];
+    };
+    description = ''
+      Additional X.509 extension requests to add to the CSR. See OpenSSL
+      x509v3_config for allowed values. Format is `extensionName = value;`.
+      multi-values can be given in a list and will be joined automatically.
+    '';
+    default = {
+      basicConstraints = "CA:FALSE";
+    };
+    example = ''
+      keyUsage = [
+        "critical"
+        "digitalSignature"
+        "keyCertSign"
+      ];
+    '';
+  };
+
+}
diff --git a/nixos/modules/security/certificates/specification/extensions/subjectAltName.nix b/nixos/modules/security/certificates/specification/extensions/subjectAltName.nix
new file mode 100644
index 000000000000..2045f2fa4fd5
--- /dev/null
+++ b/nixos/modules/security/certificates/specification/extensions/subjectAltName.nix
@@ -0,0 +1,53 @@
+{ lib, extensionOptions, config, ... }:
+let
+  inherit (lib)
+    concatStringsSep
+    filterAttrs
+    length
+    mapAttrs
+    mkOption
+    types;
+  mkAltNameOption = description: mkOption {
+    inherit description;
+    type = with types; listOf str;
+    default = [ ];
+  };
+in
+{
+  options.subjectAltName = mkOption {
+    type = types.submodule {
+      imports = [ extensionOptions ];
+      options = {
+        email = mkAltNameOption ''email addresses'';
+        URI = mkAltNameOption ''Uniform Resource Indicator'';
+        DNS = mkAltNameOption ''DNS domain name'';
+        RID = mkAltNameOption ''registered ID'';
+        IP = mkAltNameOption ''IP address'';
+        # TODO: fancy names needing special handling
+        # dirName = mkAltName ''distinguished name'';
+        # otherName = mkAltName ''other identifiers'';
+      };
+    };
+    description = ''
+      One or more alternative names to attach to the certificate.
+
+      See https://docs.openssl.org/master/man5/x509v3_config/#subject-alternative-name
+      for a description of fields.
+    '';
+  };
+
+  config.subjectAltName =
+    let
+      names = filterAttrs
+        (_: list: length list > 0)
+        { inherit (config.subjectAltName) email URI DNS RID IP; };
+    in
+    {
+      _value = "@subjectAltName";
+      _extraSections = {
+        subjectAltName = mapAttrs
+          (_: list: concatStringsSep "," list)
+          names;
+      };
+    };
+}
diff --git a/nixos/modules/security/certificates/specification/privateKey.nix b/nixos/modules/security/certificates/specification/privateKey.nix
new file mode 100644
index 000000000000..335791b86326
--- /dev/null
+++ b/nixos/modules/security/certificates/specification/privateKey.nix
@@ -0,0 +1,83 @@
+{ config, lib, lib-cert, name, pkgs, ... }:
+let
+  inherit (lib)
+    attrNames
+    head
+    mkOption
+    types;
+in
+{
+  options = {
+    privateKey = mkOption {
+      type = types.attrTag {
+        rsa = mkOption {
+          type = types.submodule {
+            options.size = mkOption {
+              type = types.ints.positive;
+              description = ''
+                RSA key size in bits
+              '';
+              default = 2048;
+            };
+          };
+          description = "RSA private key";
+        };
+        ecdsa = mkOption {
+          type = types.submodule {
+            options.curve = mkOption {
+              type = types.str;
+              description = ''
+                Named elliptic curve to use for key generation.
+                See `openssl ecparam -list_curves`
+              '';
+              default = "prime256v1";
+            };
+          };
+          description = "Elliptic Curve DSA private key";
+        };
+      };
+      description = ''
+        Private key generation options.
+        :::{.note}
+        The key will be generated at runtime and never exist within the store
+        :::
+      '';
+      default = {
+        rsa = {
+          size = 2048;
+        };
+      };
+    };
+  };
+  config.output.scripts.mkKey =
+    let
+      inherit (config) privateKey;
+      openssl = lib-cert.openssl.toShell;
+      scriptName = "certificate-${name}-mkKey";
+      text =
+        # RSA keys
+        if (privateKey ? rsa) then
+          openssl "genpkey"
+            {
+              outform = "PEM";
+              algorithm = "RSA";
+              pkeyopt = "rsa_keygen_bits:${toString privateKey.rsa.size}";
+            }
+        # Elliptic-Curve DSA keys
+        else if (privateKey ? ecdsa) then
+          openssl "ecparam"
+            {
+              outform = "PEM";
+              name = privateKey.ecdsa.curve;
+              genkey = true;
+            }
+        else
+          abort "Unknown key type: ${head (attrNames privateKey)}";
+      app = pkgs.writeShellApplication {
+        inherit text;
+        name = scriptName;
+        runtimeInputs = [ pkgs.openssl ];
+      };
+    in
+    "${app}/bin/${scriptName}";
+}
diff --git a/nixos/modules/security/certificates/vault/default.nix b/nixos/modules/security/certificates/vault/default.nix
index 34ac3edba2c8..5bd28ee8fb9f 100644
--- a/nixos/modules/security/certificates/vault/default.nix
+++ b/nixos/modules/security/certificates/vault/default.nix
@@ -1,8 +1,7 @@
-{
-  lib,
-  pkgs,
-  config,
-  ...
+{ lib
+, pkgs
+, config
+, ...
 }:
 let
   inherit (lib)
@@ -16,19 +15,19 @@ let
   top = config.security.certificates;
 in
 {
-  options = with types; {
+  options = {
     security.certificates.authorities.vault.settings = mkOption {
-      type = submodule {
+      type = types.submodule {
         options = {
           # TODO: Support more authentication types other then a static token
           # file
           token = mkOption {
-            type = path;
+            type = types.path;
             description = "Token file to authenticate to Vault with";
           };
-          vault = {
+          URI = {
             protocol = mkOption {
-              type = enum [
+              type = types.enum [
                 "unix"
                 "http"
                 "https"
@@ -39,7 +38,7 @@ in
               default = "http";
             };
             address = mkOption {
-              type = str;
+              type = types.str;
               description = ''
                 Hostname, IP address, or socket path Vault server is listening
                 on.
@@ -47,7 +46,7 @@ in
               default = "127.0.0.1";
             };
             port = mkOption {
-              type = port;
+              type = types.port;
               description = ''
                 Port vault server is listening on, not used when
                 protocol = `unix`.
@@ -56,7 +55,7 @@ in
             };
           };
           role = mkOption {
-            type = str;
+            type = types.str;
             description = ''
               Role to request certificates from
             '';
@@ -76,78 +75,81 @@ in
       specs = filterAttrs (_: spec: spec.authority ? vault) top.specifications;
     in
     {
-      systemd.services = mapAttrs' (
-        name:
-        {
-          request,
-          scripts,
-          authority,
-          service,
-          ...
-        }:
-        let
-          inherit (authority) vault;
-          token = "$(cat ${vault.token})";
-          # `authority.vault` is a attrTag and *should* only have one child
-          # attr which *should* be convertible to a string
-          addr =
-            with vault.vault;
-            if (protocol == "unix") then
-              (
-                if (isPath address) then
-                  "--unix-socket ${address} http://unix"
-                else
-                  abort "Vault protocol is unix but address ${address} is not a valid path"
-              )
-            else
-              "${protocol}://${address}:${toString port}";
-          endpoint = "${addr}/v1/pki/sign/${vault.role}";
-          curlFlags = concatStringsSep " " [
-            "--silent"
-            "--show-error"
-            "--header"
-            ("X-Vault-Token:${token}")
-            "--request"
-            "POST"
-          ];
-        in
-        {
-          name = service;
-          value = {
-            path = with pkgs; [
-              curl
-              coreutils
-              jq
+      systemd.services = mapAttrs'
+        (
+          name:
+          { output
+          , authority
+          , service
+          , ...
+          }:
+          let
+            inherit (authority) vault;
+            inherit (output) scripts;
+            token = "$(cat ${vault.token})";
+            # `authority.vault` is a attrTag and *should* only have one child
+            # attr which *should* be convertible to a string
+            addr =
+              let
+                inherit (vault.URI) protocol address port;
+              in
+              if (protocol == "unix") then
+                (
+                  if (isPath address) then
+                    "--unix-socket ${address} http://unix"
+                  else
+                    abort "Vault protocol is unix but address ${address} is not a valid path"
+                )
+              else
+                "${protocol}://${address}:${toString port}";
+            endpoint = "${addr}/v1/pki/sign/${vault.role}";
+            curlFlags = concatStringsSep " " [
+              "--silent"
+              "--show-error"
+              "--header"
+              "X-Vault-Token:${token}"
+              "--request"
+              "POST"
             ];
-            serviceConfig = {
-              Type = "oneshot";
-              RemainAfterExit = "true";
-              RuntimeDirectory = "certificate/${name}";
-              WorkingDirectory = "%t/certificate/${name}";
-              ExecStartPost = [ "+${scripts.install} ./key.pem ./crt.pem ./ca.pem" ];
+          in
+          {
+            name = service;
+            value = {
+              path = with pkgs; [
+                curl
+                coreutils
+                jq
+              ];
+              serviceConfig = {
+                Type = "oneshot";
+                RemainAfterExit = "true";
+                RuntimeDirectory = "certificate/${name}";
+                WorkingDirectory = "%t/certificate/${name}";
+                ExecStartPost = [ "+${scripts.doInstall} ./key.pem ./crt.pem ./ca.pem" ];
+              };
+              script = ''
+                KEY=./key.pem
+                CSR=./csr.pem
+                ${scripts.mkKey} > $KEY
+                ${scripts.mkCSR} < $KEY > $CSR
+                DATA=$(jq -n -c --rawfile CSR $CSR '{"csr":$CSR}')
+                curl --data "$DATA" ${curlFlags} ${endpoint} > cert.json
+                if jq -e 'has("errors")' < cert.json > /dev/null; then
+                  echo '<3>Certificate request failed with:'
+                  jq -r '.errors | map("<3>  " + .)[]' < cert.json
+                  exit 1
+                fi
+                if jq -e 'has("warnings")' < cert.json > /dev/null; then
+                  echo '<4>Certificate created with warnings:'
+                  jq -r '.warnings | map("<4>  " + .)[]' < cert.json
+                fi
+                jq -r .data.certificate < cert.json > crt.pem
+                jq -r .data.issuing_ca < cert.json > ca.pem
+              '';
             };
-            script = ''
-              KEY=./key.pem
-              CSR=./csr.pem
-              ${scripts.key} > $KEY
-              ${scripts.csr} < $KEY > $CSR
-              DATA=$(jq -n -c --rawfile CSR $CSR '{"csr":$CSR}')
-              curl --data "$DATA" ${curlFlags} ${endpoint} > cert.json
-              if jq -e 'has("errors")' < cert.json > /dev/null; then
-                echo '<3>Certificate request failed with:'
-                jq -r '.errors | map("<3>  " + .)[]' < cert.json
-                exit 1
-              fi
-              if jq -e 'has("warnings")' < cert.json > /dev/null; then
-                echo '<4>Certificate created with warnings:'
-                jq -r '.warnings | map("<4>  " + .)[]' < cert.json
-              fi
-              jq -r .data.certificate < cert.json > crt.pem
-              jq -r .data.issuing_ca < cert.json > ca.pem
-            '';
-          };
-        }
-      ) specs;
+          }
+        )
+        specs;
     };
   imports = [ ./server.nix ];
 }
diff --git a/nixos/tests/certificates/default.nix b/nixos/tests/certificates/default.nix
index 960599a1d877..9907e01fc840 100644
--- a/nixos/tests/certificates/default.nix
+++ b/nixos/tests/certificates/default.nix
@@ -1,18 +1,24 @@
 { runTest }:
 let
   testCert = {
-    request = {
+    subject = {
       CN = "client.test";
-      hosts = [ "www.client.test" ];
     };
-    certificate = {
-      path = "/run/cert.pem";
-    };
-    private_key = {
-      path = "/run/key.pem";
+    extensions = {
+      subjectAltName = {
+        DNS = [ "www.client.test" ];
+      };
     };
-    ca = {
-      path = "/run/ca.pem";
+    install = {
+      certificate = {
+        path = "/run/cert.pem";
+      };
+      privateKey = {
+        path = "/run/key.pem";
+      };
+      authority = {
+        path = "/run/ca.pem";
+      };
     };
   };
   defaults =
@@ -30,23 +36,23 @@ let
   # TODO: Make a more comprehensive test, file permissions, key type, etc?
   testScript = with testCert; ''
     start_all()
-    machine.wait_for_unit("certificate@testCert.service")
+    machine.wait_for_unit("certificate-testCert.service")
 
     # Check correct files were created
-    machine.succeed("test -e ${ca.path}")
-    machine.succeed("test -e ${certificate.path}")
-    machine.succeed("test -e ${private_key.path}")
+    machine.succeed("test -e ${install.authority.path}")
+    machine.succeed("test -e ${install.certificate.path}")
+    machine.succeed("test -e ${install.privateKey.path}")
 
     # Check certificate is valid
-    machine.succeed("openssl verify -verbose -x509_strict -CAfile ${ca.path} ${certificate.path}")
+    machine.succeed("openssl verify -verbose -x509_strict -CAfile ${install.authority.path} ${install.certificate.path}")
 
     # Export Certificate to JSON
-    machine.succeed("jc --x509-cert < ${certificate.path} > /tmp/cert.json")
+    machine.succeed("jc --x509-cert < ${install.certificate.path} > /tmp/cert.json")
 
     # Check Common Name
     machine.succeed(
       """
-        jq -e '.[].tbs_certificate.subject.common_name == "${request.CN}"' < /tmp/cert.json
+        jq -e '.[].tbs_certificate.subject.common_name == "${subject.CN}"' < /tmp/cert.json
       """
     )
   '';
@@ -58,7 +64,7 @@ in
     inherit testScript defaults;
     name = "certificates-local";
     nodes.machine =
-      { pkgs, ... }:
+      { ... }:
       {
         security.certificates = {
           authorities.local = {

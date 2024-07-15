From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] formatting pass
Date: Mon, 15 Jul 2024 22:26:57 +0000
Message-ID: <327498.patch.ce557a18993a@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/ce557a18993a5b590e1cd8d0b3e3aa3b48c5721e
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/security/certificates/default.nix |  59 ++++---
 nixos/modules/security/certificates/lib.nix   |  68 ++++----
 nixos/modules/security/certificates/local.nix | 131 +++++++++-------
 .../security/certificates/specification.nix   | 141 ++++++++++-------
 .../security/certificates/vault/default.nix   | 147 +++++++++++-------
 .../security/certificates/vault/server.nix    |  29 +++-
 nixos/tests/certificates/default.nix          |  65 +++++---
 7 files changed, 385 insertions(+), 255 deletions(-)

diff --git a/nixos/modules/security/certificates/default.nix b/nixos/modules/security/certificates/default.nix
index 83ef401cf96d..64e09d8de6fc 100644
--- a/nixos/modules/security/certificates/default.nix
+++ b/nixos/modules/security/certificates/default.nix
@@ -1,21 +1,32 @@
 # TODO: Make a utility library of common functions that authorities will want.
-{ lib, config, options, pkgs, ... }:
+{
+  lib,
+  config,
+  options,
+  pkgs,
+  ...
+}:
 let
-  inherit (lib) evalModules getAttr mapAttrs mapAttrsToList mkOption types;
+  inherit (lib)
+    evalModules
+    getAttr
+    mapAttrs
+    mapAttrsToList
+    mkOption
+    types
+    ;
   # TODO: option names could probably be changed
   top = options.security.certificates;
 
   # collect all the authorities defined under
   # `security.certificates.authorities` and map to their settings
-  authorities = lib.pipe
-    top.authorities.type.getSubModules
-    [
-      (modules: { inherit modules; })
-      evalModules
-      (getAttr "options")
-      (lib.filterAttrs (name: _: name != "_module"))
-      (mapAttrs (_: value: value.settings or (mkOption { })))
-    ];
+  authorities = lib.pipe top.authorities.type.getSubModules [
+    (modules: { inherit modules; })
+    evalModules
+    (getAttr "options")
+    (lib.filterAttrs (name: _: name != "_module"))
+    (mapAttrs (_: value: value.settings or (mkOption { })))
+  ];
 in
 {
   options.security.certificates = with types; {
@@ -66,28 +77,34 @@ in
       readOnly = true;
     };
   };
-  imports = [ ./local.nix ./vault ];
+  imports = [
+    ./local.nix
+    ./vault
+  ];
   config =
-    let cfg = config.security.certificates;
-    in {
-      assertions = (mapAttrsToList
-        (name: settings: {
+    let
+      cfg = config.security.certificates;
+    in
+    {
+      assertions = (
+        mapAttrsToList (name: settings: {
           assertion = (settings._type or null) == "option";
           message = ''
             security.certificate.authorities.${name}.settings must be declared as
             a option
           '';
-        })
-        authorities);
+        }) authorities
+      );
 
       systemd.targets = {
         certificates = {
-          wants = mapAttrsToList (_: cert: "${cert.service}.service")
-            cfg.specifications;
+          wants = mapAttrsToList (_: cert: "${cert.service}.service") cfg.specifications;
           wantedBy = [ "multi-user.target" ];
         };
       };
     };
 
-  meta = { maintainers = lib.maintainers.MadnessASAP; };
+  meta = {
+    maintainers = lib.maintainers.MadnessASAP;
+  };
 }
diff --git a/nixos/modules/security/certificates/lib.nix b/nixos/modules/security/certificates/lib.nix
index 5715cc00c7c9..98005364fb3e 100644
--- a/nixos/modules/security/certificates/lib.nix
+++ b/nixos/modules/security/certificates/lib.nix
@@ -9,7 +9,8 @@ let
     listToAttrs
     mapAttrsToList
     mergeAttrsList
-    pipe;
+    pipe
+    ;
 in
 {
   openssl = rec {
@@ -27,10 +28,12 @@ in
       toMultiValueShort :: [string] -> string
       ```
     */
-    toMultiValShort = list:
-      if any (lib.hasInfix ",") list
-      then abort "toMultiValShort called with a string containing ','"
-      else concatStringsSep "," list;
+    toMultiValShort =
+      list:
+      if any (lib.hasInfix ",") list then
+        abort "toMultiValShort called with a string containing ','"
+      else
+        concatStringsSep "," list;
 
     /**
       OpenSSL multi-value long form
@@ -50,13 +53,14 @@ in
       toMultiValueLong :: string -> [string] -> AttrSet
       ```
     */
-    toMultiValLong = name: list:
-      listToAttrs (imap1
-        (i: val: {
+    toMultiValLong =
+      name: list:
+      listToAttrs (
+        imap1 (i: val: {
           name = "${name}.${toString i}";
           value = toString val;
-        })
-        list);
+        }) list
+      );
 
     /**
       OpenSSL multi-value section
@@ -73,14 +77,11 @@ in
       toMultiVals :: AttrSet -> AttrSet
       ```
     */
-    toMultiVals = attrs:
+    toMultiVals =
+      attrs:
       pipe attrs [
-        (mapAttrsToList (name: value:
-          if (isList value) then
-            (toMultiValLong name value)
-          else {
-            ${name} = value;
-          }
+        (mapAttrsToList (
+          name: value: if (isList value) then (toMultiValLong name value) else { ${name} = value; }
         ))
         mergeAttrsList
       ];
@@ -105,16 +106,19 @@ in
       toConfigFile :: AttrSet -> AttrSet
       ```
     */
-    toConfigFile = with lib.generators; {}: toINI {
-      mkKeyValue = mkKeyValueDefault
-        {
-          mkValueString = v:
-            if (lib.isList v)
-            then toMultiValShort (map (mkValueStringDefault { }) v)
-            else mkValueStringDefault { } v;
-        }
-        "=";
-    };
+    toConfigFile =
+      with lib.generators;
+      { }:
+      toINI {
+        mkKeyValue = mkKeyValueDefault {
+          mkValueString =
+            v:
+            if (lib.isList v) then
+              toMultiValShort (map (mkValueStringDefault { }) v)
+            else
+              mkValueStringDefault { } v;
+        } "=";
+      };
     /**
       OpenSSL shell command
 
@@ -132,13 +136,7 @@ in
       toShell :: string -> AttrSet -> string
       ```
     */
-    toShell = cmd: args:
-      "openssl ${cmd} ${
-        lib.cli.toGNUCommandLineShell
-          {
-            mkOptionName = k: "-${k}";
-          }
-          args
-      }";
+    toShell =
+      cmd: args: "openssl ${cmd} ${lib.cli.toGNUCommandLineShell { mkOptionName = k: "-${k}"; } args}";
   };
 }
diff --git a/nixos/modules/security/certificates/local.nix b/nixos/modules/security/certificates/local.nix
index b4fd60cc0ee0..385ce1c183d2 100644
--- a/nixos/modules/security/certificates/local.nix
+++ b/nixos/modules/security/certificates/local.nix
@@ -1,9 +1,22 @@
-{ lib, config, pkgs, ... }:
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
 let
   inherit (pkgs) writeText;
   inherit (lib)
-    concatStringsSep escapeShellArg filterAttrs mapAttrs mapAttrsToList mkMerge
-    mkOption pipe types;
+    concatStringsSep
+    escapeShellArg
+    filterAttrs
+    mapAttrs
+    mapAttrsToList
+    mkMerge
+    mkOption
+    pipe
+    types
+    ;
   lib-cert = import ./lib.nix { inherit lib; };
   toOpenSSLShell = lib-cert.openssl.toShell;
   cfg = config.security.certificates.authorities.local;
@@ -31,7 +44,11 @@ in
         description = ''
           Certificate Authority roots to generate for signing certificates.
         '';
-        default = { default = { CN = "Self Signed CA"; }; };
+        default = {
+          default = {
+            CN = "Self Signed CA";
+          };
+        };
       };
       settings = mkOption {
         type = submodule modules.settings;
@@ -46,21 +63,23 @@ in
   config =
     let
       # config sections for defined CA roots
-      rootsConfig = mapAttrs
-        (name: root:
-          let dir = "$ENV::STATE_DIRECTORY/${name}";
-          in {
-            certificate = "${dir}/ca.cert.pem";
-            private_key = "${dir}/ca.key.pem";
-            database = "${dir}/index.txt";
-            serial = "${dir}/serial";
-            new_certs_dir = "${dir}";
-            policy = "policy_default";
-            default_md = "sha256";
-            default_days = 365;
-            copy_extensions = "copy";
-          })
-        cfg.roots;
+      rootsConfig = mapAttrs (
+        name: root:
+        let
+          dir = "$ENV::STATE_DIRECTORY/${name}";
+        in
+        {
+          certificate = "${dir}/ca.cert.pem";
+          private_key = "${dir}/ca.key.pem";
+          database = "${dir}/index.txt";
+          serial = "${dir}/serial";
+          new_certs_dir = "${dir}";
+          policy = "policy_default";
+          default_md = "sha256";
+          default_days = 365;
+          copy_extensions = "copy";
+        }
+      ) cfg.roots;
       # config for signing certificates
       authorityConfig = {
         ca.default_ca = cfg.settings.root;
@@ -88,13 +107,14 @@ in
           ];
         };
       } // rootsConfig;
-      opensslCnf = writeText
-        "cert-local-config"
-        (lib-cert.openssl.toConfigFile { } authorityConfig);
+      opensslCnf = writeText "cert-local-config" (lib-cert.openssl.toConfigFile { } authorityConfig);
       # base service config
       baseService = {
         wantedBy = [ "multi-user.target" ];
-        path = [ pkgs.openssl pkgs.util-linux ];
+        path = [
+          pkgs.openssl
+          pkgs.util-linux
+        ];
         serviceConfig = rec {
           User = "cert-local";
           DynamicUser = true;
@@ -108,38 +128,42 @@ in
     {
       systemd.services = mkMerge (
         # Generate all local roots
-        (mapAttrsToList
-          (name: root: {
-            "certificate-local@${name}" = mkMerge [
-              baseService
-              {
-                description = "Generates CA roots for ";
-                script = ''
-                  mkdir -m 0700 -p ./${name}
-                  touch ./${name}/index.txt
-                  echo 00 > ./${name}/serial
-                  ${toOpenSSLShell "req" {
-                    config = opensslCnf;
-                    x509 = true;
-                    nodes = true;
-                    days = 365;
-                    newkey = "rsa:2048";
-                    keyout = "${name}/ca.key.pem";
-                    out = "${name}/ca.cert.pem";
-                    subj = "/CN=${root.CN}";
-                  }}
-                '';
-              }
-            ];
-          })
-          cfg.roots)
+        (mapAttrsToList (name: root: {
+          "certificate-local@${name}" = mkMerge [
+            baseService
+            {
+              description = "Generates CA roots for ";
+              script = ''
+                mkdir -m 0700 -p ./${name}
+                touch ./${name}/index.txt
+                echo 00 > ./${name}/serial
+                ${toOpenSSLShell "req" {
+                  config = opensslCnf;
+                  x509 = true;
+                  nodes = true;
+                  days = 365;
+                  newkey = "rsa:2048";
+                  keyout = "${name}/ca.key.pem";
+                  out = "${name}/ca.cert.pem";
+                  subj = "/CN=${root.CN}";
+                }}
+              '';
+            }
+          ];
+        }) cfg.roots)
         # Generate requested certificates
         ++ (pipe config.security.certificates.specifications [
           # Get only the specifications with local as the authority
           (filterAttrs (_: spec: spec.authority ? local))
           # Generate services to create the certificates
-          (mapAttrsToList (name:
-            { authority, service, scripts, ... }:
+          (mapAttrsToList (
+            name:
+            {
+              authority,
+              service,
+              scripts,
+              ...
+            }:
             let
               inherit (authority.local) root;
               path = file: escapeShellArg "./${name}/${file}";
@@ -167,13 +191,12 @@ in
                     ${scripts.key} > ${key}
                     ${scripts.csr} < ${key} | flock ./lock ${signRequest} > ${crt}
                   '';
-                  serviceConfig.ExecStartPost =
-                    [ "+${scripts.install} ${key} ${crt} ${ca}" ];
+                  serviceConfig.ExecStartPost = [ "+${scripts.install} ${key} ${crt} ${ca}" ];
                 }
               ];
-            }))
+            }
+          ))
         ])
       );
     };
 }
-
diff --git a/nixos/modules/security/certificates/specification.nix b/nixos/modules/security/certificates/specification.nix
index 64bb8c90e1cb..40e3730ce16f 100644
--- a/nixos/modules/security/certificates/specification.nix
+++ b/nixos/modules/security/certificates/specification.nix
@@ -1,8 +1,28 @@
-{ lib, config, pkgs, name, authorities, defaultAuthority, ... }:
+{
+  lib,
+  config,
+  pkgs,
+  name,
+  authorities,
+  defaultAuthority,
+  ...
+}:
 let
   inherit (lib)
-    attrNames concatLines elemAt escapeShellArg imap1 isList listToAttrs
-    mapAttrsToList mergeAttrsList optional pipe mkOption types;
+    attrNames
+    concatLines
+    elemAt
+    escapeShellArg
+    imap1
+    isList
+    listToAttrs
+    mapAttrsToList
+    mergeAttrsList
+    optional
+    pipe
+    mkOption
+    types
+    ;
   lib-cert = import ./lib.nix { inherit lib; };
   # Module of options for generated certificate files
   file = with types; {
@@ -144,8 +164,7 @@ in
       description = ''
         Authority used to provide the certificate.
       '';
-      defaultText = lib.literalExpression
-        "config.security.certificates.defaultAuthority";
+      defaultText = lib.literalExpression "config.security.certificates.defaultAuthority";
       default = defaultAuthority;
     };
 
@@ -174,20 +193,18 @@ in
     # Internal options for use by authorities
     openssl = {
       config = mkOption {
-        type = attrsOf (attrsOf (
-          oneOf [
+        type = attrsOf (
+          attrsOf (oneOf [
             bool
             number
             str
-            (listOf (
-              oneOf [
-                bool
-                number
-                str
-              ]
-            ))
-          ]
-        ));
+            (listOf (oneOf [
+              bool
+              number
+              str
+            ]))
+          ])
+        );
         description = ''
           The resultant CSR structures as a OpenSSL config file. suitable for
           passing to `openssl req`.
@@ -251,8 +268,7 @@ in
 
   config =
     let
-      openssl = cmd: args:
-        "${pkgs.openssl}/bin/${lib-cert.openssl.toShell cmd args}";
+      openssl = cmd: args: "${pkgs.openssl}/bin/${lib-cert.openssl.toShell cmd args}";
     in
     {
       openssl = {
@@ -269,16 +285,20 @@ in
               req_extensions = extSect;
             };
             # Distinguished Name
-            ${dnSect} = { inherit (config.request) CN; } // config.request.names;
+            ${dnSect} = {
+              inherit (config.request) CN;
+            } // config.request.names;
             # Extensions
-            ${extSect} = { subjectAltName = "@${sanSect}"; };
+            ${extSect} = {
+              subjectAltName = "@${sanSect}";
+            };
             # Subject Alternative Names
             ${sanSect} = lib-cert.openssl.toMultiVals config.request.hosts;
           };
 
-        configFile = pkgs.writeText
-          "${name}-openssl.cnf"
-          (lib-cert.openssl.toConfigFile { } config.openssl.config);
+        configFile = pkgs.writeText "${name}-openssl.cnf" (
+          lib-cert.openssl.toConfigFile { } config.openssl.config
+        );
       };
       scripts = {
         csr = pkgs.writeShellScript "${name}-mkcsr" (
@@ -295,50 +315,53 @@ in
           let
             inherit (config.request) key;
           in
-          if (key ? rsa)
-          then
-            openssl "genpkey"
-              {
-                outform = "PEM";
-                algorithm = "RSA";
-                pkeyopt = "rsa_keygen_bits:${toString key.rsa.size}";
-              }
-          else if (key ? ecdsa)
-          then
-            openssl "ecparam"
-              {
-                outform = "PEM";
-                name = key.ecdsa.curve;
-                genkey = true;
-              }
+          if (key ? rsa) then
+            openssl "genpkey" {
+              outform = "PEM";
+              algorithm = "RSA";
+              pkeyopt = "rsa_keygen_bits:${toString key.rsa.size}";
+            }
+          else if (key ? ecdsa) then
+            openssl "ecparam" {
+              outform = "PEM";
+              name = key.ecdsa.curve;
+              genkey = true;
+            }
           else
             abort "Unknown key type: ${elemAt (attrNames key) 0}"
         );
 
         install = pkgs.writeShellScript "${name}-install" (
           let
-            install = src:
-              { path, owner ? "$(id -u)", group ? "$(id -g)", mode ? "0600" }:
+            install =
+              src:
+              {
+                path,
+                owner ? "$(id -u)",
+                group ? "$(id -g)",
+                mode ? "0600",
+              }:
               "${pkgs.coreutils}/bin/install ${
-                  lib.cli.toGNUCommandLineShell {} {
-                    inherit owner group mode;
-                    D = true;
-                    verbose = true;
-                    compare = true;
-                  }
-                } ${src} ${escapeShellArg path}";
+                lib.cli.toGNUCommandLineShell { } {
+                  inherit owner group mode;
+                  D = true;
+                  verbose = true;
+                  compare = true;
+                }
+              } ${src} ${escapeShellArg path}";
           in
-          concatLines ([
-            ''
-              PKEY=''${1:-/dev/null}
-              CERT=''${2:-/dev/null}
-              CA=''${3:-/dev/null}
-            ''
-          ] ++ (optional (config ? private_key)
-            (install "$PKEY" config.private_key))
-          ++ (optional (config ? private_key)
-            (install "$CERT" config.certificate))
-          ++ (optional (config ? ca) (install "$CA" config.ca)))
+          concatLines (
+            [
+              ''
+                PKEY=''${1:-/dev/null}
+                CERT=''${2:-/dev/null}
+                CA=''${3:-/dev/null}
+              ''
+            ]
+            ++ (optional (config ? private_key) (install "$PKEY" config.private_key))
+            ++ (optional (config ? private_key) (install "$CERT" config.certificate))
+            ++ (optional (config ? ca) (install "$CA" config.ca))
+          )
         );
       };
     };
diff --git a/nixos/modules/security/certificates/vault/default.nix b/nixos/modules/security/certificates/vault/default.nix
index fe55a2294f78..34ac3edba2c8 100644
--- a/nixos/modules/security/certificates/vault/default.nix
+++ b/nixos/modules/security/certificates/vault/default.nix
@@ -1,6 +1,18 @@
-{ lib, pkgs, config, ... }:
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
 let
-  inherit (lib) concatStringsSep filterAttrs isPath mapAttrs' mkOption types;
+  inherit (lib)
+    concatStringsSep
+    filterAttrs
+    isPath
+    mapAttrs'
+    mkOption
+    types
+    ;
   top = config.security.certificates;
 in
 {
@@ -16,7 +28,11 @@ in
           };
           vault = {
             protocol = mkOption {
-              type = enum [ "unix" "http" "https" ];
+              type = enum [
+                "unix"
+                "http"
+                "https"
+              ];
               description = ''
                 Protocol to use when connecting to Vault.
               '';
@@ -60,67 +76,78 @@ in
       specs = filterAttrs (_: spec: spec.authority ? vault) top.specifications;
     in
     {
-      systemd.services = mapAttrs'
-        (name:
-          { request, scripts, authority, service, ... }:
-          let
-            inherit (authority) vault;
-            token = "$(cat ${vault.token})";
-            # `authority.vault` is a attrTag and *should* only have one child
-            # attr which *should* be convertible to a string
-            addr = with vault.vault;
-              if (protocol == "unix") then
-                (if (isPath address) then
+      systemd.services = mapAttrs' (
+        name:
+        {
+          request,
+          scripts,
+          authority,
+          service,
+          ...
+        }:
+        let
+          inherit (authority) vault;
+          token = "$(cat ${vault.token})";
+          # `authority.vault` is a attrTag and *should* only have one child
+          # attr which *should* be convertible to a string
+          addr =
+            with vault.vault;
+            if (protocol == "unix") then
+              (
+                if (isPath address) then
                   "--unix-socket ${address} http://unix"
                 else
-                  abort
-                    "Vault protocol is unix but address ${address} is not a valid path")
-              else
-                "${protocol}://${address}:${toString port}";
-            endpoint = "${addr}/v1/pki/sign/${vault.role}";
-            curlFlags = concatStringsSep " " [
-              "--silent"
-              "--show-error"
-              "--header"
-              ("X-Vault-Token:${token}")
-              "--request"
-              "POST"
+                  abort "Vault protocol is unix but address ${address} is not a valid path"
+              )
+            else
+              "${protocol}://${address}:${toString port}";
+          endpoint = "${addr}/v1/pki/sign/${vault.role}";
+          curlFlags = concatStringsSep " " [
+            "--silent"
+            "--show-error"
+            "--header"
+            ("X-Vault-Token:${token}")
+            "--request"
+            "POST"
+          ];
+        in
+        {
+          name = service;
+          value = {
+            path = with pkgs; [
+              curl
+              coreutils
+              jq
             ];
-          in
-          {
-            name = service;
-            value = {
-              path = with pkgs; [ curl coreutils jq ];
-              serviceConfig = {
-                Type = "oneshot";
-                RemainAfterExit = "true";
-                RuntimeDirectory = "certificate/${name}";
-                WorkingDirectory = "%t/certificate/${name}";
-                ExecStartPost =
-                  [ "+${scripts.install} ./key.pem ./crt.pem ./ca.pem" ];
-              };
-              script = ''
-                KEY=./key.pem
-                CSR=./csr.pem
-                ${scripts.key} > $KEY
-                ${scripts.csr} < $KEY > $CSR
-                DATA=$(jq -n -c --rawfile CSR $CSR '{"csr":$CSR}')
-                curl --data "$DATA" ${curlFlags} ${endpoint} > cert.json
-                if jq -e 'has("errors")' < cert.json > /dev/null; then
-                  echo '<3>Certificate request failed with:'
-                  jq -r '.errors | map("<3>  " + .)[]' < cert.json
-                  exit 1
-                fi
-                if jq -e 'has("warnings")' < cert.json > /dev/null; then
-                  echo '<4>Certificate created with warnings:'
-                  jq -r '.warnings | map("<4>  " + .)[]' < cert.json
-                fi
-                jq -r .data.certificate < cert.json > crt.pem
-                jq -r .data.issuing_ca < cert.json > ca.pem
-              '';
+            serviceConfig = {
+              Type = "oneshot";
+              RemainAfterExit = "true";
+              RuntimeDirectory = "certificate/${name}";
+              WorkingDirectory = "%t/certificate/${name}";
+              ExecStartPost = [ "+${scripts.install} ./key.pem ./crt.pem ./ca.pem" ];
             };
-          })
-        specs;
+            script = ''
+              KEY=./key.pem
+              CSR=./csr.pem
+              ${scripts.key} > $KEY
+              ${scripts.csr} < $KEY > $CSR
+              DATA=$(jq -n -c --rawfile CSR $CSR '{"csr":$CSR}')
+              curl --data "$DATA" ${curlFlags} ${endpoint} > cert.json
+              if jq -e 'has("errors")' < cert.json > /dev/null; then
+                echo '<3>Certificate request failed with:'
+                jq -r '.errors | map("<3>  " + .)[]' < cert.json
+                exit 1
+              fi
+              if jq -e 'has("warnings")' < cert.json > /dev/null; then
+                echo '<4>Certificate created with warnings:'
+                jq -r '.warnings | map("<4>  " + .)[]' < cert.json
+              fi
+              jq -r .data.certificate < cert.json > crt.pem
+              jq -r .data.issuing_ca < cert.json > ca.pem
+            '';
+          };
+        }
+      ) specs;
     };
   imports = [ ./server.nix ];
 }
diff --git a/nixos/modules/security/certificates/vault/server.nix b/nixos/modules/security/certificates/vault/server.nix
index e5a5fc62a4e1..9d74b57f0a4d 100644
--- a/nixos/modules/security/certificates/vault/server.nix
+++ b/nixos/modules/security/certificates/vault/server.nix
@@ -1,6 +1,19 @@
-{ lib, pkgs, config, ... }:
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
 let
-  inherit (lib) filterAttrs mapAttrsToList mkIf mkMerge mkOption pipe types;
+  inherit (lib)
+    filterAttrs
+    mapAttrsToList
+    mkIf
+    mkMerge
+    mkOption
+    pipe
+    types
+    ;
   top = config.security.certificates;
   cfg = top.authorities.vault;
   addr = "http://127.0.0.1:8200";
@@ -44,12 +57,17 @@ in
           after = [ "vault.service" ];
           before = requiredBy;
 
-          path = with pkgs; [ getent vault ];
+          path = with pkgs; [
+            getent
+            vault
+          ];
           serviceConfig = {
             Type = "oneshot";
             RemainAfterExit = true;
           };
-          environment = { VAULT_ADDR = addr; };
+          environment = {
+            VAULT_ADDR = addr;
+          };
           script = ''
             echo Configuring Vault PKI Server
             export VAULT_TOKEN=$(cat ${token})
@@ -79,8 +97,7 @@ in
     })
     # Split this part out to prevent an inf-rec
     {
-      security.certificates.authorities.vault.settings =
-        mkIf (cfg.server.enable) { inherit token role; };
+      security.certificates.authorities.vault.settings = mkIf (cfg.server.enable) { inherit token role; };
     }
   ];
 }
diff --git a/nixos/tests/certificates/default.nix b/nixos/tests/certificates/default.nix
index 6fadab9d2154..960599a1d877 100644
--- a/nixos/tests/certificates/default.nix
+++ b/nixos/tests/certificates/default.nix
@@ -5,14 +5,28 @@ let
       CN = "client.test";
       hosts = [ "www.client.test" ];
     };
-    certificate = { path = "/run/cert.pem"; };
-    private_key = { path = "/run/key.pem"; };
-    ca = { path = "/run/ca.pem"; };
-  };
-  defaults = { pkgs, ... }: {
-    security.certificates.specifications = { inherit testCert; };
-    environment.systemPackages = with pkgs; [ openssl jq jc ];
+    certificate = {
+      path = "/run/cert.pem";
+    };
+    private_key = {
+      path = "/run/key.pem";
+    };
+    ca = {
+      path = "/run/ca.pem";
+    };
   };
+  defaults =
+    { pkgs, ... }:
+    {
+      security.certificates.specifications = {
+        inherit testCert;
+      };
+      environment.systemPackages = with pkgs; [
+        openssl
+        jq
+        jc
+      ];
+    };
   # TODO: Make a more comprehensive test, file permissions, key type, etc?
   testScript = with testCert; ''
     start_all()
@@ -37,30 +51,41 @@ let
     )
   '';
 
-  # TODO: Make a better certificate testing framework for multiple authorities to hook into
 in
+# TODO: Make a better certificate testing framework for multiple authorities to hook into
 {
   local = runTest {
     inherit testScript defaults;
     name = "certificates-local";
-    nodes.machine = { pkgs, ... }: {
-      security.certificates = {
-        authorities.local = { roots.testRoot = { CN = "Test Root CA"; }; };
-        defaultAuthority.local = { root = "testRoot"; };
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        security.certificates = {
+          authorities.local = {
+            roots.testRoot = {
+              CN = "Test Root CA";
+            };
+          };
+          defaultAuthority.local = {
+            root = "testRoot";
+          };
+        };
       };
-    };
   };
   vault = runTest {
     inherit testScript defaults;
     name = "certificate-vault";
     node.pkgsReadOnly = false;
-    nodes.machine = { config, ... }: {
-      nixpkgs.config.allowUnfree = true;
-      security.certificates = {
-        authorities.vault = { server.enable = true; };
-        defaultAuthority.vault =
-          config.security.certificates.authorities.vault.settings;
+    nodes.machine =
+      { config, ... }:
+      {
+        nixpkgs.config.allowUnfree = true;
+        security.certificates = {
+          authorities.vault = {
+            server.enable = true;
+          };
+          defaultAuthority.vault = config.security.certificates.authorities.vault.settings;
+        };
       };
-    };
   };
 }

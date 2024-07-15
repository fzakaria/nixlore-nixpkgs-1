From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] fix formatting
Date: Mon, 15 Jul 2024 22:26:52 +0000
Message-ID: <327498.patch.d0b23205b48f@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/d0b23205b48f391a93e481738e01ee6826c679db
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/security/certificates/default.nix | 156 ++++----
 nixos/modules/security/certificates/local.nix | 343 +++++++-----------
 .../security/certificates/specification.nix   | 232 +++++-------
 .../security/certificates/vault/default.nix   | 247 ++++++-------
 .../security/certificates/vault/server.nix    |  31 +-
 nixos/tests/certificates/default.nix          |  80 ++--
 6 files changed, 416 insertions(+), 673 deletions(-)

diff --git a/nixos/modules/security/certificates/default.nix b/nixos/modules/security/certificates/default.nix
index 6fd828aa081b..a42d8585c52f 100644
--- a/nixos/modules/security/certificates/default.nix
+++ b/nixos/modules/security/certificates/default.nix
@@ -1,109 +1,85 @@
 # TODO: Make a utility library of common functions that authorities will want.
 { lib, config, options, pkgs, ... }:
 let
-  inherit (lib)
-    evalModules
-    mapAttrs
-    mapAttrsToList
-    mkOption
-    types;
+  inherit (lib) evalModules mapAttrs mapAttrsToList mkOption types;
   # TODO: option names could probably be changed
   top = options.security.certificates;
 
-  # collect all the authorities defined under 
+  # collect all the authorities defined under
   # `security.certificates.authorities` and map to their settings
   authorities = lib.pipe
-    (evalModules {
-      modules = top.authorities.type.getSubModules;
-    }).options
-    [
+    (evalModules { modules = top.authorities.type.getSubModules; }).options [
       (lib.filterAttrs (name: _: name != "_module"))
       (mapAttrs (_: value: value.settings or (mkOption { })))
     ];
-in
-{
-  options.security.certificates =
-    with types;
-    {
-      specifications = mkOption {
-        description = ''
-          Certificate specifications, certificates defined within here will be 
-          generated and installed on the host at run time.
-        '';
-        type = attrsOf (submoduleWith {
-          modules = [
-            (import ./specification.nix)
-            {
-              config._module.args = {
-                inherit (config.security.certificates) defaultAuthority;
-                inherit pkgs authorities;
-              };
-            }
-          ];
-        });
-        default = { };
-      };
+in {
+  options.security.certificates = with types; {
+    specifications = mkOption {
+      description = ''
+        Certificate specifications, certificates defined within here will be
+        generated and installed on the host at run time.
+      '';
+      type = attrsOf (submoduleWith {
+        modules = [
+          (import ./specification.nix)
+          {
+            config._module.args = {
+              inherit (config.security.certificates) defaultAuthority;
+              inherit pkgs authorities;
+            };
+          }
+        ];
+      });
+      default = { };
+    };
 
-      # For authority collection to work and delegating certificate & authority
-      # specific settings the authorities option must be comprised of submodules
-      # those submodules must contain a settings option, the type of the settings
-      # option can be whatever the author wishes as long as it exists.
-      # TODO: There's probably a better way to do this but I haven't figured 
-      # it out yet.
-      authorities = mkOption {
-        type = submodule { };
-        description = ''
-          Authority modules for use in certificate specifications.
-          :::{.warn}
-          Authorities defined under this must implement a `settings` option,
-          it can be of any type but it must exist.
-          :::
-        '';
-        default = { };
-      };
+    # For authority collection to work and delegating certificate & authority
+    # specific settings the authorities option must be comprised of submodules
+    # those submodules must contain a settings option, the type of the settings
+    # option can be whatever the author wishes as long as it exists.
+    # TODO: There's probably a better way to do this but I haven't figured
+    # it out yet.
+    authorities = mkOption {
+      type = submodule { };
+      description = ''
+        Authority modules for use in certificate specifications.
+        :::{.warn}
+        Authorities defined under this must implement a `settings` option,
+        it can be of any type but it must exist.
+        :::
+      '';
+      default = { };
+    };
 
-      # TODO: Is this a good way to do this? Is a enum str (attrNames authorities)
-      # a better way to do this?
-      defaultAuthority = mkOption {
-        type = attrTag authorities;
-        description = ''
-          Default certificate authority to use
-        '';
-        readOnly = true;
-      };
+    # TODO: Is this a good way to do this? Is a enum str (attrNames authorities)
+    # a better way to do this?
+    defaultAuthority = mkOption {
+      type = attrTag authorities;
+      description = ''
+        Default certificate authority to use
+      '';
+      readOnly = true;
     };
-  imports = [
-    ./local.nix
-    ./vault
-  ];
-  config =
-    let
-      cfg = config.security.certificates;
-    in
-    {
-      assertions = (
-        mapAttrsToList
-          (name: settings: {
-            assertion = (settings._type or null) == "option";
-            message = ''
-              security.certificate.authorities.${name}.settings must be declared as
-              a option
-            '';
-          })
-          authorities
-      );
+  };
+  imports = [ ./local.nix ./vault ];
+  config = let cfg = config.security.certificates;
+  in {
+    assertions = (mapAttrsToList (name: settings: {
+      assertion = (settings._type or null) == "option";
+      message = ''
+        security.certificate.authorities.${name}.settings must be declared as
+        a option
+      '';
+    }) authorities);
 
-      systemd.targets = {
-        certificates = {
-          wants = mapAttrsToList
-            (_: cert: "${cert.service}.service")
-            cfg.specifications;
-          wantedBy = [ "multi-user.target" ];
-        };
+    systemd.targets = {
+      certificates = {
+        wants = mapAttrsToList (_: cert: "${cert.service}.service")
+          cfg.specifications;
+        wantedBy = [ "multi-user.target" ];
       };
     };
-
-  meta = {
-    maintainers = lib.maintainers.MadnessASAP;
   };
+
+  meta = { maintainers = lib.maintainers.MadnessASAP; };
 }
diff --git a/nixos/modules/security/certificates/local.nix b/nixos/modules/security/certificates/local.nix
index a29c320c8f6d..eb570353431e 100644
--- a/nixos/modules/security/certificates/local.nix
+++ b/nixos/modules/security/certificates/local.nix
@@ -1,20 +1,9 @@
 { lib, config, pkgs, ... }:
 let
-  inherit (pkgs)
-    writeText;
+  inherit (pkgs) writeText;
   inherit (lib)
-    concatStringsSep
-    escapeShellArg
-    filterAttrs
-    mapAttrs
-    mapAttrsToList
-    mkMerge
-    mkOption
-    optional
-    optionals
-    pipe
-    stringLength
-    types;
+    concatStringsSep escapeShellArg filterAttrs mapAttrs mapAttrsToList mkMerge
+    mkOption pipe types;
   cfg = config.security.certificates.authorities.local;
   modules = with types; {
     root.options = {
@@ -31,8 +20,7 @@ let
       };
     };
   };
-in
-{
+in {
   options = {
     security.certificates.authorities.local = with types; {
       roots = mkOption {
@@ -46,218 +34,131 @@ in
     };
   };
   # TODO: Certificate renewal
-  config =
-    let
-      # Self-signed root CA script, manually generated using OpenSSL to support
-      # user-defined CN and potentially other features
-      opensslCfg = writeText
-        "cert-local-config"
-        (lib.generators.toINI { } (
-          {
-            ca.default_ca = cfg.settings.root;
-            req.x509_extensions = "v3_ca";
-            policy_default = {
-              commonName = "supplied";
-              countryName = "optional";
-              stateOrProvinceName = "optional";
-              organizationName = "optional";
-              organizationalUnitName = "optional";
-              emailAddress = "optional";
-            };
-            v3_ca = {
-              subjectKeyIdentifier = "hash";
-              authorityKeyIdentifier = "keyid:always,issuer";
-              basicConstraints = "critical, CA:true";
-              keyUsage = "critical, digitalSignature, cRLSign, keyCertSign";
-            };
-          } // (mapAttrs
-            (name: root:
-              let
-                dir = "$ENV::STATE_DIRECTORY/${name}";
-              in
-              {
-                certificate = "${dir}/ca.cert.pem";
-                private_key = "${dir}/ca.key.pem";
-                database = "${dir}/index.txt";
-                serial = "${dir}/serial";
-                new_certs_dir = "${dir}";
-                policy = "policy_default";
-                default_md = "sha256";
+  config = let
+    # Self-signed root CA script, manually generated using OpenSSL to support
+    # user-defined CN and potentially other features
+    opensslCfg = writeText "cert-local-config" (lib.generators.toINI { } ({
+      ca.default_ca = cfg.settings.root;
+      req.x509_extensions = "v3_ca";
+      policy_default = {
+        commonName = "supplied";
+        countryName = "optional";
+        stateOrProvinceName = "optional";
+        organizationName = "optional";
+        organizationalUnitName = "optional";
+        emailAddress = "optional";
+      };
+      v3_ca = {
+        subjectKeyIdentifier = "hash";
+        authorityKeyIdentifier = "keyid:always,issuer";
+        basicConstraints = "critical, CA:true";
+        keyUsage = "critical, digitalSignature, cRLSign, keyCertSign";
+      };
+    } // (mapAttrs (name: root:
+      let dir = "$ENV::STATE_DIRECTORY/${name}";
+      in {
+        certificate = "${dir}/ca.cert.pem";
+        private_key = "${dir}/ca.key.pem";
+        database = "${dir}/index.txt";
+        serial = "${dir}/serial";
+        new_certs_dir = "${dir}";
+        policy = "policy_default";
+        default_md = "sha256";
 
-                default_days = 365;
-                copy_extensions = "copy";
-              })
-            cfg.roots
-          )
-        ));
-      mkCommand = cmd: args: concatStringsSep " " ([ cmd ] ++ args);
-      openssl = mkCommand "openssl";
-      # Helper to create an appropriate install line
-      install =
-        src:
-        { path
-        , owner ? "$(id -u)"
-        , group ? "$(id -g)"
-        , mode ? "0600"
-        }:
-        mkCommand "${pkgs.coreutils}/bin/install" [
-          "-Dv"
-          "-o"
-          owner
-          "-g"
-          group
-          "-m"
-          mode
-          (escapeShellArg src)
-          (escapeShellArg path)
-        ];
-      # Generate install lines for all needed files
-      installs =
-        { certificate
-        , private_key
-        , ca
-        , request
-        , authority
-        , ...
-        }:
-        let
-          inherit (authority.local) root;
-          inherit (request) CN;
-        in
-        (optional
-          (! isNull certificate)
-          (install "./${CN}/cert.pem" certificate))
-        ++ (optional
-          (! isNull private_key)
-          (install "./${CN}/key.pem" private_key))
-        ++ (optional
-          (! isNull ca)
-          (install "./${root}/ca.cert.pem" ca));
-      # base service config
-      baseService = {
-        wantedBy = [ "multi-user.target" ];
-        path = [
-          pkgs.openssl
-          pkgs.util-linux
-        ];
-        serviceConfig = rec {
-          User = "cert-local";
-          DynamicUser = true;
-          StateDirectory = User;
-          WorkingDirectory = "%S/${StateDirectory}";
-          Type = "oneshot";
-          RemainAfterExit = true;
-        };
+        default_days = 365;
+        copy_extensions = "copy";
+      }) cfg.roots)));
+    mkCommand = cmd: args: concatStringsSep " " ([ cmd ] ++ args);
+    openssl = mkCommand "openssl";
+    # base service config
+    baseService = {
+      wantedBy = [ "multi-user.target" ];
+      path = [ pkgs.openssl pkgs.util-linux ];
+      serviceConfig = rec {
+        User = "cert-local";
+        DynamicUser = true;
+        StateDirectory = User;
+        WorkingDirectory = "%S/${StateDirectory}";
+        Type = "oneshot";
+        RemainAfterExit = true;
       };
-    in
-    {
-      systemd.services = mkMerge (
-        # Generate all local roots
-        (mapAttrsToList
-          (name: root: {
-            "certificate-local@${name}" = mkMerge [
+    };
+  in {
+    systemd.services = mkMerge (
+      # Generate all local roots
+      (mapAttrsToList (name: root: {
+        "certificate-local@${name}" = mkMerge [
+          baseService
+          {
+            description = "Generates CA roots for ";
+            script = ''
+              mkdir -m 0700 -p ./${name}
+              touch ./${name}/index.txt
+              echo 00 > ./${name}/serial
+              ${openssl [
+                "req"
+                "-config"
+                "${opensslCfg}"
+                "-x509"
+                "-nodes"
+                "-days"
+                "365"
+                "-newkey"
+                "rsa:2048"
+                "-keyout"
+                "${name}/ca.key.pem"
+                "-out"
+                "${name}/ca.cert.pem"
+                "-subj"
+                (escapeShellArg "/CN=${root.CN}")
+              ]}
+            '';
+          }
+        ];
+      }) cfg.roots)
+      # Generate requested certificates
+      ++ (pipe config.security.certificates.specifications [
+        # Get only the specifications with local as the authority
+        (filterAttrs (_: spec: spec.authority ? local))
+        # Generate services to create the certificates
+        (mapAttrsToList (name:
+          { authority, service, scripts, ... }:
+          let
+            inherit (authority.local) root;
+            path = file: escapeShellArg "./${name}/${file}";
+            key = path "key.pem";
+            crt = path "crt.pem";
+            ca = escapeShellArg "./${root}/ca.cert.pem";
+            signRequest = openssl [
+              "ca"
+              "-batch"
+              "-config"
+              "${opensslCfg}"
+              "-name"
+              authority.local.root
+              "-in"
+              "-"
+            ];
+          in {
+            "${service}" = mkMerge [
               baseService
               {
-                description = "Generates CA roots for ";
+                requires = [ "certificate-local@${root}.service" ];
+                after = [ "certificate-local@${root}.service" ];
+                # Certificate generation happens under a DynamicUser with
+                # limited permissions, installation occurs after with root
+                # permissions.
                 script = ''
-                  mkdir -m 0700 -p ./${name}
-                  touch ./${name}/index.txt
-                  echo 00 > ./${name}/serial
-                  ${openssl [
-                    "req"
-                    "-config" "${opensslCfg}"
-                    "-x509"
-                    "-nodes"
-                    "-days"   "365"
-                    "-newkey" "rsa:2048"
-                    "-keyout" "${name}/ca.key.pem"
-                    "-out"    "${name}/ca.cert.pem"
-                    "-subj"   (escapeShellArg "/CN=${root.CN}")
-                  ]}
+                  mkdir -m 0700 -p ${path ""}
+                  ${scripts.key} > ${key}
+                  ${scripts.csr} < ${key} | flock ./lock ${signRequest} > ${crt}
                 '';
+                serviceConfig.ExecStartPost =
+                  [ "+${scripts.install} ${key} ${crt} ${ca}" ];
               }
             ];
-          })
-          cfg.roots)
-        # Generate requested certificates
-        ++ (pipe config.security.certificates.specifications [
-          # Get only the specifications with local as the authority
-          (filterAttrs (_: spec: spec.authority ? local))
-          # Generate services to create the certificates
-          (mapAttrsToList (
-            name: { authority, request, service, ... }@spec:
-              let
-                inherit (authority.local) root;
-                path = file: escapeShellArg "./${request.CN}/${file}";
-                SAN = concatStringsSep "," (
-                  map (dns: "DNS:" + dns) request.hosts.dns
-                  ++ map (ip: "IP:" + ip) request.hosts.ip
-                );
-                subjNameStr = pipe
-                  (request.names // { inherit (request) CN; })
-                  [
-                    (mapAttrsToList (type: value: "${type}=${value}"))
-                    (concatStringsSep "/")
-                    (str: "/${str}")
-                    escapeShellArg
-                  ];
-                genRequest = openssl ([
-                  "req"
-                  "-config"
-                  "${opensslCfg}"
-                  "-noenc"
-                  "-newkey"
-                  "rsa:2048"
-                  "-keyout"
-                  (path "key.pem")
-                  "-subj"
-                  subjNameStr
-                ] ++ (
-                  if ((stringLength SAN) > 0)
-                  then [
-                    "-addext"
-                    (escapeShellArg "subjectAltName=${SAN}")
-                  ]
-                  else [ ]
-                ));
-                signRequest = openssl [
-                  "ca"
-                  "-batch"
-                  "-config"
-                  "${opensslCfg}"
-                  "-name"
-                  authority.local.root
-                  "-out"
-                  (path "cert.pem")
-                  "-in"
-                  "-"
-                ];
-              in
-              {
-                "${service}" = mkMerge [
-                  baseService
-                  {
-                    requires = [ "certificate-local@${root}.service" ];
-                    after = [ "certificate-local@${root}.service" ];
-                    script = ''
-                      mkdir -m 0700 -p ${path ""}
-                      (
-                        flock 99
-                        ${genRequest} | ${signRequest}
-                      ) 99> ./lock
-                    '';
-                    serviceConfig.ExecStartPost = (
-                      map
-                        (line: "+${line}")
-                        (installs spec)
-                    );
-                  }
-                ];
-              }
-          ))
-        ])
-      );
-    };
+          }))
+      ]));
+  };
 }
 
-
diff --git a/nixos/modules/security/certificates/specification.nix b/nixos/modules/security/certificates/specification.nix
index 0ff9e42285d9..db5007da41cb 100644
--- a/nixos/modules/security/certificates/specification.nix
+++ b/nixos/modules/security/certificates/specification.nix
@@ -1,46 +1,25 @@
-{ lib
-, config
-, pkgs
-, name
-, authorities
-, defaultAuthority
-, ...
-}:
+{ lib, config, pkgs, name, authorities, defaultAuthority, ... }:
 let
   inherit (lib)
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
-    types;
+    attrNames concatLines elemAt escapeShellArg imap1 isList listToAttrs
+    mapAttrsToList mergeAttrsList optional pipe mkOption types;
   # Module of options for generated certificate files
   ini = pkgs.formats.ini { };
-  toOpenSSLMultiVal = name: list: listToAttrs (
-    imap1
-      (i: val: {
-        name = "${name}.${toString i}";
-        value = toString val;
-      })
-      list
-  );
-  toOpenSSLMultiVals = attrs: pipe attrs [
-    (mapAttrsToList
-      (name: value:
-        if (isList value)
-        then (toOpenSSLMultiVal name value)
-        else { ${name} = value; }
-      )
-    )
-    mergeAttrsList
-  ];
+  toOpenSSLMultiVal = name: list:
+    listToAttrs (imap1 (i: val: {
+      name = "${name}.${toString i}";
+      value = toString val;
+    }) list);
+  toOpenSSLMultiVals = attrs:
+    pipe attrs [
+      (mapAttrsToList (name: value:
+        if (isList value) then
+          (toOpenSSLMultiVal name value)
+        else {
+          ${name} = value;
+        }))
+      mergeAttrsList
+    ];
   file = with types; {
     options = {
       path = mkOption {
@@ -79,25 +58,20 @@ let
           Subject Alternate Names for the certificate, can be provided as either
           a list of host names or specified by type.
         '';
-        type = coercedTo
-          (listOf str)
-          (hosts: { DNS = hosts; })
-          (submodule {
-            options = {
-              DNS = mkOption {
-                type = listOf str;
-                description =
-                  "DNS SANs.";
-                default = [ ];
-              };
-              IP = mkOption {
-                type = listOf str;
-                description =
-                  "IP SANs.";
-                default = [ ];
-              };
+        type = coercedTo (listOf str) (hosts: { DNS = hosts; }) (submodule {
+          options = {
+            DNS = mkOption {
+              type = listOf str;
+              description = "DNS SANs.";
+              default = [ ];
             };
-          });
+            IP = mkOption {
+              type = listOf str;
+              description = "IP SANs.";
+              default = [ ];
+            };
+          };
+        });
         default = { };
       };
       key = mkOption {
@@ -143,8 +117,7 @@ let
       };
     };
   };
-in
-{
+in {
   options = with types; {
     service = mkOption {
       type = str;
@@ -152,9 +125,9 @@ in
         The systemd service that will become `active` once the certificate is
         installed and ready for use.
         ::: {.note}
-        This option is generally set by the authority and should not be 
+        This option is generally set by the authority and should not be
         changed by the user.
-        :::  
+        :::
       '';
       default = "certificate@${name}";
     };
@@ -204,10 +177,10 @@ in
       config = mkOption {
         type = ini.type;
         description = ''
-          The resultant CSR structures as a OpenSSL config file. suitable for 
+          The resultant CSR structures as a OpenSSL config file. suitable for
           passing to `openssl req`.
           ::: {.note}
-          This will typically be used to generate `configFile` and auto 
+          This will typically be used to generate `configFile` and auto
           generated from the certificate specification.
           :::
         '';
@@ -232,9 +205,9 @@ in
         type = pathInStore;
         description = ''
           A executable that when run will read the private key on stdin and output
-          a Certificate Signing Request on stdout in PEM format.  
+          a Certificate Signing Request on stdout in PEM format.
           ::: {.warn}
-          Store objects are world readable and MUST not contain any secrets. As 
+          Store objects are world readable and MUST not contain any secrets. As
           such keys and certificates are generated at runtime not buildtime.
           :::
         '';
@@ -244,10 +217,10 @@ in
       key = mkOption {
         type = pathInStore;
         description = ''
-          A executable that when run will produce a private key on stdout in PEM 
+          A executable that when run will produce a private key on stdout in PEM
           format.
           ::: {.warn}
-          Store objects are world readable and MUST not contain any secrets. As 
+          Store objects are world readable and MUST not contain any secrets. As
           such keys and certificates are generated at runtime not buildtime.
           :::
         '';
@@ -256,9 +229,9 @@ in
       install = mkOption {
         type = pathInStore;
         description = ''
-          A executable that takes 3 path arguments to the private key file, 
-          certificate file, and certificate authority certificate file. Then 
-          copies those file to their destinations ensuring correct permissions.  
+          A executable that takes 3 path arguments to the private key file,
+          certificate file, and certificate authority certificate file. Then
+          copies those file to their destinations ensuring correct permissions.
         '';
       };
     };
@@ -266,87 +239,58 @@ in
 
   config = {
     openssl = {
-      config =
-        let
-          dnSect = "${name}_distringished_name";
-          extSect = "${name}_extensions";
-          sanSect = "${name}_subjectAltName";
-        in
-        {
-          "req" = {
-            prompt = "no";
-            distinguished_name = dnSect;
-            req_extensions = extSect;
-          };
-          # Distinguished Name
-          ${dnSect} = {
-            inherit (config.request) CN;
-          } // config.request.names;
-          # Extensions
-          ${extSect} = {
-            subjectAltName = "@${sanSect}";
-          };
-          # Subject Alternative Names
-          ${sanSect} = toOpenSSLMultiVals config.request.hosts;
+      config = let
+        dnSect = "${name}_distringished_name";
+        extSect = "${name}_extensions";
+        sanSect = "${name}_subjectAltName";
+      in {
+        "req" = {
+          prompt = "no";
+          distinguished_name = dnSect;
+          req_extensions = extSect;
         };
+        # Distinguished Name
+        ${dnSect} = { inherit (config.request) CN; } // config.request.names;
+        # Extensions
+        ${extSect} = { subjectAltName = "@${sanSect}"; };
+        # Subject Alternative Names
+        ${sanSect} = toOpenSSLMultiVals config.request.hosts;
+      };
 
       configFile = ini.generate "${name}_csr.cfg" config.openssl.config;
     };
     scripts = {
-      csr = pkgs.writeShellScript "${name}-mkcsr" (
-        let
-          openssl = "${pkgs.openssl}/bin/openssl";
-          cfg = config.openssl.configFile;
-        in
-        ''
-          ${openssl} req -config ${cfg} -batch -new -key /dev/stdin -outform PEM 
-        ''
-      );
+      csr = pkgs.writeShellScript "${name}-mkcsr" (let
+        openssl = "${pkgs.openssl}/bin/openssl";
+        cfg = config.openssl.configFile;
+      in ''
+        ${openssl} req -config ${cfg} -batch -new -key /dev/stdin -outform PEM
+      '');
 
-      key = pkgs.writeShellScript "${name}-mkkey" (
-        let
-          openssl = "${pkgs.openssl}/bin/openssl";
-          inherit (config.request) key;
-        in
-        if (key ? rsa) then ''
-          ${openssl} genrsa ${toString (key.rsa.size or 2048)}
-        ''
-        else if (key ? ecdsa) then ''
-          ${openssl} ecparam -name ${key.ecdsa.curve} -genkey -outform PEM
-        ''
-        else abort "Unknown key type: ${elemAt (attrNames key) 0}"
-      );
+      key = pkgs.writeShellScript "${name}-mkkey" (let
+        openssl = "${pkgs.openssl}/bin/openssl";
+        inherit (config.request) key;
+      in if (key ? rsa) then ''
+        ${openssl} genrsa ${toString (key.rsa.size or 2048)}
+      '' else if (key ? ecdsa) then ''
+        ${openssl} ecparam -name ${key.ecdsa.curve} -genkey -outform PEM
+      '' else
+        abort "Unknown key type: ${elemAt (attrNames key) 0}");
 
-      install = pkgs.writeShellScript "${name}-install" (
-        let
-          install =
-            src:
-            { path
-            , owner ? "$(id -u)"
-            , group ? "$(id -g)"
-            , mode ? "0600"
-            }:
-            "${pkgs.coreutils}/bin/install -Dv "
-            + "-o ${owner} "
-            + "-g ${group} "
-            + "-m ${mode} "
-            + "${src} ${escapeShellArg path}";
-        in
-        concatLines (
-          [
-            ''
-              PKEY=''${1:-/dev/null}
-              CERT=''${2:-/dev/null}
-              CA=''${3:-/dev/null}
-            ''
-          ]
-          ++ (optional (config ? private_key)
-            (install "$PKEY" config.private_key))
-          ++ (optional (config ? private_key)
-            (install "$CERT" config.certificate))
-          ++ (optional (config ? ca) (install "$CA" config.ca))
-        )
-      );
+      install = pkgs.writeShellScript "${name}-install" (let
+        install = src:
+          { path, owner ? "$(id -u)", group ? "$(id -g)", mode ? "0600" }:
+          "${pkgs.coreutils}/bin/install -Dv " + "-o ${owner} " + "-g ${group} "
+          + "-m ${mode} " + "${src} ${escapeShellArg path}";
+      in concatLines ([''
+        PKEY=''${1:-/dev/null}
+        CERT=''${2:-/dev/null}
+        CA=''${3:-/dev/null}
+      ''] ++ (optional (config ? private_key)
+        (install "$PKEY" config.private_key))
+        ++ (optional (config ? private_key)
+          (install "$CERT" config.certificate))
+        ++ (optional (config ? ca) (install "$CA" config.ca))));
     };
   };
 }
diff --git a/nixos/modules/security/certificates/vault/default.nix b/nixos/modules/security/certificates/vault/default.nix
index ec0de01f8cef..6c73fd9c8da6 100644
--- a/nixos/modules/security/certificates/vault/default.nix
+++ b/nixos/modules/security/certificates/vault/default.nix
@@ -1,162 +1,117 @@
 { lib, pkgs, config, ... }:
 let
-  inherit (lib)
-    concatLines
-    concatStringsSep
-    escapeShellArg
-    filterAttrs
-    getAttrs
-    mapAttrs'
-    mapAttrsToList
-    mkOption
-    types;
+  inherit (lib) concatStringsSep filterAttrs isPath mapAttrs' mkOption types;
   top = config.security.certificates;
-in
-{
+in {
   options = with types; {
-    security.certificates.authorities.vault.settings = mkOption
-      {
-        type = submodule {
-          options = {
-            # TODO: Support more authentication types other then a static token
-            # file
-            token = mkOption {
-              type = path;
-              description = "Token file to authenticate to Vault with";
-            };
-            vault = {
-              protocol = mkOption {
-                type = enum [
-                  "unix"
-                  "http"
-                  "https"
-                ];
-                description = ''
-                  Protocol to use when connecting to Vault.
-                '';
-                default = "http";
-              };
-              address = mkOption {
-                type = str;
-                description = ''
-                  Hostname, IP address, or socket path Vault server is listening
-                  on.
-                '';
-                default = "127.0.0.1";
-              };
-              port = mkOption {
-                type = port;
-                description = ''
-                  Port vault server is listening on, not used when 
-                  protocol = `unix`.
-                '';
-                default = 8200;
-              };
+    security.certificates.authorities.vault.settings = mkOption {
+      type = submodule {
+        options = {
+          # TODO: Support more authentication types other then a static token
+          # file
+          token = mkOption {
+            type = path;
+            description = "Token file to authenticate to Vault with";
+          };
+          vault = {
+            protocol = mkOption {
+              type = enum [ "unix" "http" "https" ];
+              description = ''
+                Protocol to use when connecting to Vault.
+              '';
+              default = "http";
             };
-            role = mkOption {
+            address = mkOption {
               type = str;
               description = ''
-                Role to request certificates from
+                Hostname, IP address, or socket path Vault server is listening
+                on.
               '';
+              default = "127.0.0.1";
             };
+            port = mkOption {
+              type = port;
+              description = ''
+                Port vault server is listening on, not used when
+                protocol = `unix`.
+              '';
+              default = 8200;
+            };
+          };
+          role = mkOption {
+            type = str;
+            description = ''
+              Role to request certificates from
+            '';
           };
         };
-        default = { };
       };
+      default = { };
+    };
   };
   # TODO: Certificate renewal
   # TODO: Support more certificate spec options
-  config =
-    let
-      specs = filterAttrs
-        (_: spec: spec.authority ? vault)
-        top.specifications;
-    in
-    {
-      systemd.services = mapAttrs'
-        (name: spec:
-          let
-            inherit (spec.request) CN;
-            authority = spec.authority.vault;
-            commas = concatStringsSep ",";
-            # Helper to create an appropriate install line
-            install =
-              src:
-              { path
-              , owner ? "$(id -u)"
-              , group ? "$(id -g)"
-              , mode ? "0600"
-              }:
-              "install"
-              + " -Dv -o ${owner} -g ${group} -m ${mode}"
-              + " ${escapeShellArg src} ${escapeShellArg path}";
-            token = "$(cat ${authority.token})";
-            # `authority.vault` is a attrTag and *should* only have one child
-            # attr which *should* be convertible to a string
-            addr = with authority.vault;
-              if (protocol == "unix")
-              then
-                (
-                  if (isPath address)
-                  then "--unix-socket ${address} http://unix"
-                  else abort "Vault protocol is unix but address ${address} is not a valid path"
-                )
-              else "${protocol}://${address}:${toString port}";
-            endpoint = "${addr}/v1/pki/issue/${authority.role}";
-            payload = lib.generators.toJSON { } {
-              common_name = CN;
-              alt_names = commas (spec.request.hosts.dns or [ ]);
-              ip_sans = commas (spec.request.hosts.ip or [ ]);
-            };
-            curlFlags = [
-              "--silent"
-              "--show-error"
-              "--header"
-              ("X-Vault-Token:${token}")
-              "--request"
-              "POST"
-              "--data"
-              (escapeShellArg payload)
-            ];
-          in
-          {
-            name = spec.service;
-            value = {
-              path = with pkgs; [
-                curl
-                coreutils
-                jq
-              ];
-              serviceConfig = {
-                Type = "oneshot";
-                RemainAfterExit = "true";
-                RuntimeDirectory = "certificate/${name}";
-                WorkingDirectory = "%t/certificate/${name}";
-              };
-              script = ''
-                curl ${concatStringsSep " " curlFlags} ${endpoint} > cert.json
-                if jq -e 'has("errors")' < cert.json > /dev/null; then
-                  echo '<3>Certificate request failed with:'
-                  jq -r '.errors | map("<3>  " + .)[]' < cert.json
-                  exit 1
-                fi
-                if jq -e 'has("warnings")' < cert.json > /dev/null; then
-                  echo '<4>Certificate created with warnings:'
-                  jq -r '.warnings | map("<4>  " + .)[]' < cert.json
-                fi
-                jq -r .data.certificate < cert.json > certificate.pem
-                jq -r .data.private_key < cert.json > private_key.pem
-                jq -r .data.issuing_ca < cert.json > ca.pem
-              '' + concatLines (
-                mapAttrsToList (name: file: install "${name}.pem" file)
-                  (getAttrs [ "certificate" "private_key" "ca" ] spec)
-              );
-            };
-          }
-        )
-        specs;
-    };
-  imports = [
-    ./server.nix
-  ];
+  config = let
+    specs = filterAttrs (_: spec: spec.authority ? vault) top.specifications;
+  in {
+    systemd.services = mapAttrs' (name:
+      { request, scripts, authority, service, ... }:
+      let
+        inherit (authority) vault;
+        token = "$(cat ${vault.token})";
+        # `authority.vault` is a attrTag and *should* only have one child
+        # attr which *should* be convertible to a string
+        addr = with vault.vault;
+          if (protocol == "unix") then
+            (if (isPath address) then
+              "--unix-socket ${address} http://unix"
+            else
+              abort
+              "Vault protocol is unix but address ${address} is not a valid path")
+          else
+            "${protocol}://${address}:${toString port}";
+        endpoint = "${addr}/v1/pki/sign/${vault.role}";
+        curlFlags = concatStringsSep " " [
+          "--silent"
+          "--show-error"
+          "--header"
+          ("X-Vault-Token:${token}")
+          "--request"
+          "POST"
+        ];
+      in {
+        name = service;
+        value = {
+          path = with pkgs; [ curl coreutils jq ];
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = "true";
+            RuntimeDirectory = "certificate/${name}";
+            WorkingDirectory = "%t/certificate/${name}";
+            ExecStartPost =
+              [ "+${scripts.install} ./key.pem ./crt.pem ./ca.pem" ];
+          };
+          script = ''
+            KEY=./key.pem
+            CSR=./csr.pem
+            ${scripts.key} > $KEY
+            ${scripts.csr} < $KEY > $CSR
+            DATA=$(jq -n -c --rawfile CSR $CSR '{"csr":$CSR}')
+            curl --data "$DATA" ${curlFlags} ${endpoint} > cert.json
+            if jq -e 'has("errors")' < cert.json > /dev/null; then
+              echo '<3>Certificate request failed with:'
+              jq -r '.errors | map("<3>  " + .)[]' < cert.json
+              exit 1
+            fi
+            if jq -e 'has("warnings")' < cert.json > /dev/null; then
+              echo '<4>Certificate created with warnings:'
+              jq -r '.warnings | map("<4>  " + .)[]' < cert.json
+            fi
+            jq -r .data.certificate < cert.json > crt.pem
+            jq -r .data.issuing_ca < cert.json > ca.pem
+          '';
+        };
+      }) specs;
+  };
+  imports = [ ./server.nix ];
 }
diff --git a/nixos/modules/security/certificates/vault/server.nix b/nixos/modules/security/certificates/vault/server.nix
index 802cc03667ab..d64919cf5c06 100644
--- a/nixos/modules/security/certificates/vault/server.nix
+++ b/nixos/modules/security/certificates/vault/server.nix
@@ -1,21 +1,12 @@
 { lib, pkgs, config, ... }:
 let
-  inherit (lib)
-    filterAttrs
-    hasSuffix
-    mapAttrsToList
-    mkIf
-    mkMerge
-    mkOption
-    pipe
-    types;
+  inherit (lib) filterAttrs mapAttrsToList mkIf mkMerge mkOption pipe types;
   top = config.security.certificates;
   cfg = top.authorities.vault;
   addr = "http://127.0.0.1:8200";
   token = "/var/lib/vault/.vault-token";
   role = "test";
-in
-{
+in {
   options.security.certificates.authorities.vault.server = {
     enable = mkOption {
       type = types.bool;
@@ -52,22 +43,17 @@ in
           after = [ "vault.service" ];
           before = requiredBy;
 
-          path = with pkgs; [
-            getent
-            vault
-          ];
+          path = with pkgs; [ getent vault ];
           serviceConfig = {
             Type = "oneshot";
             RemainAfterExit = true;
           };
-          environment = {
-            VAULT_ADDR = addr;
-          };
+          environment = { VAULT_ADDR = addr; };
           script = ''
             echo Configuring Vault PKI Server
             export VAULT_TOKEN=$(cat ${token})
             pki_init() {
-              vault secrets enable pki  
+              vault secrets enable pki
               vault secrets tune -max-lease-ttl=365d pki
               vault write pki/root/generate/internal          \
                 common_name=localhost                         \
@@ -78,7 +64,7 @@ in
               vault write pki/roles/${role}                   \
                 allowed_domains=test                          \
                 allow_subdomains=true                         \
-                max_ttl=7d                                    
+                max_ttl=7d
             }
             log() {
               local level=$1
@@ -92,9 +78,8 @@ in
     })
     # Split this part out to prevent an inf-rec
     {
-      security.certificates.authorities.vault.settings = mkIf (cfg.server.enable) {
-        inherit token role;
-      };
+      security.certificates.authorities.vault.settings =
+        mkIf (cfg.server.enable) { inherit token role; };
     }
   ];
 }
diff --git a/nixos/tests/certificates/default.nix b/nixos/tests/certificates/default.nix
index f740fac27edf..a2e7b3c6bf82 100644
--- a/nixos/tests/certificates/default.nix
+++ b/nixos/tests/certificates/default.nix
@@ -5,64 +5,47 @@ let
       CN = "client.test";
       hosts = [ "www.client.test" ];
     };
-    certificate = {
-      path = "/run/cert.pem";
-    };
-    private_key = {
-      path = "/run/key.pem";
-    };
-    ca = {
-      path = "/run/ca.pem";
-    };
+    certificate = { path = "/run/cert.pem"; };
+    private_key = { path = "/run/key.pem"; };
+    ca = { path = "/run/ca.pem"; };
   };
   defaults = { pkgs, ... }: {
     security.certificates.specifications = { inherit testCert; };
-    environment.systemPackages = with pkgs; [
-      openssl
-      jq
-      jc
-    ];
+    environment.systemPackages = with pkgs; [ openssl jq jc ];
   };
-  # TODO: Make a more comprehensive test, file permissions, key type, etc? 
-  testScript =
-    with testCert;
-    ''
-      start_all()
-      machine.wait_for_unit("certificate@testCert.service")
-        
-      # Check correct files were created
-      machine.succeed("test -e ${ca.path}")
-      machine.succeed("test -e ${certificate.path}")
-      machine.succeed("test -e ${private_key.path}")
+  # TODO: Make a more comprehensive test, file permissions, key type, etc?
+  testScript = with testCert; ''
+    start_all()
+    machine.wait_for_unit("certificate@testCert.service")
+
+    # Check correct files were created
+    machine.succeed("test -e ${ca.path}")
+    machine.succeed("test -e ${certificate.path}")
+    machine.succeed("test -e ${private_key.path}")
 
-      # Check certificate is valid
-      machine.succeed("openssl verify -verbose -x509_strict -CAfile ${ca.path} ${certificate.path}")
+    # Check certificate is valid
+    machine.succeed("openssl verify -verbose -x509_strict -CAfile ${ca.path} ${certificate.path}")
 
-      # Export Certificate to JSON
-      machine.succeed("jc --x509-cert < ${certificate.path} > /tmp/cert.json")
+    # Export Certificate to JSON
+    machine.succeed("jc --x509-cert < ${certificate.path} > /tmp/cert.json")
 
-      # Check Common Name
-      machine.succeed(
-        """
-          jq -e '.[].tbs_certificate.subject.common_name == "${request.CN}"' < /tmp/cert.json
-        """
-      )
-    '';
+    # Check Common Name
+    machine.succeed(
+      """
+        jq -e '.[].tbs_certificate.subject.common_name == "${request.CN}"' < /tmp/cert.json
+      """
+    )
+  '';
 
-in
-# TODO: Make a better certificate testing framework for multiple authorities to hook into
-{
+  # TODO: Make a better certificate testing framework for multiple authorities to hook into
+in {
   local = runTest {
     inherit testScript defaults;
     name = "certificates-local";
     nodes.machine = { pkgs, ... }: {
       security.certificates = {
-        authorities.local = {
-          roots.testRoot = { CN = "Test Root CA"; };
-        };
-        defaultAuthority.local = {
-          root = "testRoot";
-        };
+        authorities.local = { roots.testRoot = { CN = "Test Root CA"; }; };
+        defaultAuthority.local = { root = "testRoot"; };
       };
     };
   };
@@ -73,10 +56,9 @@ in
     nodes.machine = { pkgs, config, lib, ... }: {
       nixpkgs.config.allowUnfree = true;
       security.certificates = {
-        authorities.vault = {
-          server.enable = true;
-        };
-        defaultAuthority.vault = config.security.certificates.authorities.vault.settings;
+        authorities.vault = { server.enable = true; };
+        defaultAuthority.vault =
+          config.security.certificates.authorities.vault.settings;
       };
     };
   };

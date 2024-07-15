From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] will the format checks please be nice to me
Date: Mon, 15 Jul 2024 22:26:53 +0000
Message-ID: <327498.patch.04d7e4decf31@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/04d7e4decf313d933b939526758c26253b061426
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/security/certificates/default.nix |  42 +--
 nixos/modules/security/certificates/local.nix | 247 +++++++++---------
 .../security/certificates/specification.nix   | 112 ++++----
 .../security/certificates/vault/default.nix   | 132 +++++-----
 .../security/certificates/vault/server.nix    |   3 +-
 nixos/tests/certificates/default.nix          |   5 +-
 6 files changed, 289 insertions(+), 252 deletions(-)

diff --git a/nixos/modules/security/certificates/default.nix b/nixos/modules/security/certificates/default.nix
index a42d8585c52f..341656543d2e 100644
--- a/nixos/modules/security/certificates/default.nix
+++ b/nixos/modules/security/certificates/default.nix
@@ -9,10 +9,11 @@ let
   # `security.certificates.authorities` and map to their settings
   authorities = lib.pipe
     (evalModules { modules = top.authorities.type.getSubModules; }).options [
-      (lib.filterAttrs (name: _: name != "_module"))
-      (mapAttrs (_: value: value.settings or (mkOption { })))
-    ];
-in {
+    (lib.filterAttrs (name: _: name != "_module"))
+    (mapAttrs (_: value: value.settings or (mkOption { })))
+  ];
+in
+{
   options.security.certificates = with types; {
     specifications = mkOption {
       description = ''
@@ -62,24 +63,27 @@ in {
     };
   };
   imports = [ ./local.nix ./vault ];
-  config = let cfg = config.security.certificates;
-  in {
-    assertions = (mapAttrsToList (name: settings: {
-      assertion = (settings._type or null) == "option";
-      message = ''
-        security.certificate.authorities.${name}.settings must be declared as
-        a option
-      '';
-    }) authorities);
+  config =
+    let cfg = config.security.certificates;
+    in {
+      assertions = (mapAttrsToList
+        (name: settings: {
+          assertion = (settings._type or null) == "option";
+          message = ''
+            security.certificate.authorities.${name}.settings must be declared as
+            a option
+          '';
+        })
+        authorities);
 
-    systemd.targets = {
-      certificates = {
-        wants = mapAttrsToList (_: cert: "${cert.service}.service")
-          cfg.specifications;
-        wantedBy = [ "multi-user.target" ];
+      systemd.targets = {
+        certificates = {
+          wants = mapAttrsToList (_: cert: "${cert.service}.service")
+            cfg.specifications;
+          wantedBy = [ "multi-user.target" ];
+        };
       };
     };
-  };
 
   meta = { maintainers = lib.maintainers.MadnessASAP; };
 }
diff --git a/nixos/modules/security/certificates/local.nix b/nixos/modules/security/certificates/local.nix
index eb570353431e..473e880ad332 100644
--- a/nixos/modules/security/certificates/local.nix
+++ b/nixos/modules/security/certificates/local.nix
@@ -20,7 +20,8 @@ let
       };
     };
   };
-in {
+in
+{
   options = {
     security.certificates.authorities.local = with types; {
       roots = mkOption {
@@ -34,131 +35,139 @@ in {
     };
   };
   # TODO: Certificate renewal
-  config = let
-    # Self-signed root CA script, manually generated using OpenSSL to support
-    # user-defined CN and potentially other features
-    opensslCfg = writeText "cert-local-config" (lib.generators.toINI { } ({
-      ca.default_ca = cfg.settings.root;
-      req.x509_extensions = "v3_ca";
-      policy_default = {
-        commonName = "supplied";
-        countryName = "optional";
-        stateOrProvinceName = "optional";
-        organizationName = "optional";
-        organizationalUnitName = "optional";
-        emailAddress = "optional";
-      };
-      v3_ca = {
-        subjectKeyIdentifier = "hash";
-        authorityKeyIdentifier = "keyid:always,issuer";
-        basicConstraints = "critical, CA:true";
-        keyUsage = "critical, digitalSignature, cRLSign, keyCertSign";
-      };
-    } // (mapAttrs (name: root:
-      let dir = "$ENV::STATE_DIRECTORY/${name}";
-      in {
-        certificate = "${dir}/ca.cert.pem";
-        private_key = "${dir}/ca.key.pem";
-        database = "${dir}/index.txt";
-        serial = "${dir}/serial";
-        new_certs_dir = "${dir}";
-        policy = "policy_default";
-        default_md = "sha256";
+  config =
+    let
+      # Self-signed root CA script, manually generated using OpenSSL to support
+      # user-defined CN and potentially other features
+      opensslCfg = writeText "cert-local-config" (lib.generators.toINI { } ({
+        ca.default_ca = cfg.settings.root;
+        req.x509_extensions = "v3_ca";
+        policy_default = {
+          commonName = "supplied";
+          countryName = "optional";
+          stateOrProvinceName = "optional";
+          organizationName = "optional";
+          organizationalUnitName = "optional";
+          emailAddress = "optional";
+        };
+        v3_ca = {
+          subjectKeyIdentifier = "hash";
+          authorityKeyIdentifier = "keyid:always,issuer";
+          basicConstraints = "critical, CA:true";
+          keyUsage = "critical, digitalSignature, cRLSign, keyCertSign";
+        };
+      } // (mapAttrs
+        (name: root:
+          let dir = "$ENV::STATE_DIRECTORY/${name}";
+          in {
+            certificate = "${dir}/ca.cert.pem";
+            private_key = "${dir}/ca.key.pem";
+            database = "${dir}/index.txt";
+            serial = "${dir}/serial";
+            new_certs_dir = "${dir}";
+            policy = "policy_default";
+            default_md = "sha256";
 
-        default_days = 365;
-        copy_extensions = "copy";
-      }) cfg.roots)));
-    mkCommand = cmd: args: concatStringsSep " " ([ cmd ] ++ args);
-    openssl = mkCommand "openssl";
-    # base service config
-    baseService = {
-      wantedBy = [ "multi-user.target" ];
-      path = [ pkgs.openssl pkgs.util-linux ];
-      serviceConfig = rec {
-        User = "cert-local";
-        DynamicUser = true;
-        StateDirectory = User;
-        WorkingDirectory = "%S/${StateDirectory}";
-        Type = "oneshot";
-        RemainAfterExit = true;
+            default_days = 365;
+            copy_extensions = "copy";
+          })
+        cfg.roots)));
+      mkCommand = cmd: args: concatStringsSep " " ([ cmd ] ++ args);
+      openssl = mkCommand "openssl";
+      # base service config
+      baseService = {
+        wantedBy = [ "multi-user.target" ];
+        path = [ pkgs.openssl pkgs.util-linux ];
+        serviceConfig = rec {
+          User = "cert-local";
+          DynamicUser = true;
+          StateDirectory = User;
+          WorkingDirectory = "%S/${StateDirectory}";
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
       };
-    };
-  in {
-    systemd.services = mkMerge (
-      # Generate all local roots
-      (mapAttrsToList (name: root: {
-        "certificate-local@${name}" = mkMerge [
-          baseService
-          {
-            description = "Generates CA roots for ";
-            script = ''
-              mkdir -m 0700 -p ./${name}
-              touch ./${name}/index.txt
-              echo 00 > ./${name}/serial
-              ${openssl [
-                "req"
-                "-config"
-                "${opensslCfg}"
-                "-x509"
-                "-nodes"
-                "-days"
-                "365"
-                "-newkey"
-                "rsa:2048"
-                "-keyout"
-                "${name}/ca.key.pem"
-                "-out"
-                "${name}/ca.cert.pem"
-                "-subj"
-                (escapeShellArg "/CN=${root.CN}")
-              ]}
-            '';
-          }
-        ];
-      }) cfg.roots)
-      # Generate requested certificates
-      ++ (pipe config.security.certificates.specifications [
-        # Get only the specifications with local as the authority
-        (filterAttrs (_: spec: spec.authority ? local))
-        # Generate services to create the certificates
-        (mapAttrsToList (name:
-          { authority, service, scripts, ... }:
-          let
-            inherit (authority.local) root;
-            path = file: escapeShellArg "./${name}/${file}";
-            key = path "key.pem";
-            crt = path "crt.pem";
-            ca = escapeShellArg "./${root}/ca.cert.pem";
-            signRequest = openssl [
-              "ca"
-              "-batch"
-              "-config"
-              "${opensslCfg}"
-              "-name"
-              authority.local.root
-              "-in"
-              "-"
-            ];
-          in {
-            "${service}" = mkMerge [
+    in
+    {
+      systemd.services = mkMerge (
+        # Generate all local roots
+        (mapAttrsToList
+          (name: root: {
+            "certificate-local@${name}" = mkMerge [
               baseService
               {
-                requires = [ "certificate-local@${root}.service" ];
-                after = [ "certificate-local@${root}.service" ];
-                # Certificate generation happens under a DynamicUser with
-                # limited permissions, installation occurs after with root
-                # permissions.
+                description = "Generates CA roots for ";
                 script = ''
-                  mkdir -m 0700 -p ${path ""}
-                  ${scripts.key} > ${key}
-                  ${scripts.csr} < ${key} | flock ./lock ${signRequest} > ${crt}
+                  mkdir -m 0700 -p ./${name}
+                  touch ./${name}/index.txt
+                  echo 00 > ./${name}/serial
+                  ${openssl [
+                    "req"
+                    "-config"
+                    "${opensslCfg}"
+                    "-x509"
+                    "-nodes"
+                    "-days"
+                    "365"
+                    "-newkey"
+                    "rsa:2048"
+                    "-keyout"
+                    "${name}/ca.key.pem"
+                    "-out"
+                    "${name}/ca.cert.pem"
+                    "-subj"
+                    (escapeShellArg "/CN=${root.CN}")
+                  ]}
                 '';
-                serviceConfig.ExecStartPost =
-                  [ "+${scripts.install} ${key} ${crt} ${ca}" ];
               }
             ];
-          }))
-      ]));
-  };
+          })
+          cfg.roots)
+        # Generate requested certificates
+        ++ (pipe config.security.certificates.specifications [
+          # Get only the specifications with local as the authority
+          (filterAttrs (_: spec: spec.authority ? local))
+          # Generate services to create the certificates
+          (mapAttrsToList (name:
+            { authority, service, scripts, ... }:
+            let
+              inherit (authority.local) root;
+              path = file: escapeShellArg "./${name}/${file}";
+              key = path "key.pem";
+              crt = path "crt.pem";
+              ca = escapeShellArg "./${root}/ca.cert.pem";
+              signRequest = openssl [
+                "ca"
+                "-batch"
+                "-config"
+                "${opensslCfg}"
+                "-name"
+                authority.local.root
+                "-in"
+                "-"
+              ];
+            in
+            {
+              "${service}" = mkMerge [
+                baseService
+                {
+                  requires = [ "certificate-local@${root}.service" ];
+                  after = [ "certificate-local@${root}.service" ];
+                  # Certificate generation happens under a DynamicUser with
+                  # limited permissions, installation occurs after with root
+                  # permissions.
+                  script = ''
+                    mkdir -m 0700 -p ${path ""}
+                    ${scripts.key} > ${key}
+                    ${scripts.csr} < ${key} | flock ./lock ${signRequest} > ${crt}
+                  '';
+                  serviceConfig.ExecStartPost =
+                    [ "+${scripts.install} ${key} ${crt} ${ca}" ];
+                }
+              ];
+            }))
+        ])
+      );
+    };
 }
 
diff --git a/nixos/modules/security/certificates/specification.nix b/nixos/modules/security/certificates/specification.nix
index db5007da41cb..668a78890bc8 100644
--- a/nixos/modules/security/certificates/specification.nix
+++ b/nixos/modules/security/certificates/specification.nix
@@ -6,10 +6,12 @@ let
   # Module of options for generated certificate files
   ini = pkgs.formats.ini { };
   toOpenSSLMultiVal = name: list:
-    listToAttrs (imap1 (i: val: {
-      name = "${name}.${toString i}";
-      value = toString val;
-    }) list);
+    listToAttrs (imap1
+      (i: val: {
+        name = "${name}.${toString i}";
+        value = toString val;
+      })
+      list);
   toOpenSSLMultiVals = attrs:
     pipe attrs [
       (mapAttrsToList (name: value:
@@ -117,7 +119,8 @@ let
       };
     };
   };
-in {
+in
+{
   options = with types; {
     service = mkOption {
       type = str;
@@ -239,58 +242,71 @@ in {
 
   config = {
     openssl = {
-      config = let
-        dnSect = "${name}_distringished_name";
-        extSect = "${name}_extensions";
-        sanSect = "${name}_subjectAltName";
-      in {
-        "req" = {
-          prompt = "no";
-          distinguished_name = dnSect;
-          req_extensions = extSect;
+      config =
+        let
+          dnSect = "${name}_distringished_name";
+          extSect = "${name}_extensions";
+          sanSect = "${name}_subjectAltName";
+        in
+        {
+          "req" = {
+            prompt = "no";
+            distinguished_name = dnSect;
+            req_extensions = extSect;
+          };
+          # Distinguished Name
+          ${dnSect} = { inherit (config.request) CN; } // config.request.names;
+          # Extensions
+          ${extSect} = { subjectAltName = "@${sanSect}"; };
+          # Subject Alternative Names
+          ${sanSect} = toOpenSSLMultiVals config.request.hosts;
         };
-        # Distinguished Name
-        ${dnSect} = { inherit (config.request) CN; } // config.request.names;
-        # Extensions
-        ${extSect} = { subjectAltName = "@${sanSect}"; };
-        # Subject Alternative Names
-        ${sanSect} = toOpenSSLMultiVals config.request.hosts;
-      };
 
       configFile = ini.generate "${name}_csr.cfg" config.openssl.config;
     };
     scripts = {
-      csr = pkgs.writeShellScript "${name}-mkcsr" (let
-        openssl = "${pkgs.openssl}/bin/openssl";
-        cfg = config.openssl.configFile;
-      in ''
-        ${openssl} req -config ${cfg} -batch -new -key /dev/stdin -outform PEM
-      '');
+      csr = pkgs.writeShellScript "${name}-mkcsr" (
+        let
+          openssl = "${pkgs.openssl}/bin/openssl";
+          cfg = config.openssl.configFile;
+        in
+        ''
+          ${openssl} req -config ${cfg} -batch -new -key /dev/stdin -outform PEM
+        ''
+      );
 
-      key = pkgs.writeShellScript "${name}-mkkey" (let
-        openssl = "${pkgs.openssl}/bin/openssl";
-        inherit (config.request) key;
-      in if (key ? rsa) then ''
-        ${openssl} genrsa ${toString (key.rsa.size or 2048)}
-      '' else if (key ? ecdsa) then ''
-        ${openssl} ecparam -name ${key.ecdsa.curve} -genkey -outform PEM
-      '' else
-        abort "Unknown key type: ${elemAt (attrNames key) 0}");
+      key = pkgs.writeShellScript "${name}-mkkey" (
+        let
+          openssl = "${pkgs.openssl}/bin/openssl";
+          inherit (config.request) key;
+        in
+        if (key ? rsa) then ''
+          ${openssl} genrsa ${toString (key.rsa.size or 2048)}
+        '' else if (key ? ecdsa) then ''
+          ${openssl} ecparam -name ${key.ecdsa.curve} -genkey -outform PEM
+        '' else
+          abort "Unknown key type: ${elemAt (attrNames key) 0}"
+      );
 
-      install = pkgs.writeShellScript "${name}-install" (let
-        install = src:
-          { path, owner ? "$(id -u)", group ? "$(id -g)", mode ? "0600" }:
-          "${pkgs.coreutils}/bin/install -Dv " + "-o ${owner} " + "-g ${group} "
-          + "-m ${mode} " + "${src} ${escapeShellArg path}";
-      in concatLines ([''
-        PKEY=''${1:-/dev/null}
-        CERT=''${2:-/dev/null}
-        CA=''${3:-/dev/null}
-      ''] ++ (optional (config ? private_key)
-        (install "$PKEY" config.private_key))
+      install = pkgs.writeShellScript "${name}-install" (
+        let
+          install = src:
+            { path, owner ? "$(id -u)", group ? "$(id -g)", mode ? "0600" }:
+            "${pkgs.coreutils}/bin/install -Dv " + "-o ${owner} " + "-g ${group} "
+            + "-m ${mode} " + "${src} ${escapeShellArg path}";
+        in
+        concatLines ([
+          ''
+            PKEY=''${1:-/dev/null}
+            CERT=''${2:-/dev/null}
+            CA=''${3:-/dev/null}
+          ''
+        ] ++ (optional (config ? private_key)
+          (install "$PKEY" config.private_key))
         ++ (optional (config ? private_key)
           (install "$CERT" config.certificate))
-        ++ (optional (config ? ca) (install "$CA" config.ca))));
+        ++ (optional (config ? ca) (install "$CA" config.ca)))
+      );
     };
   };
 }
diff --git a/nixos/modules/security/certificates/vault/default.nix b/nixos/modules/security/certificates/vault/default.nix
index 6c73fd9c8da6..ce080e3621d2 100644
--- a/nixos/modules/security/certificates/vault/default.nix
+++ b/nixos/modules/security/certificates/vault/default.nix
@@ -2,7 +2,8 @@
 let
   inherit (lib) concatStringsSep filterAttrs isPath mapAttrs' mkOption types;
   top = config.security.certificates;
-in {
+in
+{
   options = with types; {
     security.certificates.authorities.vault.settings = mkOption {
       type = submodule {
@@ -51,67 +52,72 @@ in {
   };
   # TODO: Certificate renewal
   # TODO: Support more certificate spec options
-  config = let
-    specs = filterAttrs (_: spec: spec.authority ? vault) top.specifications;
-  in {
-    systemd.services = mapAttrs' (name:
-      { request, scripts, authority, service, ... }:
-      let
-        inherit (authority) vault;
-        token = "$(cat ${vault.token})";
-        # `authority.vault` is a attrTag and *should* only have one child
-        # attr which *should* be convertible to a string
-        addr = with vault.vault;
-          if (protocol == "unix") then
-            (if (isPath address) then
-              "--unix-socket ${address} http://unix"
-            else
-              abort
-              "Vault protocol is unix but address ${address} is not a valid path")
-          else
-            "${protocol}://${address}:${toString port}";
-        endpoint = "${addr}/v1/pki/sign/${vault.role}";
-        curlFlags = concatStringsSep " " [
-          "--silent"
-          "--show-error"
-          "--header"
-          ("X-Vault-Token:${token}")
-          "--request"
-          "POST"
-        ];
-      in {
-        name = service;
-        value = {
-          path = with pkgs; [ curl coreutils jq ];
-          serviceConfig = {
-            Type = "oneshot";
-            RemainAfterExit = "true";
-            RuntimeDirectory = "certificate/${name}";
-            WorkingDirectory = "%t/certificate/${name}";
-            ExecStartPost =
-              [ "+${scripts.install} ./key.pem ./crt.pem ./ca.pem" ];
-          };
-          script = ''
-            KEY=./key.pem
-            CSR=./csr.pem
-            ${scripts.key} > $KEY
-            ${scripts.csr} < $KEY > $CSR
-            DATA=$(jq -n -c --rawfile CSR $CSR '{"csr":$CSR}')
-            curl --data "$DATA" ${curlFlags} ${endpoint} > cert.json
-            if jq -e 'has("errors")' < cert.json > /dev/null; then
-              echo '<3>Certificate request failed with:'
-              jq -r '.errors | map("<3>  " + .)[]' < cert.json
-              exit 1
-            fi
-            if jq -e 'has("warnings")' < cert.json > /dev/null; then
-              echo '<4>Certificate created with warnings:'
-              jq -r '.warnings | map("<4>  " + .)[]' < cert.json
-            fi
-            jq -r .data.certificate < cert.json > crt.pem
-            jq -r .data.issuing_ca < cert.json > ca.pem
-          '';
-        };
-      }) specs;
-  };
+  config =
+    let
+      specs = filterAttrs (_: spec: spec.authority ? vault) top.specifications;
+    in
+    {
+      systemd.services = mapAttrs'
+        (name:
+          { request, scripts, authority, service, ... }:
+          let
+            inherit (authority) vault;
+            token = "$(cat ${vault.token})";
+            # `authority.vault` is a attrTag and *should* only have one child
+            # attr which *should* be convertible to a string
+            addr = with vault.vault;
+              if (protocol == "unix") then
+                (if (isPath address) then
+                  "--unix-socket ${address} http://unix"
+                else
+                  abort
+                    "Vault protocol is unix but address ${address} is not a valid path")
+              else
+                "${protocol}://${address}:${toString port}";
+            endpoint = "${addr}/v1/pki/sign/${vault.role}";
+            curlFlags = concatStringsSep " " [
+              "--silent"
+              "--show-error"
+              "--header"
+              ("X-Vault-Token:${token}")
+              "--request"
+              "POST"
+            ];
+          in
+          {
+            name = service;
+            value = {
+              path = with pkgs; [ curl coreutils jq ];
+              serviceConfig = {
+                Type = "oneshot";
+                RemainAfterExit = "true";
+                RuntimeDirectory = "certificate/${name}";
+                WorkingDirectory = "%t/certificate/${name}";
+                ExecStartPost =
+                  [ "+${scripts.install} ./key.pem ./crt.pem ./ca.pem" ];
+              };
+              script = ''
+                KEY=./key.pem
+                CSR=./csr.pem
+                ${scripts.key} > $KEY
+                ${scripts.csr} < $KEY > $CSR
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
+            };
+          })
+        specs;
+    };
   imports = [ ./server.nix ];
 }
diff --git a/nixos/modules/security/certificates/vault/server.nix b/nixos/modules/security/certificates/vault/server.nix
index d64919cf5c06..e5a5fc62a4e1 100644
--- a/nixos/modules/security/certificates/vault/server.nix
+++ b/nixos/modules/security/certificates/vault/server.nix
@@ -6,7 +6,8 @@ let
   addr = "http://127.0.0.1:8200";
   token = "/var/lib/vault/.vault-token";
   role = "test";
-in {
+in
+{
   options.security.certificates.authorities.vault.server = {
     enable = mkOption {
       type = types.bool;
diff --git a/nixos/tests/certificates/default.nix b/nixos/tests/certificates/default.nix
index a2e7b3c6bf82..6fadab9d2154 100644
--- a/nixos/tests/certificates/default.nix
+++ b/nixos/tests/certificates/default.nix
@@ -38,7 +38,8 @@ let
   '';
 
   # TODO: Make a better certificate testing framework for multiple authorities to hook into
-in {
+in
+{
   local = runTest {
     inherit testScript defaults;
     name = "certificates-local";
@@ -53,7 +54,7 @@ in {
     inherit testScript defaults;
     name = "certificate-vault";
     node.pkgsReadOnly = false;
-    nodes.machine = { pkgs, config, lib, ... }: {
+    nodes.machine = { config, ... }: {
       nixpkgs.config.allowUnfree = true;
       security.certificates = {
         authorities.vault = { server.enable = true; };

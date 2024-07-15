From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] made use of common functions lib
Date: Mon, 15 Jul 2024 22:26:56 +0000
Message-ID: <327498.patch.1eb6cbad0f67@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/1eb6cbad0f67cdaab3ace5f8bc5157f24c8d0d62
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/certificates/local.nix | 107 +++++-----
 .../security/certificates/specification.nix   | 186 ++++++++++--------
 2 files changed, 153 insertions(+), 140 deletions(-)

diff --git a/nixos/modules/security/certificates/local.nix b/nixos/modules/security/certificates/local.nix
index 05f932a641be..b4fd60cc0ee0 100644
--- a/nixos/modules/security/certificates/local.nix
+++ b/nixos/modules/security/certificates/local.nix
@@ -4,6 +4,8 @@ let
   inherit (lib)
     concatStringsSep escapeShellArg filterAttrs mapAttrs mapAttrsToList mkMerge
     mkOption pipe types;
+  lib-cert = import ./lib.nix { inherit lib; };
+  toOpenSSLShell = lib-cert.openssl.toShell;
   cfg = config.security.certificates.authorities.local;
   modules = with types; {
     root.options = {
@@ -39,20 +41,28 @@ in
         default = { };
       };
     };
-    # description = ''
-    #   Generates a basic Certificate Authority locally which is then used to
-    #   sign certificates.
-    #   :::{.warn}
-    #   Primarily meant for testing purposes.
-    #   :::
-    # '';
   };
   # TODO: Certificate renewal
   config =
     let
-      # Self-signed root CA script, manually generated using OpenSSL to support
-      # user-defined CN and potentially other features
-      opensslCfg = writeText "cert-local-config" (lib.generators.toINI { } ({
+      # config sections for defined CA roots
+      rootsConfig = mapAttrs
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
+            default_days = 365;
+            copy_extensions = "copy";
+          })
+        cfg.roots;
+      # config for signing certificates
+      authorityConfig = {
         ca.default_ca = cfg.settings.root;
         req.x509_extensions = "v3_ca";
         policy_default = {
@@ -66,27 +76,21 @@ in
         v3_ca = {
           subjectKeyIdentifier = "hash";
           authorityKeyIdentifier = "keyid:always,issuer";
-          basicConstraints = "critical, CA:true";
-          keyUsage = "critical, digitalSignature, cRLSign, keyCertSign";
+          basicConstraints = [
+            "critical"
+            "CA:true"
+          ];
+          keyUsage = [
+            "critical"
+            "digitalSignature"
+            "cRLSign"
+            "keyCertSign"
+          ];
         };
-      } // (mapAttrs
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
-
-            default_days = 365;
-            copy_extensions = "copy";
-          })
-        cfg.roots)));
-      mkCommand = cmd: args: concatStringsSep " " ([ cmd ] ++ args);
-      openssl = mkCommand "openssl";
+      } // rootsConfig;
+      opensslCnf = writeText
+        "cert-local-config"
+        (lib-cert.openssl.toConfigFile { } authorityConfig);
       # base service config
       baseService = {
         wantedBy = [ "multi-user.target" ];
@@ -114,23 +118,16 @@ in
                   mkdir -m 0700 -p ./${name}
                   touch ./${name}/index.txt
                   echo 00 > ./${name}/serial
-                  ${openssl [
-                    "req"
-                    "-config"
-                    "${opensslCfg}"
-                    "-x509"
-                    "-nodes"
-                    "-days"
-                    "365"
-                    "-newkey"
-                    "rsa:2048"
-                    "-keyout"
-                    "${name}/ca.key.pem"
-                    "-out"
-                    "${name}/ca.cert.pem"
-                    "-subj"
-                    (escapeShellArg "/CN=${root.CN}")
-                  ]}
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
                 '';
               }
             ];
@@ -149,16 +146,12 @@ in
               key = path "key.pem";
               crt = path "crt.pem";
               ca = escapeShellArg "./${root}/ca.cert.pem";
-              signRequest = openssl [
-                "ca"
-                "-batch"
-                "-config"
-                "${opensslCfg}"
-                "-name"
-                authority.local.root
-                "-in"
-                "-"
-              ];
+              signRequest = toOpenSSLShell "ca" {
+                config = opensslCnf;
+                batch = true;
+                name = authority.local.root;
+                "in" = "-";
+              };
             in
             {
               "${service}" = mkMerge [
diff --git a/nixos/modules/security/certificates/specification.nix b/nixos/modules/security/certificates/specification.nix
index 98963dec0cd2..64bb8c90e1cb 100644
--- a/nixos/modules/security/certificates/specification.nix
+++ b/nixos/modules/security/certificates/specification.nix
@@ -3,25 +3,8 @@ let
   inherit (lib)
     attrNames concatLines elemAt escapeShellArg imap1 isList listToAttrs
     mapAttrsToList mergeAttrsList optional pipe mkOption types;
+  lib-cert = import ./lib.nix { inherit lib; };
   # Module of options for generated certificate files
-  ini = pkgs.formats.ini { };
-  toOpenSSLMultiVal = name: list:
-    listToAttrs (imap1
-      (i: val: {
-        name = "${name}.${toString i}";
-        value = toString val;
-      })
-      list);
-  toOpenSSLMultiVals = attrs:
-    pipe attrs [
-      (mapAttrsToList (name: value:
-        if (isList value) then
-          (toOpenSSLMultiVal name value)
-        else {
-          ${name} = value;
-        }))
-      mergeAttrsList
-    ];
   file = with types; {
     options = {
       path = mkOption {
@@ -191,7 +174,20 @@ in
     # Internal options for use by authorities
     openssl = {
       config = mkOption {
-        type = ini.type;
+        type = attrsOf (attrsOf (
+          oneOf [
+            bool
+            number
+            str
+            (listOf (
+              oneOf [
+                bool
+                number
+                str
+              ]
+            ))
+          ]
+        ));
         description = ''
           The resultant CSR structures as a OpenSSL config file. suitable for
           passing to `openssl req`.
@@ -253,73 +249,97 @@ in
     };
   };
 
-  config = {
-    openssl = {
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
+  config =
+    let
+      openssl = cmd: args:
+        "${pkgs.openssl}/bin/${lib-cert.openssl.toShell cmd args}";
+    in
+    {
+      openssl = {
+        config =
+          let
+            dnSect = "${name}_distringished_name";
+            extSect = "${name}_extensions";
+            sanSect = "${name}_subjectAltName";
+          in
+          {
+            "req" = {
+              prompt = "no";
+              distinguished_name = dnSect;
+              req_extensions = extSect;
+            };
+            # Distinguished Name
+            ${dnSect} = { inherit (config.request) CN; } // config.request.names;
+            # Extensions
+            ${extSect} = { subjectAltName = "@${sanSect}"; };
+            # Subject Alternative Names
+            ${sanSect} = lib-cert.openssl.toMultiVals config.request.hosts;
           };
-          # Distinguished Name
-          ${dnSect} = { inherit (config.request) CN; } // config.request.names;
-          # Extensions
-          ${extSect} = { subjectAltName = "@${sanSect}"; };
-          # Subject Alternative Names
-          ${sanSect} = toOpenSSLMultiVals config.request.hosts;
-        };
 
-      configFile = ini.generate "${name}_csr.cfg" config.openssl.config;
-    };
-    scripts = {
-      csr = pkgs.writeShellScript "${name}-mkcsr" (
-        let
-          openssl = "${pkgs.openssl}/bin/openssl";
-          cfg = config.openssl.configFile;
-        in
-        ''
-          ${openssl} req -config ${cfg} -batch -new -key /dev/stdin -outform PEM
-        ''
-      );
+        configFile = pkgs.writeText
+          "${name}-openssl.cnf"
+          (lib-cert.openssl.toConfigFile { } config.openssl.config);
+      };
+      scripts = {
+        csr = pkgs.writeShellScript "${name}-mkcsr" (
+          openssl "req" {
+            config = config.openssl.configFile;
+            outform = "PEM";
+            batch = true;
+            new = true;
+            key = "/dev/stdin";
+          }
+        );
 
-      key = pkgs.writeShellScript "${name}-mkkey" (
-        let
-          openssl = "${pkgs.openssl}/bin/openssl";
-          inherit (config.request) key;
-        in
-        if (key ? rsa) then ''
-          ${openssl} genrsa ${toString (key.rsa.size or 2048)}
-        '' else if (key ? ecdsa) then ''
-          ${openssl} ecparam -name ${key.ecdsa.curve} -genkey -outform PEM
-        '' else
-          abort "Unknown key type: ${elemAt (attrNames key) 0}"
-      );
+        key = pkgs.writeShellScript "${name}-mkkey" (
+          let
+            inherit (config.request) key;
+          in
+          if (key ? rsa)
+          then
+            openssl "genpkey"
+              {
+                outform = "PEM";
+                algorithm = "RSA";
+                pkeyopt = "rsa_keygen_bits:${toString key.rsa.size}";
+              }
+          else if (key ? ecdsa)
+          then
+            openssl "ecparam"
+              {
+                outform = "PEM";
+                name = key.ecdsa.curve;
+                genkey = true;
+              }
+          else
+            abort "Unknown key type: ${elemAt (attrNames key) 0}"
+        );
 
-      install = pkgs.writeShellScript "${name}-install" (
-        let
-          install = src:
-            { path, owner ? "$(id -u)", group ? "$(id -g)", mode ? "0600" }:
-            "${pkgs.coreutils}/bin/install -Dv " + "-o ${owner} " + "-g ${group} "
-            + "-m ${mode} " + "${src} ${escapeShellArg path}";
-        in
-        concatLines ([
-          ''
-            PKEY=''${1:-/dev/null}
-            CERT=''${2:-/dev/null}
-            CA=''${3:-/dev/null}
-          ''
-        ] ++ (optional (config ? private_key)
-          (install "$PKEY" config.private_key))
-        ++ (optional (config ? private_key)
-          (install "$CERT" config.certificate))
-        ++ (optional (config ? ca) (install "$CA" config.ca)))
-      );
+        install = pkgs.writeShellScript "${name}-install" (
+          let
+            install = src:
+              { path, owner ? "$(id -u)", group ? "$(id -g)", mode ? "0600" }:
+              "${pkgs.coreutils}/bin/install ${
+                  lib.cli.toGNUCommandLineShell {} {
+                    inherit owner group mode;
+                    D = true;
+                    verbose = true;
+                    compare = true;
+                  }
+                } ${src} ${escapeShellArg path}";
+          in
+          concatLines ([
+            ''
+              PKEY=''${1:-/dev/null}
+              CERT=''${2:-/dev/null}
+              CA=''${3:-/dev/null}
+            ''
+          ] ++ (optional (config ? private_key)
+            (install "$PKEY" config.private_key))
+          ++ (optional (config ? private_key)
+            (install "$CERT" config.certificate))
+          ++ (optional (config ? ca) (install "$CA" config.ca)))
+        );
+      };
     };
-  };
 }

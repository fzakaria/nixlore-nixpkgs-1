From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] Added helper scripts to specification
Date: Mon, 15 Jul 2024 22:26:51 +0000
Message-ID: <327498.patch.ed2587b539bc@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/ed2587b539bc9b81a620c5b84c80b1847cdf1be9
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These scripts will generate the key, csr, and install the final certificate
according to the specification.
---
 .../modules/security/certificates/default.nix |   6 +-
 .../security/certificates/specification.nix   | 195 +++++++++++++++++-
 2 files changed, 194 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/security/certificates/default.nix b/nixos/modules/security/certificates/default.nix
index 4f050a9d4198..6fd828aa081b 100644
--- a/nixos/modules/security/certificates/default.nix
+++ b/nixos/modules/security/certificates/default.nix
@@ -1,5 +1,5 @@
 # TODO: Make a utility library of common functions that authorities will want.
-{ lib, config, options, ... }:
+{ lib, config, options, pkgs, ... }:
 let
   inherit (lib)
     evalModules
@@ -34,9 +34,9 @@ in
           modules = [
             (import ./specification.nix)
             {
-              config._module.args = { 
+              config._module.args = {
                 inherit (config.security.certificates) defaultAuthority;
-                inherit authorities;
+                inherit pkgs authorities;
               };
             }
           ];
diff --git a/nixos/modules/security/certificates/specification.nix b/nixos/modules/security/certificates/specification.nix
index 21b64aeaed5e..0ff9e42285d9 100644
--- a/nixos/modules/security/certificates/specification.nix
+++ b/nixos/modules/security/certificates/specification.nix
@@ -1,9 +1,46 @@
-{ lib, name, authorities, defaultAuthority, ... }:
+{ lib
+, config
+, pkgs
+, name
+, authorities
+, defaultAuthority
+, ...
+}:
 let
   inherit (lib)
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
     mkOption
     types;
   # Module of options for generated certificate files
+  ini = pkgs.formats.ini { };
+  toOpenSSLMultiVal = name: list: listToAttrs (
+    imap1
+      (i: val: {
+        name = "${name}.${toString i}";
+        value = toString val;
+      })
+      list
+  );
+  toOpenSSLMultiVals = attrs: pipe attrs [
+    (mapAttrsToList
+      (name: value:
+        if (isList value)
+        then (toOpenSSLMultiVal name value)
+        else { ${name} = value; }
+      )
+    )
+    mergeAttrsList
+  ];
   file = with types; {
     options = {
       path = mkOption {
@@ -44,16 +81,16 @@ let
         '';
         type = coercedTo
           (listOf str)
-          (hosts: { dns = hosts; })
+          (hosts: { DNS = hosts; })
           (submodule {
             options = {
-              dns = mkOption {
+              DNS = mkOption {
                 type = listOf str;
                 description =
                   "DNS SANs.";
                 default = [ ];
               };
-              ip = mkOption {
+              IP = mkOption {
                 type = listOf str;
                 description =
                   "IP SANs.";
@@ -161,5 +198,155 @@ in
       '';
       default = null;
     };
+
+    # Internal options for use by authorities
+    openssl = {
+      config = mkOption {
+        type = ini.type;
+        description = ''
+          The resultant CSR structures as a OpenSSL config file. suitable for 
+          passing to `openssl req`.
+          ::: {.note}
+          This will typically be used to generate `configFile` and auto 
+          generated from the certificate specification.
+          :::
+        '';
+        visible = false;
+      };
+
+      configFile = mkOption {
+        type = path;
+        description = ''
+          A OpenSSL config file that when passed to `openssl req` will result in
+          a "Certificate Signing Request" corresponding to the specification.
+          ::: {.note}
+          This will typically be auto generated from `config`
+          :::
+        '';
+        visible = false;
+      };
+    };
+
+    scripts = {
+      csr = mkOption {
+        type = pathInStore;
+        description = ''
+          A executable that when run will read the private key on stdin and output
+          a Certificate Signing Request on stdout in PEM format.  
+          ::: {.warn}
+          Store objects are world readable and MUST not contain any secrets. As 
+          such keys and certificates are generated at runtime not buildtime.
+          :::
+        '';
+        visible = false;
+      };
+
+      key = mkOption {
+        type = pathInStore;
+        description = ''
+          A executable that when run will produce a private key on stdout in PEM 
+          format.
+          ::: {.warn}
+          Store objects are world readable and MUST not contain any secrets. As 
+          such keys and certificates are generated at runtime not buildtime.
+          :::
+        '';
+      };
+
+      install = mkOption {
+        type = pathInStore;
+        description = ''
+          A executable that takes 3 path arguments to the private key file, 
+          certificate file, and certificate authority certificate file. Then 
+          copies those file to their destinations ensuring correct permissions.  
+        '';
+      };
+    };
+  };
+
+  config = {
+    openssl = {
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
+          ${dnSect} = {
+            inherit (config.request) CN;
+          } // config.request.names;
+          # Extensions
+          ${extSect} = {
+            subjectAltName = "@${sanSect}";
+          };
+          # Subject Alternative Names
+          ${sanSect} = toOpenSSLMultiVals config.request.hosts;
+        };
+
+      configFile = ini.generate "${name}_csr.cfg" config.openssl.config;
+    };
+    scripts = {
+      csr = pkgs.writeShellScript "${name}-mkcsr" (
+        let
+          openssl = "${pkgs.openssl}/bin/openssl";
+          cfg = config.openssl.configFile;
+        in
+        ''
+          ${openssl} req -config ${cfg} -batch -new -key /dev/stdin -outform PEM 
+        ''
+      );
+
+      key = pkgs.writeShellScript "${name}-mkkey" (
+        let
+          openssl = "${pkgs.openssl}/bin/openssl";
+          inherit (config.request) key;
+        in
+        if (key ? rsa) then ''
+          ${openssl} genrsa ${toString (key.rsa.size or 2048)}
+        ''
+        else if (key ? ecdsa) then ''
+          ${openssl} ecparam -name ${key.ecdsa.curve} -genkey -outform PEM
+        ''
+        else abort "Unknown key type: ${elemAt (attrNames key) 0}"
+      );
+
+      install = pkgs.writeShellScript "${name}-install" (
+        let
+          install =
+            src:
+            { path
+            , owner ? "$(id -u)"
+            , group ? "$(id -g)"
+            , mode ? "0600"
+            }:
+            "${pkgs.coreutils}/bin/install -Dv "
+            + "-o ${owner} "
+            + "-g ${group} "
+            + "-m ${mode} "
+            + "${src} ${escapeShellArg path}";
+        in
+        concatLines (
+          [
+            ''
+              PKEY=''${1:-/dev/null}
+              CERT=''${2:-/dev/null}
+              CA=''${3:-/dev/null}
+            ''
+          ]
+          ++ (optional (config ? private_key)
+            (install "$PKEY" config.private_key))
+          ++ (optional (config ? private_key)
+            (install "$CERT" config.certificate))
+          ++ (optional (config ? ca) (install "$CA" config.ca))
+        )
+      );
+    };
   };
 }

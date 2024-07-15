From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] big update
Date: Mon, 15 Jul 2024 22:27:00 +0000
Message-ID: <327498.patch.4afa78130a1e@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/4afa78130a1e2354a3f71c14541a97b1725761be
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/security/certificates/default.nix |  81 +++----
 nixos/modules/security/certificates/issue.nix |  10 +
 nixos/modules/security/certificates/lib.nix   |  46 ++--
 nixos/modules/security/certificates/local.nix | 204 +-----------------
 .../security/certificates/local/default.nix   | 163 ++++++++++++++
 .../security/certificates/local/submodule.nix |  65 ++++++
 .../security/certificates/pkgs/CSR.cnf.nix    |  48 +++++
 .../certificates/pkgs/CSR.generate.nix        |  29 +++
 .../certificates/specification/default.nix    |  42 ++--
 nixos/tests/certificates/default.nix          |   7 +-
 10 files changed, 410 insertions(+), 285 deletions(-)
 create mode 100644 nixos/modules/security/certificates/issue.nix
 create mode 100644 nixos/modules/security/certificates/local/default.nix
 create mode 100644 nixos/modules/security/certificates/local/submodule.nix
 create mode 100644 nixos/modules/security/certificates/pkgs/CSR.cnf.nix
 create mode 100644 nixos/modules/security/certificates/pkgs/CSR.generate.nix

diff --git a/nixos/modules/security/certificates/default.nix b/nixos/modules/security/certificates/default.nix
index 99aeb32ecd8c..65ece88a10fa 100644
--- a/nixos/modules/security/certificates/default.nix
+++ b/nixos/modules/security/certificates/default.nix
@@ -7,25 +7,19 @@
 }:
 let
   inherit (lib)
-    evalModules
-    getAttr
-    mapAttrs
+    attrNames
+    mapAttrs'
     mapAttrsToList
     mkOption
+    mkOptionDefault
     types
     ;
   # TODO: option names could probably be changed
   top = options.security.certificates;
+  cfg = config.security.certificates;
 
   # collect all the authorities defined under
   # `security.certificates.authorities` and map to their settings
-  authorities = lib.pipe top.authorities.type.getSubModules [
-    (modules: { inherit modules; })
-    evalModules
-    (getAttr "options")
-    (lib.filterAttrs (name: _: name != "_module"))
-    (mapAttrs (_: value: value.settings or (mkOption { })))
-  ];
 in
 {
   options.security.certificates = {
@@ -37,10 +31,18 @@ in
       type = types.attrsOf (types.submoduleWith {
         modules = [
           (import ./specification)
+          cfg.authorityModule
           {
-            config._module.args = {
-              inherit (config.security.certificates) defaultAuthority;
-              inherit pkgs authorities;
+            config = {
+              _module.args = {
+                inherit pkgs;
+                inherit (cfg)
+                  authorities
+                  defaultAuthority;
+                lib = lib // {
+                  cert = (import ./lib.nix { inherit lib pkgs; });
+                };
+              };
             };
           }
         ];
@@ -48,6 +50,16 @@ in
       default = { };
     };
 
+    authorityModule = mkOption
+      {
+        type = types.deferredModule;
+        description = ''
+          Authority submodules defining per-authority options and settings. The
+          module(s) defined here will be included in the specification submodule
+        '';
+        default = { };
+      };
+
     # For authority collection to work and delegating certificate & authority
     # specific settings the authorities option must be comprised of submodules
     # those submodules must contain a settings option, the type of the settings
@@ -69,7 +81,7 @@ in
     # TODO: Is this a good way to do this? Is a enum str (attrNames authorities)
     # a better way to do this?
     defaultAuthority = mkOption {
-      type = types.attrTag authorities;
+      type = types.enum (attrNames cfg.authorities);
       description = ''
         Default certificate authority to use
       '';
@@ -80,30 +92,27 @@ in
     ./local.nix
     ./vault
   ];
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
-
-      systemd.targets = {
-        certificates = {
-          wants = mapAttrsToList (_: cert: "${cert.service}.service") cfg.specifications;
-          wantedBy = [ "multi-user.target" ];
-        };
+  config = {
+    systemd = {
+      targets.certificates = {
+        wants = mapAttrsToList (_: cert: "${cert.service}.service") cfg.specifications;
+        wantedBy = [ "multi-user.target" ];
       };
+      services = mapAttrs'
+        (name: cert: {
+          name = cert.service;
+          value = {
+            description = "Generate ${name} certificate";
+            script = cert.output.scripts.mkCertificate;
+            serviceConfig = {
+              Type = "oneshot";
+              RemainAfterExit = true;
+            };
+          };
+        })
+        cfg.specifications;
     };
+  };
 
   meta = {
     maintainers = lib.maintainers.MadnessASAP;
diff --git a/nixos/modules/security/certificates/issue.nix b/nixos/modules/security/certificates/issue.nix
new file mode 100644
index 000000000000..b26836616820
--- /dev/null
+++ b/nixos/modules/security/certificates/issue.nix
@@ -0,0 +1,10 @@
+{
+  stdenv,
+  bash,
+  certificatePath,
+  privateKeyPath,
+  certificateAuthorityPath,
+}:
+stdenv.mkDerivation rec {
+
+}
\ No newline at end of file
diff --git a/nixos/modules/security/certificates/lib.nix b/nixos/modules/security/certificates/lib.nix
index 98005364fb3e..8338e43a4f4c 100644
--- a/nixos/modules/security/certificates/lib.nix
+++ b/nixos/modules/security/certificates/lib.nix
@@ -1,5 +1,5 @@
 # Helper functions for use around the security.certificates module
-{ lib }:
+{ lib, pkgs }:
 let
   inherit (lib)
     any
@@ -56,10 +56,12 @@ in
     toMultiValLong =
       name: list:
       listToAttrs (
-        imap1 (i: val: {
-          name = "${name}.${toString i}";
-          value = toString val;
-        }) list
+        imap1
+          (i: val: {
+            name = "${name}.${toString i}";
+            value = toString val;
+          })
+          list
       );
 
     /**
@@ -97,27 +99,27 @@ in
       toMultiValLong
       :::
 
-      # Inputs
-      Options
-      : Empty set, for future use
-
       # Type
       ```
-      toConfigFile :: AttrSet -> AttrSet
+      config :: { type, generate }
       ```
     */
-    toConfigFile =
-      with lib.generators;
-      { }:
-      toINI {
-        mkKeyValue = mkKeyValueDefault {
-          mkValueString =
-            v:
-            if (lib.isList v) then
-              toMultiValShort (map (mkValueStringDefault { }) v)
-            else
-              mkValueStringDefault { } v;
-        } "=";
+    config =
+      let
+        inherit (lib.generators)
+          mkKeyValueDefault
+          mkValueStringDefault;
+      in
+      pkgs.formats.ini {
+        mkKeyValue = mkKeyValueDefault
+          {
+            mkValueString =
+              v:
+              if (lib.isList v) then
+                toMultiValShort (map (mkValueStringDefault { }) v)
+              else
+                mkValueStringDefault { } v;
+          } "=";
       };
     /**
       OpenSSL shell command
diff --git a/nixos/modules/security/certificates/local.nix b/nixos/modules/security/certificates/local.nix
index 6a3dc4e2dfa8..8b137891791f 100644
--- a/nixos/modules/security/certificates/local.nix
+++ b/nixos/modules/security/certificates/local.nix
@@ -1,203 +1 @@
-{ lib
-, config
-, pkgs
-, ...
-}:
-let
-  inherit (pkgs) writeText;
-  inherit (lib)
-    escapeShellArg
-    filterAttrs
-    mapAttrs
-    mapAttrsToList
-    mkMerge
-    mkOption
-    pipe
-    types
-    ;
-  lib-cert = import ./lib.nix { inherit lib; };
-  toOpenSSLShell = lib-cert.openssl.toShell;
-  cfg = config.security.certificates.authorities.local;
-  modules = {
-    root.options = {
-      CN = mkOption {
-        type = types.str;
-        description = "Common Name";
-      };
-    };
-    settings.options = {
-      root = mkOption {
-        type = types.str;
-        description = "Root certificate to use.";
-        default = "default";
-      };
-    };
-  };
-in
-{
-  options = {
-    security.certificates.authorities.local = {
-      roots = mkOption {
-        type = types.attrsOf (types.submodule modules.root);
-        description = ''
-          Certificate Authority roots to generate for signing certificates.
-        '';
-        default = {
-          default = {
-            CN = "Self Signed CA";
-          };
-        };
-      };
-      settings = mkOption {
-        type = types.submodule modules.settings;
-        description = ''
-          Per certificate options specific to the "local" authority.
-        '';
-        default = { };
-      };
-    };
-  };
-  # TODO: Certificate renewal
-  config =
-    let
-      # config sections for defined CA roots
-      rootsConfig = mapAttrs
-        (
-          name: root:
-            let
-              dir = "$ENV::STATE_DIRECTORY/${name}";
-            in
-            {
-              certificate = "${dir}/ca.cert.pem";
-              private_key = "${dir}/ca.key.pem";
-              database = "${dir}/index.txt";
-              serial = "${dir}/serial";
-              new_certs_dir = "${dir}";
-              policy = "policy_default";
-              default_md = "sha256";
-              default_days = 365;
-              copy_extensions = "copy";
-            }
-        )
-        cfg.roots;
-      # config for signing certificates
-      authorityConfig = {
-        ca.default_ca = cfg.settings.root;
-        req.x509_extensions = "v3_ca";
-        policy_default = {
-          commonName = "supplied";
-          countryName = "optional";
-          stateOrProvinceName = "optional";
-          organizationName = "optional";
-          organizationalUnitName = "optional";
-          emailAddress = "optional";
-        };
-        v3_ca = {
-          subjectKeyIdentifier = "hash";
-          authorityKeyIdentifier = "keyid:always,issuer";
-          basicConstraints = [
-            "critical"
-            "CA:true"
-          ];
-          keyUsage = [
-            "critical"
-            "digitalSignature"
-            "cRLSign"
-            "keyCertSign"
-          ];
-        };
-      } // rootsConfig;
-      opensslCnf = writeText "cert-local-config" (lib-cert.openssl.toConfigFile { } authorityConfig);
-      # base service config
-      baseService = {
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
-      };
-    in
-    {
-      systemd.services = mkMerge (
-        # Generate all local roots
-        (mapAttrsToList
-          (name: root: {
-            "certificate-local-${name}" = mkMerge [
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
-        # Generate requested certificates
-        ++ (pipe config.security.certificates.specifications [
-          # Get only the specifications with local as the authority
-          (filterAttrs (_: spec: spec.authority ? local))
-          # Generate services to create the certificates
-          (mapAttrsToList (
-            name:
-            { authority
-            , service
-            , output
-            , ...
-            }:
-            let
-              inherit (authority.local) root;
-              inherit (output) scripts;
-              path = file: escapeShellArg "./${name}/${file}";
-              key = path "key.pem";
-              crt = path "crt.pem";
-              ca = escapeShellArg "./${root}/ca.cert.pem";
-              signRequest = toOpenSSLShell "ca" {
-                config = opensslCnf;
-                batch = true;
-                name = authority.local.root;
-                "in" = "-";
-              };
-            in
-            {
-              "${service}" = mkMerge [
-                baseService
-                {
-                  requires = [ "certificate-local-${root}.service" ];
-                  after = [ "certificate-local-${root}.service" ];
-                  # Certificate generation happens under a DynamicUser with
-                  # limited permissions, installation occurs after with root
-                  # permissions.
-                  script = ''
-                    mkdir -m 0700 -p ${path ""}
-                    ${scripts.mkKey} > ${key}
-                    ${scripts.mkCSR} < ${key} | flock ./lock ${signRequest} > ${crt}
-                  '';
-                  serviceConfig.ExecStartPost = [ "+${scripts.doInstall} ${key} ${crt} ${ca}" ];
-                }
-              ];
-            }
-          ))
-        ])
-      );
-    };
-}
+
diff --git a/nixos/modules/security/certificates/local/default.nix b/nixos/modules/security/certificates/local/default.nix
new file mode 100644
index 000000000000..9f5b73c9ffce
--- /dev/null
+++ b/nixos/modules/security/certificates/local/default.nix
@@ -0,0 +1,163 @@
+{ lib
+, config
+, pkgs
+, ...
+}:
+let
+  inherit (lib)
+    filterAttrs
+    mapAttrs
+    mapAttrs'
+    mkMerge
+    mkOption
+    types
+    ;
+  lib-cert = import ../lib.nix { inherit lib pkgs; };
+  toOpenSSLShell = lib-cert.openssl.toShell;
+  cfg = config.security.certificates.authorities.local;
+in
+{
+  options.security.certificates = {
+    authorities.local = {
+      roots = mkOption {
+        type = types.attrsOf
+          (
+            types.submodule
+              ({ name, ... }: {
+                options = {
+                  CN = mkOption {
+                    type = types.str;
+                    description = "Common Name";
+                  };
+                  config = mkOption {
+                    type = lib-cert.openssl.config.type;
+                    default =
+                      let
+                        stateDir = "${cfg.stateDirectory}/${name}";
+                      in
+                      {
+                        certificate = "${stateDir}/ca.cert.pem";
+                        private_key = "${stateDir}/ca.key.pem";
+                        database = "${stateDir}/index.txt";
+                        serial = "${stateDir}/serial";
+                        new_certs_dir = "${stateDir}";
+                        policy = "policy_default";
+                        default_md = "sha256";
+                        default_days = 365;
+                        copy_extensions = "copy";
+                      };
+                  };
+                };
+              })
+          );
+        description = ''
+          Certificate Authority roots to generate for signing certificates.
+        '';
+        default = {
+          default = {
+            CN = "Self Signed CA";
+          };
+        };
+      };
+      stateDirectory =
+        mkOption
+          {
+            type = types.path;
+            default = "/var/lib/cert-local";
+          };
+      config = mkOption {
+        type = types.submodule {
+          freeformType = lib-cert.openssl.config.type;
+        };
+      };
+      configFile = mkOption {
+        type = types.path;
+        default = lib-cert.openssl.config.generate cfg.config;
+      };
+    };
+  };
+  # TODO: Certificate renewal
+  config = {
+    systemd.services = mkMerge [
+      # Generate all local roots
+      (mapAttrs'
+        (name: root: {
+          name = "certificate-local-${name}";
+          value = {
+            description = "Generates CA roots for ";
+            script = ''
+                                          mkdir -m 0700 -p $CA_ROOT/${name}
+                                          cd $CA_ROOT/${name}
+                                          touch ./index.txt
+                                          echo 00 > ./serial
+                                          ${toOpenSSLShell "req" {
+              config = cfg.configFile;
+              x509 = true;
+              nodes = true;
+              days = 365;
+              newkey = "rsa:2048";
+              keyout = "ca.key.pem";
+              out = "ca.cert.pem";
+              subj = "/CN=${root.CN}";
+              }}
+            '';
+            path = [
+              pkgs.openssl
+              pkgs.util-linux
+            ];
+            serviceConfig = {
+              Type = "oneshot";
+              RemainAfterExit = true;
+            };
+          };
+        })
+        cfg.roots)
+      (mapAttrs'
+        (name: cert: {
+          name = cert.service;
+          value = {
+            requires = [ "certificate-local-${cert.authority.local.root}.service" ];
+            after = [ "certificate-local-${cert.authority.local.root}.service" ];
+          };
+        })
+        (filterAttrs
+          (_: cert: cert.authority ? local)
+          config.security.certificates.specifications
+        )
+      )
+    ];
+    security.certificates = {
+      authorityModule = import ./submodule.nix;
+      authorities.local.config = mkMerge [
+        {
+          req.x509_extensions = "v3_ca";
+          policy_default = {
+            commonName = "supplied";
+            countryName = "optional";
+            stateOrProvinceName = "optional";
+            organizationName = "optional";
+            organizationalUnitName = "optional";
+            emailAddress = "optional";
+          };
+          v3_ca = {
+            subjectKeyIdentifier = "hash";
+            authorityKeyIdentifier = "keyid:always,issuer";
+            basicConstraints = [
+              "critical"
+              "CA:true"
+            ];
+            keyUsage = [
+              "critical"
+              "digitalSignature"
+              "cRLSign"
+              "keyCertSign"
+            ];
+          };
+        }
+      ] ++ (
+        mapAttrs (_: root: root.config) cfg.roots
+      );
+
+    };
+  };
+}
diff --git a/nixos/modules/security/certificates/local/submodule.nix b/nixos/modules/security/certificates/local/submodule.nix
new file mode 100644
index 000000000000..5bdff842b6d6
--- /dev/null
+++ b/nixos/modules/security/certificates/local/submodule.nix
@@ -0,0 +1,65 @@
+{ authorities
+, pkgs
+, config
+, lib
+, name
+, ...
+}:
+let
+  inherit (lib)
+    escapeShellArg
+    mkIf
+    mkOption
+    types
+    ;
+  inherit (authorities) local;
+in
+{
+  options = {
+    authority = mkOption {
+      type = types.attrTag {
+        local = mkOption {
+          type = types.submodule {
+            options.root = mkOption {
+              type = types.str;
+              description = "Root certificate to use.";
+              default = "default";
+            };
+          };
+        };
+      };
+    };
+  };
+  config = mkIf (config.authority ? local) {
+    output.scripts.mkCertificate =
+      let
+        inherit (config.output.scripts) mkKey mkCSR doInstall;
+        inherit (config.authority.local) root;
+        path = file: escapeShellArg "./${name}/${file}";
+        key = path "key.pem";
+        crt = path "crt.pem";
+        ca = escapeShellArg "${local.stateDir}/${root}/ca.cert.pem";
+        signRequest = lib.cert.openssl.toShell "ca" {
+          config = local.configFile;
+          batch = true;
+          name = root;
+          "in" = "-";
+        };
+        app = pkgs.writeShellApplication {
+          name = "certificate-${name}-mkCertificate";
+          runtimeInputs = with pkgs; [
+            flock
+            openssl
+          ];
+          text = ''
+            # shellcheck disable=SC2174 # intended behavior
+            mkdir -m 0700 -p ${path ""}
+            ${mkKey} > ${key}
+            ${mkCSR} < ${key} | flock $CA_ROOT/lock ${signRequest} > ${crt}
+            ${doInstall} ${key} ${crt} ${ca}
+          '';
+        };
+      in
+      "${app}/bin/certificate-${name}-mkCertificate";
+  };
+};
diff --git a/nixos/modules/security/certificates/pkgs/CSR.cnf.nix b/nixos/modules/security/certificates/pkgs/CSR.cnf.nix
new file mode 100644
index 000000000000..f6bba6b4ba09
--- /dev/null
+++ b/nixos/modules/security/certificates/pkgs/CSR.cnf.nix
@@ -0,0 +1,48 @@
+{
+  writeText,
+  lib,
+  specification
+}:
+let
+  inherit (lib) 
+    concatMapAttrs
+    mapAttrs
+    mkMerge
+    isAttrs
+    isStringLike;
+  ini = mkMerge [
+    {
+      req = {
+        prompt = "no";
+        distinguished_name = "req_distinguishedName";
+        req_extensions = "req_extensions";
+      };
+
+      # Distinguished Name (Subject)
+      req_distinguishedName = specification.subject;
+
+      # Extensions
+      req_extensions = mapAttrs
+        (n: v:
+          if isStringLike v then (toString v)
+          else if isAttrs v && (v ? _value) then
+            (
+              if v.critical or true
+              then "critical, ${v._value}"
+              else v._value
+            )
+          else abort "Cannot convert extension ${n} to string")
+        specification.extensions;
+    }
+    # Collect extra sections from extensions
+    (concatMapAttrs
+      (_: v:
+        if isAttrs v
+        then v._extraSections or { }
+        else { })
+      specification.extensions)
+  ];
+in
+  writeText 
+    "certificate-${specification.name}.csr.cnf"
+    ((import ../lib.nix) { inherit lib; } ini)
\ No newline at end of file
diff --git a/nixos/modules/security/certificates/pkgs/CSR.generate.nix b/nixos/modules/security/certificates/pkgs/CSR.generate.nix
new file mode 100644
index 000000000000..c2c54d133040
--- /dev/null
+++ b/nixos/modules/security/certificates/pkgs/CSR.generate.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  writeShellApplication,
+  openssl,
+  specification,
+  privateKeyPath,
+  opensslConfig
+}:
+let
+  args = {
+    config = opensslConfig;
+    outform = "PEM";
+    batch = true;
+    new = true;
+    key = privateKeyPath;
+  };
+  _args = lib.cli.toGNUCommandLineShell {
+    mkOptionName = k: "-${k}";
+  } args;
+in
+  writeShellApplication {
+    name = "certificate-${specification.name}-csr";
+    runtimeInputs = [
+      openssl
+    ];
+    text = ''
+      openssl req ${_args}
+    '';
+  }
\ No newline at end of file
diff --git a/nixos/modules/security/certificates/specification/default.nix b/nixos/modules/security/certificates/specification/default.nix
index 89ae4597a97f..bbcafb8b4aee 100644
--- a/nixos/modules/security/certificates/specification/default.nix
+++ b/nixos/modules/security/certificates/specification/default.nix
@@ -1,9 +1,8 @@
 { lib
+, defaultAuthority
 , config
 , pkgs
 , name
-, authorities
-, defaultAuthority
 , ...
 }:
 let
@@ -19,7 +18,6 @@ let
     mkOption
     types
     ;
-  lib-cert = import ../lib.nix { inherit lib; };
 in
 {
   imports = [
@@ -28,6 +26,7 @@ in
   ];
 
   options = {
+    inherit name;
     service = mkOption {
       type = types.str;
       description = ''
@@ -90,30 +89,21 @@ in
       };
 
     authority = mkOption {
-      type = types.attrTag authorities;
+      type = types.attrTag { };
       description = ''
         Authority used to provide the certificate.
       '';
+      default = {
+        "${defaultAuthority}" = { };
+      };
       defaultText = lib.literalExpression "config.security.certificates.defaultAuthority";
-      default = defaultAuthority;
     };
     output = mkOption {
       type = types.submodule {
         options = {
           openssl = {
             config = mkOption {
-              type = with types; attrsOf (
-                attrsOf (oneOf [
-                  bool
-                  number
-                  str
-                  (listOf (oneOf [
-                    bool
-                    number
-                    str
-                  ]))
-                ])
-              );
+              type = lib.cert.openssl.config.type;
               description = ''
                 The resultant CSR structures as a OpenSSL config file. suitable for
                 passing to `openssl req`.
@@ -172,6 +162,19 @@ in
                 copies those file to their destinations ensuring correct permissions.
               '';
             };
+
+            mkCertificate = mkOption {
+              type = types.pathInStore;
+              description = ''
+                A runnable that will generate and sign (by the appropriate authority)
+                the certificate then install the files as needed.
+                This option should be set by the specified authority module.
+                ::: {.note}
+                The script will be executed within it's own private temporary
+                directory. Any files left in that directory will NOT be persisted
+                :::
+              '';
+            };
           };
         };
       };
@@ -186,7 +189,7 @@ in
   config =
     let
       out = config.output;
-      openssl = cmd: args: "${pkgs.openssl}/bin/${lib-cert.openssl.toShell cmd args}";
+      openssl = cmd: args: "${pkgs.openssl}/bin/${lib.cert.openssl.toShell cmd args}";
       mkCertScript = subName: runtimeInputs: text:
         let
           fullName = "certificate-${name}-${subName}";
@@ -198,7 +201,6 @@ in
         "${app}/bin/${fullName}";
     in
     {
-      _module.args = { inherit lib-cert; };
       output = {
         openssl = {
           config = mkMerge [
@@ -235,7 +237,7 @@ in
           ];
 
           configFile = pkgs.writeText "certificate-${name}-openssl.cnf" (
-            lib-cert.openssl.toConfigFile { } out.openssl.config
+            lib.cert.openssl.config.generate out.openssl.config
           );
         };
         scripts = {
diff --git a/nixos/tests/certificates/default.nix b/nixos/tests/certificates/default.nix
index 9907e01fc840..e8f3f8fcd592 100644
--- a/nixos/tests/certificates/default.nix
+++ b/nixos/tests/certificates/default.nix
@@ -72,9 +72,8 @@ in
               CN = "Test Root CA";
             };
           };
-          defaultAuthority.local = {
-            root = "testRoot";
-          };
+          defaultAuthority = "local";
+          specifications.testCert.authority.local.root = "testRoot";
         };
       };
   };
@@ -90,7 +89,7 @@ in
           authorities.vault = {
             server.enable = true;
           };
-          defaultAuthority.vault = config.security.certificates.authorities.vault.settings;
+          defaultAuthority = "vault";
         };
       };
   };

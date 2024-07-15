From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] nixos/security: add certificates module
Date: Mon, 15 Jul 2024 22:26:44 +0000
Message-ID: <327498.patch.d8e8648aca24@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/d8e8648aca2486fed28a4bb465d60976d9e912be
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module provides a framework for generating certificates from
provided "specifications" using one or more "authorities". The
specifications are defined in `security.certificates.specifications`
while authorities are defined in `security.certificates.authorities`.

Specifications, in addition to mostly self explanatory options, have a
`authority` option to allow overriding the default authority. It is
defined as a `attrTag` where the tag/name indicates the authority to be
used and the value is a option defined by the selected authority (the
option may itself be a submodule of other options).

Authorities are able to define whatever global options they may require
within `security.certificates.authorities.<authority>`. They MUST also
provide a `settings` option, it's type is irreleveant so long as it does
exist. The `settings` option will become the certificate specific
options under `security.certificates.specifications.<cert-spec>. \
authority.<authority>`.

A default authority and settings are defined under
`security.certificates.defaultAuthority` following the same principles
as `specifications.authority.<...>.settings`.

Signed-off-by: Michael 'ASAP' Weinrich <michael@a5ap.net>
---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/security/certificates/default.nix | 243 ++++++++++++++++++
 nixos/modules/security/certificates/local.nix | 215 ++++++++++++++++
 .../security/certificates/vault/default.nix   | 162 ++++++++++++
 .../security/certificates/vault/server.nix    | 100 +++++++
 nixos/tests/certificates/default.nix          |  83 ++++++
 6 files changed, 804 insertions(+)
 create mode 100644 nixos/modules/security/certificates/default.nix
 create mode 100644 nixos/modules/security/certificates/local.nix
 create mode 100644 nixos/modules/security/certificates/vault/default.nix
 create mode 100644 nixos/modules/security/certificates/vault/server.nix
 create mode 100644 nixos/tests/certificates/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 31e592d5d9fe..1d8e69861768 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -333,6 +333,7 @@
   ./security/audit.nix
   ./security/auditd.nix
   ./security/ca.nix
+  ./security/certificates
   ./security/chromium-suid-sandbox.nix
   ./security/dhparams.nix
   ./security/doas.nix
diff --git a/nixos/modules/security/certificates/default.nix b/nixos/modules/security/certificates/default.nix
new file mode 100644
index 000000000000..1e6fcc8fa6d6
--- /dev/null
+++ b/nixos/modules/security/certificates/default.nix
@@ -0,0 +1,243 @@
+# TODO: Make a utility library of common functions that authorities will want.
+{ lib, config, options, ... }:
+let
+  inherit (lib)
+    evalModules
+    mapAttrs
+    mapAttrsToList
+    mkOption
+    types;
+  # TODO: option names could probably be changed
+  top = options.security.certificates;
+  modules = with types; rec {
+    # Module of options for generated certificate files
+    file = {
+      options = {
+        path = mkOption {
+          type = path;
+          description = "The path to create the file at.";
+          example = "/var/lib/myservice/cert.pem";
+        };
+        owner = mkOption {
+          type = str;
+          description = "Owner of the created file";
+          default = "root";
+        };
+        group = mkOption {
+          type = str;
+          description = "Group of the created file";
+          default = "root";
+        };
+        mode = mkOption {
+          type = str;
+          description = "Octal permissions for the created file";
+          default = "0400";
+          example = "0440";
+        };
+      };
+    };
+    # Options for generated certificate
+    request = {
+      options = {
+        CN = mkOption {
+          type = str;
+          description = "Certificate Common Name";
+          example = "host.network.example";
+        };
+        hosts = mkOption {
+          description = ''
+            Subject Alternate Names for the certificate, can be provided as either
+            a list of host names or specified by type.
+          '';
+          type = coercedTo
+            (listOf str)
+            (hosts: { dns = hosts; })
+            (submodule {
+              options = {
+                dns = mkOption {
+                  type = listOf str;
+                  description =
+                    "DNS SANs.";
+                  default = [ ];
+                };
+                ip = mkOption {
+                  type = listOf str;
+                  description =
+                    "IP SANs.";
+                  default = [ ];
+                };
+              };
+            });
+          default = { };
+        };
+        key = {
+          algo = mkOption {
+            type = enum [ "rsa" "ecdsa" ];
+            description = "Key algorithim used to generate private key.";
+            defaultText = "Provider dependent";
+          };
+          size = mkOption {
+            type = ints.positive;
+            description = "Key length in bits";
+            defaultText = "Provider dependent";
+          };
+        };
+        names = mkOption {
+          type = attrsOf str;
+          description = "Additional X.509 Subject fields.";
+          example = ''
+            {
+              O = "Example Ltd";
+              C = "My Country";
+              S = "My State or Province";
+            }
+          '';
+          default = { };
+        };
+      };
+    };
+    # collect all the authorities defined under 
+    # `security.certificates.authorities` and map to their settings
+    authorities = lib.pipe
+      (evalModules {
+        modules = top.authorities.type.getSubModules;
+      }).options
+      [
+        (lib.filterAttrs (name: _: name != "_module"))
+        (mapAttrs (_: value: value.settings or (mkOption { })))
+      ];
+    # top certificate specification option
+    specification = { name, ... }: {
+      options = {
+        service = mkOption {
+          type = str;
+          description = ''
+            The systemd service that will become `active` once the certificate is
+            installed and ready for use.
+            ::: {.note}
+            This option is generally set by the authority and should not be 
+            changed by the user.
+            :::  
+          '';
+          default = "certificate@${name}";
+        };
+
+        request = mkOption {
+          type = submodule request;
+          description = ''
+            Certificate specification.
+            ::: {.note}
+            Not all authorities will support all options.
+            :::
+          '';
+        };
+
+        authority = mkOption {
+          type = attrTag authorities;
+          description = ''
+            Authority used to provide the certificate.
+          '';
+          default = config.security.certificates.defaultAuthority;
+        };
+
+        certificate = mkOption {
+          type = submodule file;
+          description = ''
+            File to place the public certificate at.
+          '';
+        };
+
+        private_key = mkOption {
+          type = submodule file;
+          description = ''
+            File to place the private key at.
+          '';
+        };
+
+        ca = mkOption {
+          type = nullOr (submodule file);
+          description = ''
+            File to place the issuers public certificate at at.
+          '';
+          default = null;
+        };
+      };
+    };
+  };
+in
+{
+  options.security.certificates =
+    with types;
+    {
+      specifications = mkOption {
+        description = ''
+          Certificate specifications, certificates defined within here will be 
+          generated and installed on the host at run time.
+        '';
+        type = attrsOf (submodule modules.specification);
+        default = [ ];
+      };
+
+      # For authority collection to work and delegating certificate & authority
+      # specific settings the authorities option must be comprised of submodules
+      # those submodules must contain a settings option, the type of the settings
+      # option can be whatever the author wishes as long as it exists.
+      # TODO: There's probably a better way to do this but I haven't figured 
+      # it out yet.
+      authorities = mkOption {
+        type = submodule { };
+        description = ''
+          Authority modules for use in certificate specifications.
+          :::{.warn}
+          Authorities defined under this must implement a `settings` option,
+          it can be of any type but it must exist.
+          :::
+        '';
+        default = { };
+      };
+
+      # TODO: Is this a good way to do this? Is a enum str (attrNames authorities)
+      # a better way to do this?
+      defaultAuthority = mkOption {
+        type = attrTag modules.authorities;
+        description = ''
+          Default certificate authority to use
+        '';
+        readOnly = true;
+      };
+    };
+  imports = [
+    ./local.nix
+    ./vault
+  ];
+  config =
+    let
+      cfg = config.security.certificates;
+    in
+    {
+      assertions = (
+        mapAttrsToList
+          (name: settings: {
+            assertion = (settings._type or null) == "option";
+            message = ''
+              security.certificate.authorities.${name}.settings must be declared as
+              a option
+            '';
+          })
+          modules.authorities
+      );
+
+      systemd.targets = {
+        certificates = {
+          wants = mapAttrsToList
+            (_: cert: "${cert.service}.service")
+            cfg.specifications;
+          wantedBy = [ "multi-user.target" ];
+        };
+      };
+    };
+
+  meta = {
+    maintainers = lib.maintainers.MadnessASAP;
+  };
+}
diff --git a/nixos/modules/security/certificates/local.nix b/nixos/modules/security/certificates/local.nix
new file mode 100644
index 000000000000..3937de4e213c
--- /dev/null
+++ b/nixos/modules/security/certificates/local.nix
@@ -0,0 +1,215 @@
+{ lib, config, pkgs, ... }:
+let
+  inherit (pkgs)
+    writeText;
+  inherit (lib)
+    concatStringsSep
+    escapeShellArg
+    filterAttrs
+    mapAttrs
+    mapAttrsToList
+    mkAfter
+    mkMerge
+    mkOption
+    optional
+    pipe
+    types;
+  cfg = config.security.certificates.authorities.local;
+  modules = with types; {
+    root.options = {
+      CN = mkOption {
+        type = str;
+        description = "Common Name";
+      };
+    };
+    settings.options = {
+      root = mkOption {
+        type = str;
+        description = "Root certificate to use.";
+        default = "default";
+      };
+    };
+  };
+in
+{
+  options = {
+    security.certificates.authorities.local = with types; {
+      roots = mkOption {
+        type = attrsOf (submodule modules.root);
+        default = { default = { CN = "Self Signed CA"; }; };
+      };
+      settings = mkOption {
+        type = submodule modules.settings;
+        default = { };
+      };
+    };
+  };
+  # TODO: Certificate renewal
+  config =
+    let
+      # Self-signed root CA script, manually generated using OpenSSL to support
+      # user-defined CN and potentially other features
+      opensslCfg = writeText
+        "cert-local-config"
+        (lib.generators.toINI { } (
+          {
+            ca.default_ca = cfg.settings.root;
+            req.x509_extensions = "v3_ca";
+            policy_default = {
+              commonName = "supplied";
+              countryName = "optional";
+              stateOrProvinceName = "optional";
+              organizationName = "optional";
+              organizationalUnitName = "optional";
+              emailAddress = "optional";
+            };
+            v3_ca = {
+              subjectKeyIdentifier = "hash";
+              authorityKeyIdentifier = "keyid:always,issuer";
+              basicConstraints = "critical, CA:true";
+              keyUsage = "critical, digitalSignature, cRLSign, keyCertSign";
+            };
+          } // (mapAttrs
+            (name: root:
+              let
+                dir = "$ENV::STATE_DIRECTORY/${name}";
+              in
+              {
+                certificate = "${dir}/ca.cert.pem";
+                private_key = "${dir}/ca.key.pem";
+                database = "${dir}/index.txt";
+                serial = "${dir}/serial";
+                new_certs_dir = "${dir}";
+                policy = "policy_default";
+                default_md = "sha256";
+
+                default_days = 365;
+                copy_extensions = "copy";
+              })
+            cfg.roots
+          )
+        ));
+      # Helper to create an appropriate install line
+      install =
+        src:
+        { path
+        , owner ? "$(id -u)"
+        , group ? "$(id -g)"
+        , mode ? "0600"
+        }:
+        "${pkgs.coreutils}/bin/install"
+        + " -Dv -o ${owner} -g ${group} -m ${mode}"
+        + " ${escapeShellArg src} ${escapeShellArg path}";
+      # Generate install lines for all needed files
+      installs =
+        { certificate
+        , private_key
+        , ca
+        , request
+        , authority
+        , ...
+        }:
+        let
+          inherit (authority.local) root;
+          inherit (request) CN;
+        in
+        (optional
+          (! isNull certificate)
+          (install "./${CN}/cert.pem" certificate))
+        ++ (optional
+          (! isNull private_key)
+          (install "./${CN}/key.pem" private_key))
+        ++ (optional
+          (! isNull ca)
+          (install "./${root}/ca.cert.pem" ca));
+      # base service config
+      baseService = {
+        wantedBy = [ "multi-user.target" ];
+        path = [ pkgs.openssl ];
+        serviceConfig = rec {
+          User = "cert-local";
+          DynamicUser = true;
+          StateDirectory = User;
+          WorkingDirectory = "%S/${StateDirectory}";
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
+      };
+    in
+    {
+      systemd.services = mkMerge (
+        # Generate all local roots
+        (mapAttrsToList
+          (name: root: {
+            "certificate-local@${name}" = mkMerge [
+              baseService
+              {
+                description = "Generates CA roots for ";
+                script = ''
+                  mkdir -m 0700 -p ./${name}
+                  touch ./${name}/index.txt
+                  echo 00 > ./${name}/serial
+                  openssl req                   \
+                    -config ${opensslCfg}       \
+                    -x509                       \
+                    -nodes                      \
+                    -days 365                   \
+                    -newkey rsa:2048            \
+                    -keyout ${name}/ca.key.pem  \
+                    -out ${name}/ca.cert.pem    \
+                    -subj "/CN=${root.CN}"      \
+                '';
+              }
+            ];
+          })
+          cfg.roots)
+        # Generate requested certificates
+        ++ (pipe config.security.certificates.specifications [
+          # Get only the specifications with local as the authority
+          (filterAttrs (_: spec: spec.authority ? local))
+          # Generate services to create the certificates
+          (mapAttrsToList (
+            name: { authority, request, service, ... }@spec:
+              let
+                inherit (authority.local) root;
+                path = file: escapeShellArg "./${request.CN}/${file}";
+                SAN = concatStringsSep "," (
+                  map (dns: "DNS:" + dns) request.hosts.dns
+                  ++ map (ip: "IP:" + ip) request.hosts.ip
+                );
+              in
+              {
+                "${service}" = mkMerge [
+                  baseService
+                  {
+                    requires = [ "certificate-local@${root}.service" ];
+                    after = [ "certificate-local@${root}.service" ];
+                    script = ''
+                      mkdir -m 0700 -p ${path ""}
+                      openssl req                         \
+                        -config ${opensslCfg}             \
+                        -noenc                            \
+                        -newkey rsa:2048                  \
+                        -keyout ${path "key.pem"}         \
+                        -addext "subjectAltName=${SAN}"   \
+                        -subj "/CN=${request.CN}"         |\
+                      openssl ca                          \
+                        -batch                            \
+                        -config ${opensslCfg}             \
+                        -name ${authority.local.root}  \
+                        -out ${path "cert.pem"}           \
+                        -in -
+                    '';
+                    serviceConfig.ExecStart = mkAfter (map
+                      (line: "+${line}")
+                      (installs spec));
+                  }
+                ];
+              }
+          ))
+        ])
+      );
+    };
+}
+
+
diff --git a/nixos/modules/security/certificates/vault/default.nix b/nixos/modules/security/certificates/vault/default.nix
new file mode 100644
index 000000000000..ec0de01f8cef
--- /dev/null
+++ b/nixos/modules/security/certificates/vault/default.nix
@@ -0,0 +1,162 @@
+{ lib, pkgs, config, ... }:
+let
+  inherit (lib)
+    concatLines
+    concatStringsSep
+    escapeShellArg
+    filterAttrs
+    getAttrs
+    mapAttrs'
+    mapAttrsToList
+    mkOption
+    types;
+  top = config.security.certificates;
+in
+{
+  options = with types; {
+    security.certificates.authorities.vault.settings = mkOption
+      {
+        type = submodule {
+          options = {
+            # TODO: Support more authentication types other then a static token
+            # file
+            token = mkOption {
+              type = path;
+              description = "Token file to authenticate to Vault with";
+            };
+            vault = {
+              protocol = mkOption {
+                type = enum [
+                  "unix"
+                  "http"
+                  "https"
+                ];
+                description = ''
+                  Protocol to use when connecting to Vault.
+                '';
+                default = "http";
+              };
+              address = mkOption {
+                type = str;
+                description = ''
+                  Hostname, IP address, or socket path Vault server is listening
+                  on.
+                '';
+                default = "127.0.0.1";
+              };
+              port = mkOption {
+                type = port;
+                description = ''
+                  Port vault server is listening on, not used when 
+                  protocol = `unix`.
+                '';
+                default = 8200;
+              };
+            };
+            role = mkOption {
+              type = str;
+              description = ''
+                Role to request certificates from
+              '';
+            };
+          };
+        };
+        default = { };
+      };
+  };
+  # TODO: Certificate renewal
+  # TODO: Support more certificate spec options
+  config =
+    let
+      specs = filterAttrs
+        (_: spec: spec.authority ? vault)
+        top.specifications;
+    in
+    {
+      systemd.services = mapAttrs'
+        (name: spec:
+          let
+            inherit (spec.request) CN;
+            authority = spec.authority.vault;
+            commas = concatStringsSep ",";
+            # Helper to create an appropriate install line
+            install =
+              src:
+              { path
+              , owner ? "$(id -u)"
+              , group ? "$(id -g)"
+              , mode ? "0600"
+              }:
+              "install"
+              + " -Dv -o ${owner} -g ${group} -m ${mode}"
+              + " ${escapeShellArg src} ${escapeShellArg path}";
+            token = "$(cat ${authority.token})";
+            # `authority.vault` is a attrTag and *should* only have one child
+            # attr which *should* be convertible to a string
+            addr = with authority.vault;
+              if (protocol == "unix")
+              then
+                (
+                  if (isPath address)
+                  then "--unix-socket ${address} http://unix"
+                  else abort "Vault protocol is unix but address ${address} is not a valid path"
+                )
+              else "${protocol}://${address}:${toString port}";
+            endpoint = "${addr}/v1/pki/issue/${authority.role}";
+            payload = lib.generators.toJSON { } {
+              common_name = CN;
+              alt_names = commas (spec.request.hosts.dns or [ ]);
+              ip_sans = commas (spec.request.hosts.ip or [ ]);
+            };
+            curlFlags = [
+              "--silent"
+              "--show-error"
+              "--header"
+              ("X-Vault-Token:${token}")
+              "--request"
+              "POST"
+              "--data"
+              (escapeShellArg payload)
+            ];
+          in
+          {
+            name = spec.service;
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
+              };
+              script = ''
+                curl ${concatStringsSep " " curlFlags} ${endpoint} > cert.json
+                if jq -e 'has("errors")' < cert.json > /dev/null; then
+                  echo '<3>Certificate request failed with:'
+                  jq -r '.errors | map("<3>  " + .)[]' < cert.json
+                  exit 1
+                fi
+                if jq -e 'has("warnings")' < cert.json > /dev/null; then
+                  echo '<4>Certificate created with warnings:'
+                  jq -r '.warnings | map("<4>  " + .)[]' < cert.json
+                fi
+                jq -r .data.certificate < cert.json > certificate.pem
+                jq -r .data.private_key < cert.json > private_key.pem
+                jq -r .data.issuing_ca < cert.json > ca.pem
+              '' + concatLines (
+                mapAttrsToList (name: file: install "${name}.pem" file)
+                  (getAttrs [ "certificate" "private_key" "ca" ] spec)
+              );
+            };
+          }
+        )
+        specs;
+    };
+  imports = [
+    ./server.nix
+  ];
+}
diff --git a/nixos/modules/security/certificates/vault/server.nix b/nixos/modules/security/certificates/vault/server.nix
new file mode 100644
index 000000000000..802cc03667ab
--- /dev/null
+++ b/nixos/modules/security/certificates/vault/server.nix
@@ -0,0 +1,100 @@
+{ lib, pkgs, config, ... }:
+let
+  inherit (lib)
+    filterAttrs
+    hasSuffix
+    mapAttrsToList
+    mkIf
+    mkMerge
+    mkOption
+    pipe
+    types;
+  top = config.security.certificates;
+  cfg = top.authorities.vault;
+  addr = "http://127.0.0.1:8200";
+  token = "/var/lib/vault/.vault-token";
+  role = "test";
+in
+{
+  options.security.certificates.authorities.vault.server = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Vault in-memory dev server
+        ::: {.warn}
+        Intended only for testing/development, do not use in a production environment.
+        :::
+      '';
+    };
+  };
+
+  config = mkMerge [
+    (mkIf (cfg.server.enable) {
+      # Enable the Vault server in dev mode
+      services.vault = {
+        enable = true;
+        dev = true;
+      };
+      # Configure the vault server with a basic PKI
+      systemd.services = {
+        # TODO: Send a PR to nixpkgs about this
+        vault.serviceConfig.Type = "notify";
+
+        "certificate-vault" = rec {
+          wantedBy = [ "multi-user.target" ];
+          requiredBy = pipe top.specifications [
+            (filterAttrs (_: spec: spec.authority ? vault))
+            (filterAttrs (_: spec: spec.authority.vault.role == role))
+            (mapAttrsToList (_: cert: "${cert.service}.service"))
+          ];
+          requires = [ "vault.service" ];
+          after = [ "vault.service" ];
+          before = requiredBy;
+
+          path = with pkgs; [
+            getent
+            vault
+          ];
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+          };
+          environment = {
+            VAULT_ADDR = addr;
+          };
+          script = ''
+            echo Configuring Vault PKI Server
+            export VAULT_TOKEN=$(cat ${token})
+            pki_init() {
+              vault secrets enable pki  
+              vault secrets tune -max-lease-ttl=365d pki
+              vault write pki/root/generate/internal          \
+                common_name=localhost                         \
+                ttl=30d
+              vault write pki/config/urls                     \
+                issuing_certificates="${addr}/v1/pki/ca"      \
+                crl_distribution_points="${addr}/v1/pki/crl"
+              vault write pki/roles/${role}                   \
+                allowed_domains=test                          \
+                allow_subdomains=true                         \
+                max_ttl=7d                                    
+            }
+            log() {
+              local level=$1
+              while read -r line; do echo "<$level>$line"; done
+            }
+            pki_init > >(log 7) 2> >(log 4 >&2)
+          '';
+        };
+      };
+      # Set the vault authorities defaults for the local dev server
+    })
+    # Split this part out to prevent an inf-rec
+    {
+      security.certificates.authorities.vault.settings = mkIf (cfg.server.enable) {
+        inherit token role;
+      };
+    }
+  ];
+}
diff --git a/nixos/tests/certificates/default.nix b/nixos/tests/certificates/default.nix
new file mode 100644
index 000000000000..f740fac27edf
--- /dev/null
+++ b/nixos/tests/certificates/default.nix
@@ -0,0 +1,83 @@
+{ runTest }:
+let
+  testCert = {
+    request = {
+      CN = "client.test";
+      hosts = [ "www.client.test" ];
+    };
+    certificate = {
+      path = "/run/cert.pem";
+    };
+    private_key = {
+      path = "/run/key.pem";
+    };
+    ca = {
+      path = "/run/ca.pem";
+    };
+  };
+  defaults = { pkgs, ... }: {
+    security.certificates.specifications = { inherit testCert; };
+    environment.systemPackages = with pkgs; [
+      openssl
+      jq
+      jc
+    ];
+  };
+  # TODO: Make a more comprehensive test, file permissions, key type, etc? 
+  testScript =
+    with testCert;
+    ''
+      start_all()
+      machine.wait_for_unit("certificate@testCert.service")
+        
+      # Check correct files were created
+      machine.succeed("test -e ${ca.path}")
+      machine.succeed("test -e ${certificate.path}")
+      machine.succeed("test -e ${private_key.path}")
+
+      # Check certificate is valid
+      machine.succeed("openssl verify -verbose -x509_strict -CAfile ${ca.path} ${certificate.path}")
+
+      # Export Certificate to JSON
+      machine.succeed("jc --x509-cert < ${certificate.path} > /tmp/cert.json")
+
+      # Check Common Name
+      machine.succeed(
+        """
+          jq -e '.[].tbs_certificate.subject.common_name == "${request.CN}"' < /tmp/cert.json
+        """
+      )
+    '';
+
+in
+# TODO: Make a better certificate testing framework for multiple authorities to hook into
+{
+  local = runTest {
+    inherit testScript defaults;
+    name = "certificates-local";
+    nodes.machine = { pkgs, ... }: {
+      security.certificates = {
+        authorities.local = {
+          roots.testRoot = { CN = "Test Root CA"; };
+        };
+        defaultAuthority.local = {
+          root = "testRoot";
+        };
+      };
+    };
+  };
+  vault = runTest {
+    inherit testScript defaults;
+    name = "certificate-vault";
+    node.pkgsReadOnly = false;
+    nodes.machine = { pkgs, config, lib, ... }: {
+      nixpkgs.config.allowUnfree = true;
+      security.certificates = {
+        authorities.vault = {
+          server.enable = true;
+        };
+        defaultAuthority.vault = config.security.certificates.authorities.vault.settings;
+      };
+    };
+  };
+}

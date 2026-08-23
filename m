From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/headplane: dissolve redundant submodules
Date: Sun, 23 Aug 2026 22:29:47 +0000
Message-ID: <555876.patch.67236d8e9729@nixpkgs.nixlore.dev>
In-Reply-To: <555876@nixpkgs.nixlore.dev>
References: <555876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555876/commits/67236d8e9729b65017e61d4699b06000085a4e89
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi agent, deepseek-v4.1-flash-1017
---
 .../modules/services/networking/headplane.nix | 576 +++++++++---------
 1 file changed, 276 insertions(+), 300 deletions(-)

diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
index e59e3fe8d6af..90d54244b410 100644
--- a/nixos/modules/services/networking/headplane.nix
+++ b/nixos/modules/services/networking/headplane.nix
@@ -49,331 +49,307 @@ in
       type = types.submodule {
         freeformType = settingsFormat.type;
         options = {
-          server = mkOption {
-            type = types.submodule {
-              freeformType = settingsFormat.type;
-              options = {
-                host = mkOption {
-                  type = types.str;
-                  default = "127.0.0.1";
-                  description = "The host address to bind to.";
-                  example = "0.0.0.0";
-                };
+          # Server configuration for Headplane web application.
+          server = {
+            host = mkOption {
+              type = types.str;
+              default = "127.0.0.1";
+              description = "The host address to bind to.";
+              example = "0.0.0.0";
+            };
 
-                port = mkOption {
-                  type = types.port;
-                  default = 3000;
-                  description = "The port to listen on.";
-                };
+            port = mkOption {
+              type = types.port;
+              default = 3000;
+              description = "The port to listen on.";
+            };
 
-                base_url = mkOption {
-                  type = types.nullOr types.str;
-                  default = null;
-                  description = ''
-                    The base URL for Headplane. Used for OIDC redirect callback URL
-                    detection. Should not include the dashboard prefix (/admin).
-                  '';
-                  example = "https://headplane.example.com";
-                };
+            base_url = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = ''
+                The base URL for Headplane. Used for OIDC redirect callback URL
+                detection. Should not include the dashboard prefix (/admin).
+              '';
+              example = "https://headplane.example.com";
+            };
 
-                cookie_secret_path = mkOption {
-                  type = types.nullOr types.path;
-                  default = null;
-                  description = ''
-                    Path to a file containing the cookie secret.
-                    The secret must be exactly 32 characters long.
-                  '';
-                  example = lib.literalExpression "config.sops.secrets.headplane_cookie.path";
-                };
+            cookie_secret_path = mkOption {
+              type = types.nullOr types.path;
+              default = null;
+              description = ''
+                Path to a file containing the cookie secret.
+                The secret must be exactly 32 characters long.
+              '';
+              example = lib.literalExpression "config.sops.secrets.headplane_cookie.path";
+            };
 
-                cookie_secure = mkOption {
-                  type = types.bool;
-                  default = true;
-                  description = ''
-                    Should the cookies only work over HTTPS?
-                    Set to false if running via HTTP without a proxy.
-                    Recommended to be true in production.
-                  '';
-                };
+            cookie_secure = mkOption {
+              type = types.bool;
+              default = true;
+              description = ''
+                Should the cookies only work over HTTPS?
+                Set to false if running via HTTP without a proxy.
+                Recommended to be true in production.
+              '';
+            };
 
-                cookie_max_age = mkOption {
-                  type = types.ints.positive;
-                  default = 86400;
-                  description = "The maximum age of the session cookie in seconds.";
-                };
+            cookie_max_age = mkOption {
+              type = types.ints.positive;
+              default = 86400;
+              description = "The maximum age of the session cookie in seconds.";
+            };
 
-                cookie_domain = mkOption {
-                  type = types.nullOr types.str;
-                  default = null;
-                  description = ''
-                    Restrict the cookie to a specific domain.
-                    This may not work as expected if not using a reverse proxy.
-                  '';
-                  example = "example.com";
-                };
+            cookie_domain = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = ''
+                Restrict the cookie to a specific domain.
+                This may not work as expected if not using a reverse proxy.
+              '';
+              example = "example.com";
+            };
 
-                data_path = mkOption {
-                  type = types.path;
-                  default = "/var/lib/headplane";
-                  description = ''
-                    The path to persist Headplane specific data.
-                    All data going forward is stored in this directory, including the internal database and any cache related files.
-                  '';
-                  example = "/var/lib/headplane";
-                };
+            data_path = mkOption {
+              type = types.path;
+              default = "/var/lib/headplane";
+              description = ''
+                The path to persist Headplane specific data.
+                All data going forward is stored in this directory, including the internal database and any cache related files.
+              '';
+              example = "/var/lib/headplane";
+            };
 
-                proxy_auth = mkOption {
-                  type = types.nullOr (
-                    types.submodule {
-                      options = {
-                        enabled = mkEnableOption ''
-                          delegating Headplane authentication to a trusted reverse proxy
-                          instead of logging in through Headplane directly. Identity
-                          headers are only trusted on requests whose client IP matches
-                          `allowed_cidrs`; all Headscale API calls then use
-                          `headscale.api_key_path`
-                        '';
-
-                        allowed_cidrs = mkOption {
-                          type = types.listOf types.str;
-                          default = [
-                            "127.0.0.1/32"
-                            "::1/128"
-                          ];
-                          description = ''
-                            Client CIDRs allowed to authenticate via the configured proxy
-                            headers.
-                          '';
-                          example = [ "10.0.0.0/8" ];
-                        };
-
-                        trusted_proxy_cidrs = mkOption {
-                          type = types.listOf types.str;
-                          default = [
-                            "127.0.0.1/32"
-                            "::1/128"
-                          ];
-                          description = ''
-                            Direct proxy CIDRs trusted to supply `ip_header`.
-                          '';
-                          example = [ "127.0.0.1/32" ];
-                        };
-
-                        ip_header = mkOption {
-                          type = types.nullOr types.str;
-                          default = null;
-                          description = ''
-                            Header containing the original client IP, such as
-                            `X-Forwarded-For` or `X-Real-IP`. Only read when the direct
-                            socket peer matches `trusted_proxy_cidrs`.
-                          '';
-                          example = "X-Forwarded-For";
-                        };
-
-                        user_header = mkOption {
-                          type = types.str;
-                          default = "Remote-User";
-                          description = ''
-                            Header containing the stable authenticated user identity.
-                          '';
-                          example = "Remote-User";
-                        };
-
-                        email_header = mkOption {
-                          type = types.nullOr types.str;
-                          default = null;
-                          description = "Optional header containing the authenticated user's email address.";
-                          example = "Remote-Email";
-                        };
-
-                        name_header = mkOption {
-                          type = types.nullOr types.str;
-                          default = null;
-                          description = "Optional header containing the authenticated user's display name.";
-                          example = "Remote-Name";
-                        };
-
-                        picture_header = mkOption {
-                          type = types.nullOr types.str;
-                          default = null;
-                          description = "Optional header containing the authenticated user's profile picture URL.";
-                          example = "Remote-Picture";
-                        };
-                      };
-                    }
-                  );
-                  default = null;
-                  description = ''
-                    Delegate Headplane authentication to a trusted reverse proxy. See the
-                    upstream [Proxy Authentication docs](https://github.com/tale/headplane/blob/main/docs/features/proxy-auth.md).
-                  '';
-                };
+            proxy_auth = mkOption {
+              type = types.nullOr (
+                types.submodule {
+                  options = {
+                    enabled = mkEnableOption ''
+                      delegating Headplane authentication to a trusted reverse proxy
+                      instead of logging in through Headplane directly. Identity
+                      headers are only trusted on requests whose client IP matches
+                      `allowed_cidrs`; all Headscale API calls then use
+                      `headscale.api_key_path`
+                    '';
 
-              };
+                    allowed_cidrs = mkOption {
+                      type = types.listOf types.str;
+                      default = [
+                        "127.0.0.1/32"
+                        "::1/128"
+                      ];
+                      description = ''
+                        Client CIDRs allowed to authenticate via the configured proxy
+                        headers.
+                      '';
+                      example = [ "10.0.0.0/8" ];
+                    };
+
+                    trusted_proxy_cidrs = mkOption {
+                      type = types.listOf types.str;
+                      default = [
+                        "127.0.0.1/32"
+                        "::1/128"
+                      ];
+                      description = ''
+                        Direct proxy CIDRs trusted to supply `ip_header`.
+                      '';
+                      example = [ "127.0.0.1/32" ];
+                    };
+
+                    ip_header = mkOption {
+                      type = types.nullOr types.str;
+                      default = null;
+                      description = ''
+                        Header containing the original client IP, such as
+                        `X-Forwarded-For` or `X-Real-IP`. Only read when the direct
+                        socket peer matches `trusted_proxy_cidrs`.
+                      '';
+                      example = "X-Forwarded-For";
+                    };
+
+                    user_header = mkOption {
+                      type = types.str;
+                      default = "Remote-User";
+                      description = ''
+                        Header containing the stable authenticated user identity.
+                      '';
+                      example = "Remote-User";
+                    };
+
+                    email_header = mkOption {
+                      type = types.nullOr types.str;
+                      default = null;
+                      description = "Optional header containing the authenticated user's email address.";
+                      example = "Remote-Email";
+                    };
+
+                    name_header = mkOption {
+                      type = types.nullOr types.str;
+                      default = null;
+                      description = "Optional header containing the authenticated user's display name.";
+                      example = "Remote-Name";
+                    };
+
+                    picture_header = mkOption {
+                      type = types.nullOr types.str;
+                      default = null;
+                      description = "Optional header containing the authenticated user's profile picture URL.";
+                      example = "Remote-Picture";
+                    };
+                  };
+                }
+              );
+              default = null;
+              description = ''
+                Delegate Headplane authentication to a trusted reverse proxy. See the
+                upstream [Proxy Authentication docs](https://github.com/tale/headplane/blob/main/docs/features/proxy-auth.md).
+              '';
             };
-            default = { };
-            description = "Server configuration for Headplane web application.";
           };
 
-          headscale = mkOption {
-            type = types.submodule {
-              freeformType = settingsFormat.type;
-              options = {
-                api_key_path = mkOption {
-                  type = types.nullOr types.path;
-                  default = null;
-                  description = ''
-                    Path to a file containing a Headscale API key.
-                    This is required for OIDC authentication aswell for the Headplane agent.
-                  '';
-                  example = lib.literalExpression "config.sops.secrets.headplane_pre_authkey.path";
-                };
-
-                url = mkOption {
-                  type = types.str;
-                  default = "http://127.0.0.1:${toString config.services.headscale.port}";
-                  defaultText = lib.literalExpression "http://127.0.0.1:\${toString config.services.headscale.port}";
-                  description = ''
-                    The URL to your Headscale instance.
-                    All API requests are routed through this URL.
-                    THIS IS NOT the gRPC endpoint, but the HTTP endpoint.
-                    IMPORTANT: If you are using TLS this MUST be set to `https://`.
-                  '';
-                  example = "https://headscale.example.com";
-                };
+          # Headscale specific settings for Headplane integration.
+          headscale = {
+            api_key_path = mkOption {
+              type = types.nullOr types.path;
+              default = null;
+              description = ''
+                Path to a file containing a Headscale API key.
+                This is required for OIDC authentication aswell for the Headplane agent.
+              '';
+              example = lib.literalExpression "config.sops.secrets.headplane_pre_authkey.path";
+            };
 
-                tls_cert_path = mkOption {
-                  type = types.nullOr types.path;
-                  default = null;
-                  description = ''
-                    Path to a file containing the TLS certificate.
-                  '';
-                  example = lib.literalExpression "config.sops.secrets.tls_cert.path";
-                };
+            url = mkOption {
+              type = types.str;
+              default = "http://127.0.0.1:${toString config.services.headscale.port}";
+              defaultText = lib.literalExpression "http://127.0.0.1:\${toString config.services.headscale.port}";
+              description = ''
+                The URL to your Headscale instance.
+                All API requests are routed through this URL.
+                THIS IS NOT the gRPC endpoint, but the HTTP endpoint.
+                IMPORTANT: If you are using TLS this MUST be set to `https://`.
+              '';
+              example = "https://headscale.example.com";
+            };
 
-                public_url = mkOption {
-                  type = types.nullOr types.str;
-                  default = config.services.headscale.settings.server_url;
-                  defaultText = lib.literalExpression "config.services.headscale.settings.server_url";
-                  description = "Public URL if different. This affects certain parts of the web UI.";
-                  example = "https://headscale.example.com";
-                };
+            tls_cert_path = mkOption {
+              type = types.nullOr types.path;
+              default = null;
+              description = ''
+                Path to a file containing the TLS certificate.
+              '';
+              example = lib.literalExpression "config.sops.secrets.tls_cert.path";
+            };
 
-                config_path = mkOption {
-                  type = types.nullOr types.path;
-                  default = "${config.services.headscale.configFile}";
-                  defaultText = lib.literalExpression "config.services.headscale.configFile";
-                  description = ''
-                    Path to the Headscale configuration file.
-                    This is optional, but HIGHLY recommended for the best experience.
-                    If this is read only, Headplane will show your configuration settings
-                    in the Web UI, but they cannot be changed.
-                  '';
-                  example = "/etc/headscale/config.yaml";
-                };
+            public_url = mkOption {
+              type = types.nullOr types.str;
+              default = config.services.headscale.settings.server_url;
+              defaultText = lib.literalExpression "config.services.headscale.settings.server_url";
+              description = "Public URL if different. This affects certain parts of the web UI.";
+              example = "https://headscale.example.com";
+            };
 
-                config_strict = mkEnableOption ''
-                  Headplane internally validates the Headscale configuration
-                  to ensure that it changes the configuration in a safe way.
-                  Disabled by default because it clashes with how the Headplane works in NixOS.
-                '';
+            config_path = mkOption {
+              type = types.nullOr types.path;
+              default = "${config.services.headscale.configFile}";
+              defaultText = lib.literalExpression "config.services.headscale.configFile";
+              description = ''
+                Path to the Headscale configuration file.
+                This is optional, but HIGHLY recommended for the best experience.
+                If this is read only, Headplane will show your configuration settings
+                in the Web UI, but they cannot be changed.
+              '';
+              example = "/etc/headscale/config.yaml";
+            };
 
-                dns_records_path = mkOption {
-                  type = types.nullOr types.path;
-                  default = null;
-                  description = ''
-                    If you are using `dns.extra_records_path` in your Headscale configuration, you need to set this to the path for Headplane to be able to read the DNS records.
-                    Ensure that the file is both readable and writable by the Headplane process.
-                    When using this, Headplane will no longer need to automatically restart Headscale for DNS record changes.
-                  '';
-                  example = "/var/lib/headplane/extra_records.json";
-                };
-              };
+            config_strict = mkEnableOption ''
+              Headplane internally validates the Headscale configuration
+              to ensure that it changes the configuration in a safe way.
+              Disabled by default because it clashes with how the Headplane works in NixOS.
+            '';
+
+            dns_records_path = mkOption {
+              type = types.nullOr types.path;
+              default = null;
+              description = ''
+                If you are using `dns.extra_records_path` in your Headscale configuration, you need to set this to the path for Headplane to be able to read the DNS records.
+                Ensure that the file is both readable and writable by the Headplane process.
+                When using this, Headplane will no longer need to automatically restart Headscale for DNS record changes.
+              '';
+              example = "/var/lib/headplane/extra_records.json";
             };
-            default = { };
-            description = "Headscale specific settings for Headplane integration.";
           };
 
-          integration = mkOption {
-            type = types.submodule {
-              options = {
-                agent = mkOption {
-                  type = types.nullOr (
-                    types.submodule {
-                      options = {
-                        enabled = mkOption {
-                          type = types.bool;
-                          default = false;
-                          description = ''
-                            The Headplane agent allows retrieving information about nodes.
-                            This allows the UI to display version, OS, and connectivity data.
-                            You will see the Headplane agent in your Tailnet as a node when it connects.
-                          '';
-                        };
-
-                        executable_path = mkOption {
-                          type = types.path;
-                          readOnly = true;
-                          default = "${cfg.agent.package}/bin/hp_agent";
-                          defaultText = lib.literalExpression ''"''${config.services.headplane.agent.package}/bin/hp_agent"'';
-                          description = ''
-                            Path to the headplane agent binary.
-                          '';
-                        };
-
-                        host_name = mkOption {
-                          type = types.str;
-                          default = "headplane-agent";
-                          description = "Optionally change the name of the agent in the Tailnet.";
-                        };
-
-                        cache_ttl = mkOption {
-                          type = types.ints.positive;
-                          default = 180000;
-                          description = ''
-                            How long to cache agent information (in milliseconds).
-                            If you want data to update faster, reduce the TTL, but this will increase the frequency of requests to Headscale.
-                          '';
-                        };
-
-                        work_dir = mkOption {
-                          type = types.path;
-                          default = "/var/lib/headplane/agent";
-                          description = ''
-                            Do not change this unless you are running a custom deployment.
-                            The work_dir represents where the agent will store its data to be able to automatically reauthenticate with your Tailnet.
-                            It needs to be writable by the user running the Headplane process.
-                          '';
-                        };
-                      };
-                    }
-                  );
-                  default = null;
-                  description = "Agent configuration for the Headplane agent.";
-                };
+          # Integration configurations for Headplane to interact with Headscale.
+          integration = {
+            agent = mkOption {
+              type = types.nullOr (
+                types.submodule {
+                  options = {
+                    enabled = mkOption {
+                      type = types.bool;
+                      default = false;
+                      description = ''
+                        The Headplane agent allows retrieving information about nodes.
+                        This allows the UI to display version, OS, and connectivity data.
+                        You will see the Headplane agent in your Tailnet as a node when it connects.
+                      '';
+                    };
+
+                    executable_path = mkOption {
+                      type = types.path;
+                      readOnly = true;
+                      default = "${cfg.agent.package}/bin/hp_agent";
+                      defaultText = lib.literalExpression ''"''${config.services.headplane.agent.package}/bin/hp_agent"'';
+                      description = ''
+                        Path to the headplane agent binary.
+                      '';
+                    };
+
+                    host_name = mkOption {
+                      type = types.str;
+                      default = "headplane-agent";
+                      description = "Optionally change the name of the agent in the Tailnet.";
+                    };
+
+                    cache_ttl = mkOption {
+                      type = types.ints.positive;
+                      default = 180000;
+                      description = ''
+                        How long to cache agent information (in milliseconds).
+                        If you want data to update faster, reduce the TTL, but this will increase the frequency of requests to Headscale.
+                      '';
+                    };
 
-                proc = mkOption {
-                  type = types.submodule {
-                    options = {
-                      enabled = mkOption {
-                        type = types.bool;
-                        default = true;
-                        description = ''
-                          Enable "Native" integration that works when Headscale and
-                          Headplane are running outside of a container. There is no additional
-                          configuration, but you need to ensure that the Headplane process
-                          can terminate the Headscale process.
-                        '';
-                      };
+                    work_dir = mkOption {
+                      type = types.path;
+                      default = "/var/lib/headplane/agent";
+                      description = ''
+                        Do not change this unless you are running a custom deployment.
+                        The work_dir represents where the agent will store its data to be able to automatically reauthenticate with your Tailnet.
+                        It needs to be writable by the user running the Headplane process.
+                      '';
                     };
                   };
-                  default = { };
-                  description = "Native process integration settings.";
-                };
+                }
+              );
+              default = null;
+              description = "Agent configuration for the Headplane agent.";
+            };
+
+            proc = {
+              enabled = mkOption {
+                type = types.bool;
+                default = true;
+                description = ''
+                  Enable "Native" integration that works when Headscale and
+                  Headplane are running outside of a container. There is no additional
+                  configuration, but you need to ensure that the Headplane process
+                  can terminate the Headscale process.
+                '';
               };
             };
-            default = { };
-            description = "Integration configurations for Headplane to interact with Headscale.";
           };
 
           oidc = mkOption {

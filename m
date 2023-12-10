From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/oauth2-proxy{,-nginx}: renamed from oauth2_proxy, also renamed the service, user, group
Date: Sun, 10 Dec 2023 00:21:59 +0000
Message-ID: <273233.patch.34f87f3981ef@nixpkgs.nixlore.dev>
In-Reply-To: <273233@nixpkgs.nixlore.dev>
References: <273233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273233/commits/34f87f3981efa67182fefd5edd4540ac5000c74c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |   2 +
 nixos/modules/module-list.nix                 |   4 +-
 .../services/security/oauth2-proxy-nginx.nix  | 131 ++++
 .../services/security/oauth2-proxy.nix        | 597 ++++++++++++++++++
 .../services/security/oauth2_proxy.nix        | 597 ------------------
 .../services/security/oauth2_proxy_nginx.nix  | 131 ----
 6 files changed, 732 insertions(+), 730 deletions(-)
 create mode 100644 nixos/modules/services/security/oauth2-proxy-nginx.nix
 create mode 100644 nixos/modules/services/security/oauth2-proxy.nix
 delete mode 100644 nixos/modules/services/security/oauth2_proxy.nix
 delete mode 100644 nixos/modules/services/security/oauth2_proxy_nginx.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index d83e7c4ff71c..bf57994351d8 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -391,6 +391,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - `services.zope2` has been removed as `zope2` is unmaintained and was relying on Python2.
 
+- `services.oauth2_proxy` was renamed to `services.oauth2-proxy`. Also the corresponding service, user and group were renamed.
+
 - `services.avahi.nssmdns` got split into `services.avahi.nssmdns4` and `services.avahi.nssmdns6` which enable the mDNS NSS switch for IPv4 and IPv6 respectively.
   Since most mDNS responders only register IPv4 addresses, most users want to keep the IPv6 support disabled to avoid long timeouts.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ef25a7f3e75a..773e163d80fc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1256,8 +1256,8 @@
   ./services/security/kanidm.nix
   ./services/security/munge.nix
   ./services/security/nginx-sso.nix
-  ./services/security/oauth2_proxy.nix
-  ./services/security/oauth2_proxy_nginx.nix
+  ./services/security/oauth2-proxy.nix
+  ./services/security/oauth2-proxy-nginx.nix
   ./services/security/opensnitch.nix
   ./services/security/pass-secret-service.nix
   ./services/security/physlock.nix
diff --git a/nixos/modules/services/security/oauth2-proxy-nginx.nix b/nixos/modules/services/security/oauth2-proxy-nginx.nix
new file mode 100644
index 000000000000..21e3174d9078
--- /dev/null
+++ b/nixos/modules/services/security/oauth2-proxy-nginx.nix
@@ -0,0 +1,131 @@
+{ config, lib, ... }:
+with lib;
+let
+  cfg = config.services.oauth2-proxy.nginx;
+in
+{
+  options.services.oauth2-proxy.nginx = {
+    proxy = mkOption {
+      type = types.str;
+      default = config.services.oauth2-proxy.httpAddress;
+      defaultText = literalExpression "config.services.oauth2-proxy.httpAddress";
+      description = ''
+        The address of the reverse proxy endpoint for oauth2-proxy
+      '';
+    };
+
+    domain = mkOption {
+      type = types.str;
+      description = ''
+        The domain under which the oauth2-proxy will be accesible and the path of cookies are set to.
+        This setting must be set to ensure back-redirects are working properly
+        if oauth2-proxy is configured with {option}`services.oauth2-proxy.cookie.domain`
+        or multiple {option}`services.oauth2-proxy.nginx.virtualHosts` that are not on the same domain.
+      '';
+    };
+
+    virtualHosts = mkOption {
+      type = let
+        vhostSubmodule = types.submodule {
+          options = {
+            allowed_groups = mkOption {
+              type = types.nullOr (types.listOf types.str);
+              description = "List of groups to allow access to this vhost, or null to allow all.";
+              default = null;
+            };
+            allowed_emails = mkOption {
+              type = types.nullOr (types.listOf types.str);
+              description = "List of emails to allow access to this vhost, or null to allow all.";
+              default = null;
+            };
+            allowed_email_domains = mkOption {
+              type = types.nullOr (types.listOf types.str);
+              description = "List of email domains to allow access to this vhost, or null to allow all.";
+              default = null;
+            };
+          };
+        };
+        oldType = types.listOf types.str;
+        convertFunc = x:
+          lib.warn "services.oauth2-proxy.nginx.virtualHosts should be an attrset, found ${lib.generators.toPretty {} x}"
+          lib.genAttrs x (_: {});
+        newType = types.attrsOf vhostSubmodule;
+      in types.coercedTo oldType convertFunc newType;
+      default = {};
+      example = {
+        "protected.foo.com" = {
+          allowed_groups = ["admins"];
+          allowed_emails = ["boss@foo.com"];
+        };
+      };
+      description = ''
+        Nginx virtual hosts to put behind the oauth2 proxy.
+        You can exclude specific locations by setting `auth_request off;` in the locations extraConfig setting.
+      '';
+    };
+  };
+
+  config.services.oauth2-proxy = mkIf (cfg.virtualHosts != [] && (hasPrefix "127.0.0.1:" cfg.proxy)) {
+    enable = true;
+  };
+
+  config.services.nginx = mkIf (cfg.virtualHosts != [] && config.services.oauth2-proxy.enable) (mkMerge ([
+    {
+      virtualHosts.${cfg.domain}.locations."/oauth2/" = {
+        proxyPass = cfg.proxy;
+        extraConfig = ''
+          proxy_set_header X-Scheme                $scheme;
+          proxy_set_header X-Auth-Request-Redirect $scheme://$host$request_uri;
+        '';
+      };
+    }
+  ] ++ optional (cfg.virtualHosts != []) {
+    recommendedProxySettings = true; # needed because duplicate headers
+  } ++ (lib.mapAttrsToList (vhost: conf: {
+    virtualHosts.${vhost} = {
+      locations = {
+        "/oauth2/auth" = let
+          maybeQueryArg = name: value:
+            if value == null then null
+            else "${name}=${lib.concatStringsSep "," (builtins.map lib.escapeURL value)}";
+          allArgs = lib.mapAttrsToList maybeQueryArg conf;
+          cleanArgs = builtins.filter (x: x != null) allArgs;
+          cleanArgsStr = lib.concatStringsSep "&" cleanArgs;
+        in {
+          # nginx doesn't support passing query string arguments to auth_request,
+          # so pass them here instead
+          proxyPass = "${cfg.proxy}/oauth2/auth?${cleanArgsStr}";
+          extraConfig = ''
+            auth_request off;
+            proxy_set_header X-Scheme         $scheme;
+            # nginx auth_request includes headers but not body
+            proxy_set_header Content-Length   "";
+            proxy_pass_request_body           off;
+          '';
+        };
+        "@redirectToAuth2ProxyLogin" = {
+          return = "307 https://${cfg.domain}/oauth2/start?rd=$scheme://$host$request_uri";
+          extraConfig = ''
+            auth_request off;
+          '';
+        };
+      };
+
+      extraConfig = ''
+        auth_request /oauth2/auth;
+        error_page 401 = @redirectToAuth2ProxyLogin;
+
+        # pass information via X-User and X-Email headers to backend,
+        # requires running with --set-xauthrequest flag
+        auth_request_set $user   $upstream_http_x_auth_request_user;
+        auth_request_set $email  $upstream_http_x_auth_request_email;
+        proxy_set_header X-User  $user;
+        proxy_set_header X-Email $email;
+
+        # if you enabled --cookie-refresh, this is needed for it to work with auth_request
+        auth_request_set $auth_cookie $upstream_http_set_cookie;
+        add_header Set-Cookie $auth_cookie;
+      '';
+    };
+  }) cfg.virtualHosts)));
+}
diff --git a/nixos/modules/services/security/oauth2-proxy.nix b/nixos/modules/services/security/oauth2-proxy.nix
new file mode 100644
index 000000000000..3f148bab9d52
--- /dev/null
+++ b/nixos/modules/services/security/oauth2-proxy.nix
@@ -0,0 +1,597 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.oauth2-proxy;
+
+  # oauth2-proxy provides many options that are only relevant if you are using
+  # a certain provider. This set maps from provider name to a function that
+  # takes the configuration and returns a string that can be inserted into the
+  # command-line to launch oauth2-proxy.
+  providerSpecificOptions = {
+    azure = cfg: {
+      azure-tenant = cfg.azure.tenant;
+      resource = cfg.azure.resource;
+    };
+
+    github = cfg: { github = {
+      inherit (cfg.github) org team;
+    }; };
+
+    google = cfg: { google = with cfg.google; optionalAttrs (groups != []) {
+      admin-email = adminEmail;
+      service-account = serviceAccountJSON;
+      group = groups;
+    }; };
+  };
+
+  authenticatedEmailsFile = pkgs.writeText "authenticated-emails" cfg.email.addresses;
+
+  getProviderOptions = cfg: provider: providerSpecificOptions.${provider} or (_: {}) cfg;
+
+  allConfig = with cfg; {
+    inherit (cfg) provider scope upstream;
+    approval-prompt = approvalPrompt;
+    basic-auth-password = basicAuthPassword;
+    client-id = clientID;
+    client-secret = clientSecret;
+    custom-templates-dir = customTemplatesDir;
+    email-domain = email.domains;
+    http-address = httpAddress;
+    login-url = loginURL;
+    pass-access-token = passAccessToken;
+    pass-basic-auth = passBasicAuth;
+    pass-host-header = passHostHeader;
+    reverse-proxy = reverseProxy;
+    proxy-prefix = proxyPrefix;
+    profile-url = profileURL;
+    oidc-issuer-url = oidcIssuerUrl;
+    redeem-url = redeemURL;
+    redirect-url = redirectURL;
+    request-logging = requestLogging;
+    skip-auth-regex = skipAuthRegexes;
+    signature-key = signatureKey;
+    validate-url = validateURL;
+    htpasswd-file = htpasswd.file;
+    cookie = {
+      inherit (cookie) domain secure expire name secret refresh;
+      httponly = cookie.httpOnly;
+    };
+    set-xauthrequest = setXauthrequest;
+  } // lib.optionalAttrs (cfg.email.addresses != null) {
+    authenticated-emails-file = authenticatedEmailsFile;
+  } // lib.optionalAttrs (cfg.passBasicAuth) {
+    basic-auth-password = cfg.basicAuthPassword;
+  } // lib.optionalAttrs (cfg.htpasswd.file != null) {
+    display-htpasswd-file = cfg.htpasswd.displayForm;
+  } // lib.optionalAttrs tls.enable {
+    tls-cert-file = tls.certificate;
+    tls-key-file = tls.key;
+    https-address = tls.httpsAddress;
+  } // (getProviderOptions cfg cfg.provider) // cfg.extraConfig;
+
+  mapConfig = key: attr:
+  optionalString (attr != null && attr != []) (
+    if isDerivation attr then mapConfig key (toString attr) else
+    if (builtins.typeOf attr) == "set" then concatStringsSep " "
+      (mapAttrsToList (name: value: mapConfig (key + "-" + name) value) attr) else
+    if (builtins.typeOf attr) == "list" then concatMapStringsSep " " (mapConfig key) attr else
+    if (builtins.typeOf attr) == "bool" then "--${key}=${boolToString attr}" else
+    if (builtins.typeOf attr) == "string" then "--${key}='${attr}'" else
+    "--${key}=${toString attr}");
+
+  configString = concatStringsSep " " (mapAttrsToList mapConfig allConfig);
+in
+{
+  options.services.oauth2-proxy = {
+    enable = mkEnableOption "oauth2-proxy";
+
+    package = mkPackageOption pkgs "oauth2-proxy" { };
+
+    ##############################################
+    # PROVIDER configuration
+    # Taken from: https://github.com/oauth2-proxy/oauth2-proxy/blob/master/providers/providers.go
+    provider = mkOption {
+      type = types.enum [
+        "adfs"
+        "azure"
+        "bitbucket"
+        "digitalocean"
+        "facebook"
+        "github"
+        "gitlab"
+        "google"
+        "keycloak"
+        "keycloak-oidc"
+        "linkedin"
+        "login.gov"
+        "nextcloud"
+        "oidc"
+      ];
+      default = "google";
+      description = ''
+        OAuth provider.
+      '';
+    };
+
+    approvalPrompt = mkOption {
+      type = types.enum ["force" "auto"];
+      default = "force";
+      description = ''
+        OAuth approval_prompt.
+      '';
+    };
+
+    clientID = mkOption {
+      type = types.nullOr types.str;
+      description = ''
+        The OAuth Client ID.
+      '';
+      example = "123456.apps.googleusercontent.com";
+    };
+
+    oidcIssuerUrl = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        The OAuth issuer URL.
+      '';
+      example = "https://login.microsoftonline.com/{TENANT_ID}/v2.0";
+    };
+
+    clientSecret = mkOption {
+      type = types.nullOr types.str;
+      description = ''
+        The OAuth Client Secret.
+      '';
+    };
+
+    skipAuthRegexes = mkOption {
+     type = types.listOf types.str;
+     default = [];
+     description = ''
+       Skip authentication for requests matching any of these regular
+       expressions.
+     '';
+    };
+
+    # XXX: Not clear whether these two options are mutually exclusive or not.
+    email = {
+      domains = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = ''
+          Authenticate emails with the specified domains. Use
+          `*` to authenticate any email.
+        '';
+      };
+
+      addresses = mkOption {
+        type = types.nullOr types.lines;
+        default = null;
+        description = ''
+          Line-separated email addresses that are allowed to authenticate.
+        '';
+      };
+    };
+
+    loginURL = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Authentication endpoint.
+
+        You only need to set this if you are using a self-hosted provider (e.g.
+        Github Enterprise). If you're using a publicly hosted provider
+        (e.g github.com), then the default works.
+      '';
+      example = "https://provider.example.com/oauth/authorize";
+    };
+
+    redeemURL = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Token redemption endpoint.
+
+        You only need to set this if you are using a self-hosted provider (e.g.
+        Github Enterprise). If you're using a publicly hosted provider
+        (e.g github.com), then the default works.
+      '';
+      example = "https://provider.example.com/oauth/token";
+    };
+
+    validateURL = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Access token validation endpoint.
+
+        You only need to set this if you are using a self-hosted provider (e.g.
+        Github Enterprise). If you're using a publicly hosted provider
+        (e.g github.com), then the default works.
+      '';
+      example = "https://provider.example.com/user/emails";
+    };
+
+    redirectURL = mkOption {
+      # XXX: jml suspects this is always necessary, but the command-line
+      # doesn't require it so making it optional.
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        The OAuth2 redirect URL.
+      '';
+      example = "https://internalapp.yourcompany.com/oauth2/callback";
+    };
+
+    azure = {
+      tenant = mkOption {
+        type = types.str;
+        default = "common";
+        description = ''
+          Go to a tenant-specific or common (tenant-independent) endpoint.
+        '';
+      };
+
+      resource = mkOption {
+        type = types.str;
+        description = ''
+          The resource that is protected.
+        '';
+      };
+    };
+
+    google = {
+      adminEmail = mkOption {
+        type = types.str;
+        description = ''
+          The Google Admin to impersonate for API calls.
+
+          Only users with access to the Admin APIs can access the Admin SDK
+          Directory API, thus the service account needs to impersonate one of
+          those users to access the Admin SDK Directory API.
+
+          See <https://developers.google.com/admin-sdk/directory/v1/guides/delegation#delegate_domain-wide_authority_to_your_service_account>.
+        '';
+      };
+
+      groups = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = ''
+          Restrict logins to members of these Google groups.
+        '';
+      };
+
+      serviceAccountJSON = mkOption {
+        type = types.path;
+        description = ''
+          The path to the service account JSON credentials.
+        '';
+      };
+    };
+
+    github = {
+      org = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Restrict logins to members of this organisation.
+        '';
+      };
+
+      team = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Restrict logins to members of this team.
+        '';
+      };
+    };
+
+
+    ####################################################
+    # UPSTREAM Configuration
+    upstream = mkOption {
+      type = with types; coercedTo str (x: [x]) (listOf str);
+      default = [];
+      description = ''
+        The http url(s) of the upstream endpoint or `file://`
+        paths for static files. Routing is based on the path.
+      '';
+    };
+
+    passAccessToken = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Pass OAuth access_token to upstream via X-Forwarded-Access-Token header.
+      '';
+    };
+
+    passBasicAuth = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Pass HTTP Basic Auth, X-Forwarded-User and X-Forwarded-Email information to upstream.
+      '';
+    };
+
+    basicAuthPassword = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        The password to set when passing the HTTP Basic Auth header.
+      '';
+    };
+
+    passHostHeader = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Pass the request Host Header to upstream.
+      '';
+    };
+
+    signatureKey = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        GAP-Signature request signature key.
+      '';
+      example = "sha1:secret0";
+    };
+
+    cookie = {
+      domain = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Optional cookie domains to force cookies to (ie: `.yourcompany.com`).
+          The longest domain matching the request's host will be used (or the shortest
+          cookie domain if there is no match).
+        '';
+        example = ".yourcompany.com";
+      };
+
+      expire = mkOption {
+        type = types.str;
+        default = "168h0m0s";
+        description = ''
+          Expire timeframe for cookie.
+        '';
+      };
+
+      httpOnly = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Set HttpOnly cookie flag.
+        '';
+      };
+
+      name = mkOption {
+        type = types.str;
+        default = "_oauth2_proxy";
+        description = ''
+          The name of the cookie that the oauth_proxy creates.
+        '';
+      };
+
+      refresh = mkOption {
+        # XXX: Unclear what the behavior is when this is not specified.
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Refresh the cookie after this duration; 0 to disable.
+        '';
+        example = "168h0m0s";
+      };
+
+      secret = mkOption {
+        type = types.nullOr types.str;
+        description = ''
+          The seed string for secure cookies.
+        '';
+      };
+
+      secure = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Set secure (HTTPS) cookie flag.
+        '';
+      };
+    };
+
+    ####################################################
+    # OAUTH2 PROXY configuration
+
+    httpAddress = mkOption {
+      type = types.str;
+      default = "http://127.0.0.1:4180";
+      description = ''
+        HTTPS listening address.  This module does not expose the port by
+        default. If you want this URL to be accessible to other machines, please
+        add the port to `networking.firewall.allowedTCPPorts`.
+      '';
+    };
+
+    htpasswd = {
+      file = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = ''
+          Additionally authenticate against a htpasswd file. Entries must be
+          created with `htpasswd -s` for SHA encryption.
+        '';
+      };
+
+      displayForm = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Display username / password login form if an htpasswd file is provided.
+        '';
+      };
+    };
+
+    customTemplatesDir = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Path to custom HTML templates.
+      '';
+    };
+
+    reverseProxy = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        In case when running behind a reverse proxy, controls whether headers
+        like `X-Real-Ip` are accepted. Usage behind a reverse
+        proxy will require this flag to be set to avoid logging the reverse
+        proxy IP address.
+      '';
+    };
+
+    proxyPrefix = mkOption {
+      type = types.str;
+      default = "/oauth2";
+      description = ''
+        The url root path that this proxy should be nested under.
+      '';
+    };
+
+    tls = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to serve over TLS.
+        '';
+      };
+
+      certificate = mkOption {
+        type = types.path;
+        description = ''
+          Path to certificate file.
+        '';
+      };
+
+      key = mkOption {
+        type = types.path;
+        description = ''
+          Path to private key file.
+        '';
+      };
+
+      httpsAddress = mkOption {
+        type = types.str;
+        default = ":443";
+        description = ''
+          `addr:port` to listen on for HTTPS clients.
+
+          Remember to add `port` to
+          `allowedTCPPorts` if you want other machines to be
+          able to connect to it.
+        '';
+      };
+    };
+
+    requestLogging = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Log requests to stdout.
+      '';
+    };
+
+    ####################################################
+    # UNKNOWN
+
+    # XXX: Is this mandatory? Is it part of another group? Is it part of the provider specification?
+    scope = mkOption {
+      # XXX: jml suspects this is always necessary, but the command-line
+      # doesn't require it so making it optional.
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        OAuth scope specification.
+      '';
+    };
+
+    profileURL = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Profile access endpoint.
+      '';
+    };
+
+    setXauthrequest = mkOption {
+      type = types.nullOr types.bool;
+      default = false;
+      description = ''
+        Set X-Auth-Request-User and X-Auth-Request-Email response headers (useful in Nginx auth_request mode). Setting this to 'null' means using the upstream default (false).
+      '';
+    };
+
+    extraConfig = mkOption {
+      default = {};
+      type = types.attrsOf types.anything;
+      description = ''
+        Extra config to pass to oauth2-proxy.
+      '';
+    };
+
+    keyFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        oauth2-proxy allows passing sensitive configuration via environment variables.
+        Make a file that contains lines like
+        OAUTH2_PROXY_CLIENT_SECRET=asdfasdfasdf.apps.googleuserscontent.com
+        and specify the path here.
+      '';
+      example = "/run/keys/oauth2-proxy";
+    };
+  };
+
+  imports = [
+    (mkRenamedOptionModule [ "services" "oauth2_proxy" ] [ "services" "oauth2-proxy" ])
+  ];
+
+  config = mkIf cfg.enable {
+    services.oauth2-proxy = mkIf (cfg.keyFile != null) {
+      clientID = mkDefault null;
+      clientSecret = mkDefault null;
+      cookie.secret = mkDefault null;
+    };
+
+    users.users.oauth2-proxy = {
+      description = "OAuth2 Proxy";
+      isSystemUser = true;
+      group = "oauth2-proxy";
+    };
+
+    users.groups.oauth2-proxy = {};
+
+    systemd.services.oauth2-proxy = {
+      description = "OAuth2 Proxy";
+      path = [ cfg.package ];
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      serviceConfig = {
+        User = "oauth2-proxy";
+        Restart = "always";
+        ExecStart = "${cfg.package}/bin/oauth2-proxy ${configString}";
+        EnvironmentFile = mkIf (cfg.keyFile != null) cfg.keyFile;
+      };
+    };
+
+  };
+}
diff --git a/nixos/modules/services/security/oauth2_proxy.nix b/nixos/modules/services/security/oauth2_proxy.nix
deleted file mode 100644
index d2992a196bf8..000000000000
--- a/nixos/modules/services/security/oauth2_proxy.nix
+++ /dev/null
@@ -1,597 +0,0 @@
-# NixOS module for oauth2_proxy.
-
-{ config, lib, pkgs, ... }:
-
-with lib;
-let
-  cfg = config.services.oauth2_proxy;
-
-  # oauth2_proxy provides many options that are only relevant if you are using
-  # a certain provider. This set maps from provider name to a function that
-  # takes the configuration and returns a string that can be inserted into the
-  # command-line to launch oauth2_proxy.
-  providerSpecificOptions = {
-    azure = cfg: {
-      azure-tenant = cfg.azure.tenant;
-      resource = cfg.azure.resource;
-    };
-
-    github = cfg: { github = {
-      inherit (cfg.github) org team;
-    }; };
-
-    google = cfg: { google = with cfg.google; optionalAttrs (groups != []) {
-      admin-email = adminEmail;
-      service-account = serviceAccountJSON;
-      group = groups;
-    }; };
-  };
-
-  authenticatedEmailsFile = pkgs.writeText "authenticated-emails" cfg.email.addresses;
-
-  getProviderOptions = cfg: provider: providerSpecificOptions.${provider} or (_: {}) cfg;
-
-  allConfig = with cfg; {
-    inherit (cfg) provider scope upstream;
-    approval-prompt = approvalPrompt;
-    basic-auth-password = basicAuthPassword;
-    client-id = clientID;
-    client-secret = clientSecret;
-    custom-templates-dir = customTemplatesDir;
-    email-domain = email.domains;
-    http-address = httpAddress;
-    login-url = loginURL;
-    pass-access-token = passAccessToken;
-    pass-basic-auth = passBasicAuth;
-    pass-host-header = passHostHeader;
-    reverse-proxy = reverseProxy;
-    proxy-prefix = proxyPrefix;
-    profile-url = profileURL;
-    oidc-issuer-url = oidcIssuerUrl;
-    redeem-url = redeemURL;
-    redirect-url = redirectURL;
-    request-logging = requestLogging;
-    skip-auth-regex = skipAuthRegexes;
-    signature-key = signatureKey;
-    validate-url = validateURL;
-    htpasswd-file = htpasswd.file;
-    cookie = {
-      inherit (cookie) domain secure expire name secret refresh;
-      httponly = cookie.httpOnly;
-    };
-    set-xauthrequest = setXauthrequest;
-  } // lib.optionalAttrs (cfg.email.addresses != null) {
-    authenticated-emails-file = authenticatedEmailsFile;
-  } // lib.optionalAttrs (cfg.passBasicAuth) {
-    basic-auth-password = cfg.basicAuthPassword;
-  } // lib.optionalAttrs (cfg.htpasswd.file != null) {
-    display-htpasswd-file = cfg.htpasswd.displayForm;
-  } // lib.optionalAttrs tls.enable {
-    tls-cert-file = tls.certificate;
-    tls-key-file = tls.key;
-    https-address = tls.httpsAddress;
-  } // (getProviderOptions cfg cfg.provider) // cfg.extraConfig;
-
-  mapConfig = key: attr:
-  optionalString (attr != null && attr != []) (
-    if isDerivation attr then mapConfig key (toString attr) else
-    if (builtins.typeOf attr) == "set" then concatStringsSep " "
-      (mapAttrsToList (name: value: mapConfig (key + "-" + name) value) attr) else
-    if (builtins.typeOf attr) == "list" then concatMapStringsSep " " (mapConfig key) attr else
-    if (builtins.typeOf attr) == "bool" then "--${key}=${boolToString attr}" else
-    if (builtins.typeOf attr) == "string" then "--${key}='${attr}'" else
-    "--${key}=${toString attr}");
-
-  configString = concatStringsSep " " (mapAttrsToList mapConfig allConfig);
-in
-{
-  options.services.oauth2_proxy = {
-    enable = mkEnableOption "oauth2_proxy";
-
-    package = mkPackageOption pkgs "oauth2-proxy" { };
-
-    ##############################################
-    # PROVIDER configuration
-    # Taken from: https://github.com/oauth2-proxy/oauth2-proxy/blob/master/providers/providers.go
-    provider = mkOption {
-      type = types.enum [
-        "adfs"
-        "azure"
-        "bitbucket"
-        "digitalocean"
-        "facebook"
-        "github"
-        "gitlab"
-        "google"
-        "keycloak"
-        "keycloak-oidc"
-        "linkedin"
-        "login.gov"
-        "nextcloud"
-        "oidc"
-      ];
-      default = "google";
-      description = ''
-        OAuth provider.
-      '';
-    };
-
-    approvalPrompt = mkOption {
-      type = types.enum ["force" "auto"];
-      default = "force";
-      description = ''
-        OAuth approval_prompt.
-      '';
-    };
-
-    clientID = mkOption {
-      type = types.nullOr types.str;
-      description = ''
-        The OAuth Client ID.
-      '';
-      example = "123456.apps.googleusercontent.com";
-    };
-
-    oidcIssuerUrl = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      description = ''
-        The OAuth issuer URL.
-      '';
-      example = "https://login.microsoftonline.com/{TENANT_ID}/v2.0";
-    };
-
-    clientSecret = mkOption {
-      type = types.nullOr types.str;
-      description = ''
-        The OAuth Client Secret.
-      '';
-    };
-
-    skipAuthRegexes = mkOption {
-     type = types.listOf types.str;
-     default = [];
-     description = ''
-       Skip authentication for requests matching any of these regular
-       expressions.
-     '';
-    };
-
-    # XXX: Not clear whether these two options are mutually exclusive or not.
-    email = {
-      domains = mkOption {
-        type = types.listOf types.str;
-        default = [];
-        description = ''
-          Authenticate emails with the specified domains. Use
-          `*` to authenticate any email.
-        '';
-      };
-
-      addresses = mkOption {
-        type = types.nullOr types.lines;
-        default = null;
-        description = ''
-          Line-separated email addresses that are allowed to authenticate.
-        '';
-      };
-    };
-
-    loginURL = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      description = ''
-        Authentication endpoint.
-
-        You only need to set this if you are using a self-hosted provider (e.g.
-        Github Enterprise). If you're using a publicly hosted provider
-        (e.g github.com), then the default works.
-      '';
-      example = "https://provider.example.com/oauth/authorize";
-    };
-
-    redeemURL = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      description = ''
-        Token redemption endpoint.
-
-        You only need to set this if you are using a self-hosted provider (e.g.
-        Github Enterprise). If you're using a publicly hosted provider
-        (e.g github.com), then the default works.
-      '';
-      example = "https://provider.example.com/oauth/token";
-    };
-
-    validateURL = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      description = ''
-        Access token validation endpoint.
-
-        You only need to set this if you are using a self-hosted provider (e.g.
-        Github Enterprise). If you're using a publicly hosted provider
-        (e.g github.com), then the default works.
-      '';
-      example = "https://provider.example.com/user/emails";
-    };
-
-    redirectURL = mkOption {
-      # XXX: jml suspects this is always necessary, but the command-line
-      # doesn't require it so making it optional.
-      type = types.nullOr types.str;
-      default = null;
-      description = ''
-        The OAuth2 redirect URL.
-      '';
-      example = "https://internalapp.yourcompany.com/oauth2/callback";
-    };
-
-    azure = {
-      tenant = mkOption {
-        type = types.str;
-        default = "common";
-        description = ''
-          Go to a tenant-specific or common (tenant-independent) endpoint.
-        '';
-      };
-
-      resource = mkOption {
-        type = types.str;
-        description = ''
-          The resource that is protected.
-        '';
-      };
-    };
-
-    google = {
-      adminEmail = mkOption {
-        type = types.str;
-        description = ''
-          The Google Admin to impersonate for API calls.
-
-          Only users with access to the Admin APIs can access the Admin SDK
-          Directory API, thus the service account needs to impersonate one of
-          those users to access the Admin SDK Directory API.
-
-          See <https://developers.google.com/admin-sdk/directory/v1/guides/delegation#delegate_domain-wide_authority_to_your_service_account>.
-        '';
-      };
-
-      groups = mkOption {
-        type = types.listOf types.str;
-        default = [];
-        description = ''
-          Restrict logins to members of these Google groups.
-        '';
-      };
-
-      serviceAccountJSON = mkOption {
-        type = types.path;
-        description = ''
-          The path to the service account JSON credentials.
-        '';
-      };
-    };
-
-    github = {
-      org = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = ''
-          Restrict logins to members of this organisation.
-        '';
-      };
-
-      team = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = ''
-          Restrict logins to members of this team.
-        '';
-      };
-    };
-
-
-    ####################################################
-    # UPSTREAM Configuration
-    upstream = mkOption {
-      type = with types; coercedTo str (x: [x]) (listOf str);
-      default = [];
-      description = ''
-        The http url(s) of the upstream endpoint or `file://`
-        paths for static files. Routing is based on the path.
-      '';
-    };
-
-    passAccessToken = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Pass OAuth access_token to upstream via X-Forwarded-Access-Token header.
-      '';
-    };
-
-    passBasicAuth = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Pass HTTP Basic Auth, X-Forwarded-User and X-Forwarded-Email information to upstream.
-      '';
-    };
-
-    basicAuthPassword = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      description = ''
-        The password to set when passing the HTTP Basic Auth header.
-      '';
-    };
-
-    passHostHeader = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Pass the request Host Header to upstream.
-      '';
-    };
-
-    signatureKey = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      description = ''
-        GAP-Signature request signature key.
-      '';
-      example = "sha1:secret0";
-    };
-
-    cookie = {
-      domain = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = ''
-          Optional cookie domains to force cookies to (ie: `.yourcompany.com`).
-          The longest domain matching the request's host will be used (or the shortest
-          cookie domain if there is no match).
-        '';
-        example = ".yourcompany.com";
-      };
-
-      expire = mkOption {
-        type = types.str;
-        default = "168h0m0s";
-        description = ''
-          Expire timeframe for cookie.
-        '';
-      };
-
-      httpOnly = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Set HttpOnly cookie flag.
-        '';
-      };
-
-      name = mkOption {
-        type = types.str;
-        default = "_oauth2_proxy";
-        description = ''
-          The name of the cookie that the oauth_proxy creates.
-        '';
-      };
-
-      refresh = mkOption {
-        # XXX: Unclear what the behavior is when this is not specified.
-        type = types.nullOr types.str;
-        default = null;
-        description = ''
-          Refresh the cookie after this duration; 0 to disable.
-        '';
-        example = "168h0m0s";
-      };
-
-      secret = mkOption {
-        type = types.nullOr types.str;
-        description = ''
-          The seed string for secure cookies.
-        '';
-      };
-
-      secure = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Set secure (HTTPS) cookie flag.
-        '';
-      };
-    };
-
-    ####################################################
-    # OAUTH2 PROXY configuration
-
-    httpAddress = mkOption {
-      type = types.str;
-      default = "http://127.0.0.1:4180";
-      description = ''
-        HTTPS listening address.  This module does not expose the port by
-        default. If you want this URL to be accessible to other machines, please
-        add the port to `networking.firewall.allowedTCPPorts`.
-      '';
-    };
-
-    htpasswd = {
-      file = mkOption {
-        type = types.nullOr types.path;
-        default = null;
-        description = ''
-          Additionally authenticate against a htpasswd file. Entries must be
-          created with `htpasswd -s` for SHA encryption.
-        '';
-      };
-
-      displayForm = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Display username / password login form if an htpasswd file is provided.
-        '';
-      };
-    };
-
-    customTemplatesDir = mkOption {
-      type = types.nullOr types.path;
-      default = null;
-      description = ''
-        Path to custom HTML templates.
-      '';
-    };
-
-    reverseProxy = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        In case when running behind a reverse proxy, controls whether headers
-        like `X-Real-Ip` are accepted. Usage behind a reverse
-        proxy will require this flag to be set to avoid logging the reverse
-        proxy IP address.
-      '';
-    };
-
-    proxyPrefix = mkOption {
-      type = types.str;
-      default = "/oauth2";
-      description = ''
-        The url root path that this proxy should be nested under.
-      '';
-    };
-
-    tls = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to serve over TLS.
-        '';
-      };
-
-      certificate = mkOption {
-        type = types.path;
-        description = ''
-          Path to certificate file.
-        '';
-      };
-
-      key = mkOption {
-        type = types.path;
-        description = ''
-          Path to private key file.
-        '';
-      };
-
-      httpsAddress = mkOption {
-        type = types.str;
-        default = ":443";
-        description = ''
-          `addr:port` to listen on for HTTPS clients.
-
-          Remember to add `port` to
-          `allowedTCPPorts` if you want other machines to be
-          able to connect to it.
-        '';
-      };
-    };
-
-    requestLogging = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Log requests to stdout.
-      '';
-    };
-
-    ####################################################
-    # UNKNOWN
-
-    # XXX: Is this mandatory? Is it part of another group? Is it part of the provider specification?
-    scope = mkOption {
-      # XXX: jml suspects this is always necessary, but the command-line
-      # doesn't require it so making it optional.
-      type = types.nullOr types.str;
-      default = null;
-      description = ''
-        OAuth scope specification.
-      '';
-    };
-
-    profileURL = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      description = ''
-        Profile access endpoint.
-      '';
-    };
-
-    setXauthrequest = mkOption {
-      type = types.nullOr types.bool;
-      default = false;
-      description = ''
-        Set X-Auth-Request-User and X-Auth-Request-Email response headers (useful in Nginx auth_request mode). Setting this to 'null' means using the upstream default (false).
-      '';
-    };
-
-    extraConfig = mkOption {
-      default = {};
-      type = types.attrsOf types.anything;
-      description = ''
-        Extra config to pass to oauth2-proxy.
-      '';
-    };
-
-    keyFile = mkOption {
-      type = types.nullOr types.path;
-      default = null;
-      description = ''
-        oauth2-proxy allows passing sensitive configuration via environment variables.
-        Make a file that contains lines like
-        OAUTH2_PROXY_CLIENT_SECRET=asdfasdfasdf.apps.googleuserscontent.com
-        and specify the path here.
-      '';
-      example = "/run/keys/oauth2_proxy";
-    };
-
-  };
-
-  config = mkIf cfg.enable {
-
-    services.oauth2_proxy = mkIf (cfg.keyFile != null) {
-      clientID = mkDefault null;
-      clientSecret = mkDefault null;
-      cookie.secret = mkDefault null;
-    };
-
-    users.users.oauth2_proxy = {
-      description = "OAuth2 Proxy";
-      isSystemUser = true;
-      group = "oauth2_proxy";
-    };
-
-    users.groups.oauth2_proxy = {};
-
-    systemd.services.oauth2_proxy = {
-      description = "OAuth2 Proxy";
-      path = [ cfg.package ];
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ];
-      after = [ "network-online.target" ];
-
-      serviceConfig = {
-        User = "oauth2_proxy";
-        Restart = "always";
-        ExecStart = "${cfg.package}/bin/oauth2-proxy ${configString}";
-        EnvironmentFile = mkIf (cfg.keyFile != null) cfg.keyFile;
-      };
-    };
-
-  };
-}
diff --git a/nixos/modules/services/security/oauth2_proxy_nginx.nix b/nixos/modules/services/security/oauth2_proxy_nginx.nix
deleted file mode 100644
index 91d846abb36e..000000000000
--- a/nixos/modules/services/security/oauth2_proxy_nginx.nix
+++ /dev/null
@@ -1,131 +0,0 @@
-{ config, lib, ... }:
-with lib;
-let
-  cfg = config.services.oauth2_proxy.nginx;
-in
-{
-  options.services.oauth2_proxy.nginx = {
-    proxy = mkOption {
-      type = types.str;
-      default = config.services.oauth2_proxy.httpAddress;
-      defaultText = literalExpression "config.services.oauth2_proxy.httpAddress";
-      description = ''
-        The address of the reverse proxy endpoint for oauth2_proxy
-      '';
-    };
-
-    domain = mkOption {
-      type = types.str;
-      description = ''
-        The domain under which the oauth2_proxy will be accesible and the path of cookies are set to.
-        This setting must be set to ensure back-redirects are working properly
-        if oauth2-proxy is configured with {option}`services.oauth2_proxy.cookie.domain`
-        or multiple {option}`services.oauth2_proxy.nginx.virtualHosts` that are not on the same domain.
-      '';
-    };
-
-    virtualHosts = mkOption {
-      type = let
-        vhostSubmodule = types.submodule {
-          options = {
-            allowed_groups = mkOption {
-              type = types.nullOr (types.listOf types.str);
-              description = "List of groups to allow access to this vhost, or null to allow all.";
-              default = null;
-            };
-            allowed_emails = mkOption {
-              type = types.nullOr (types.listOf types.str);
-              description = "List of emails to allow access to this vhost, or null to allow all.";
-              default = null;
-            };
-            allowed_email_domains = mkOption {
-              type = types.nullOr (types.listOf types.str);
-              description = "List of email domains to allow access to this vhost, or null to allow all.";
-              default = null;
-            };
-          };
-        };
-        oldType = types.listOf types.str;
-        convertFunc = x:
-          lib.warn "services.oauth2_proxy.nginx.virtualHosts should be an attrset, found ${lib.generators.toPretty {} x}"
-          lib.genAttrs x (_: {});
-        newType = types.attrsOf vhostSubmodule;
-      in types.coercedTo oldType convertFunc newType;
-      default = {};
-      example = {
-        "protected.foo.com" = {
-          allowed_groups = ["admins"];
-          allowed_emails = ["boss@foo.com"];
-        };
-      };
-      description = ''
-        Nginx virtual hosts to put behind the oauth2 proxy.
-        You can exclude specific locations by setting `auth_request off;` in the locations extraConfig setting.
-      '';
-    };
-  };
-
-  config.services.oauth2_proxy = mkIf (cfg.virtualHosts != [] && (hasPrefix "127.0.0.1:" cfg.proxy)) {
-    enable = true;
-  };
-
-  config.services.nginx = mkIf (cfg.virtualHosts != [] && config.services.oauth2_proxy.enable) (mkMerge ([
-    {
-      virtualHosts.${cfg.domain}.locations."/oauth2/" = {
-        proxyPass = cfg.proxy;
-        extraConfig = ''
-          proxy_set_header X-Scheme                $scheme;
-          proxy_set_header X-Auth-Request-Redirect $scheme://$host$request_uri;
-        '';
-      };
-    }
-  ] ++ optional (cfg.virtualHosts != []) {
-    recommendedProxySettings = true; # needed because duplicate headers
-  } ++ (lib.mapAttrsToList (vhost: conf: {
-    virtualHosts.${vhost} = {
-      locations = {
-        "/oauth2/auth" = let
-          maybeQueryArg = name: value:
-            if value == null then null
-            else "${name}=${lib.concatStringsSep "," (builtins.map lib.escapeURL value)}";
-          allArgs = lib.mapAttrsToList maybeQueryArg conf;
-          cleanArgs = builtins.filter (x: x != null) allArgs;
-          cleanArgsStr = lib.concatStringsSep "&" cleanArgs;
-        in {
-          # nginx doesn't support passing query string arguments to auth_request,
-          # so pass them here instead
-          proxyPass = "${cfg.proxy}/oauth2/auth?${cleanArgsStr}";
-          extraConfig = ''
-            auth_request off;
-            proxy_set_header X-Scheme         $scheme;
-            # nginx auth_request includes headers but not body
-            proxy_set_header Content-Length   "";
-            proxy_pass_request_body           off;
-          '';
-        };
-        "@redirectToAuth2ProxyLogin" = {
-          return = "307 https://${cfg.domain}/oauth2/start?rd=$scheme://$host$request_uri";
-          extraConfig = ''
-            auth_request off;
-          '';
-        };
-      };
-
-      extraConfig = ''
-        auth_request /oauth2/auth;
-        error_page 401 = @redirectToAuth2ProxyLogin;
-
-        # pass information via X-User and X-Email headers to backend,
-        # requires running with --set-xauthrequest flag
-        auth_request_set $user   $upstream_http_x_auth_request_user;
-        auth_request_set $email  $upstream_http_x_auth_request_email;
-        proxy_set_header X-User  $user;
-        proxy_set_header X-Email $email;
-
-        # if you enabled --cookie-refresh, this is needed for it to work with auth_request
-        auth_request_set $auth_cookie $upstream_http_set_cookie;
-        add_header Set-Cookie $auth_cookie;
-      '';
-    };
-  }) cfg.virtualHosts)));
-}

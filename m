From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] nixos/piped: split into 3 modules
Date: Thu, 11 Jul 2024 02:34:25 +0000
Message-ID: <326238.patch.98dd923ceeb3@nixpkgs.nixlore.dev>
In-Reply-To: <326238@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238/commits/98dd923ceeb3d9b099dc1f277d7c27b9d2e42067
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   4 +-
 .../services/web-apps/piped-backend.nix       | 207 ++++++++++
 .../services/web-apps/piped-frontend.nix      |  63 +++
 .../modules/services/web-apps/piped-proxy.nix | 139 +++++++
 nixos/modules/services/web-apps/piped.nix     | 367 ------------------
 5 files changed, 412 insertions(+), 368 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/piped-backend.nix
 create mode 100644 nixos/modules/services/web-apps/piped-frontend.nix
 create mode 100644 nixos/modules/services/web-apps/piped-proxy.nix
 delete mode 100644 nixos/modules/services/web-apps/piped.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 96b2aed6d1d1..78d46bfa21dd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1427,7 +1427,9 @@
   ./services/web-apps/phylactery.nix
   ./services/web-apps/photoprism.nix
   ./services/web-apps/pict-rs.nix
-  ./services/web-apps/piped.nix
+  ./services/web-apps/piped-backend.nix
+  ./services/web-apps/piped-frontend.nix
+  ./services/web-apps/piped-proxy.nix
   ./services/web-apps/plantuml-server.nix
   ./services/web-apps/plausible.nix
   ./services/web-apps/powerdns-admin.nix
diff --git a/nixos/modules/services/web-apps/piped-backend.nix b/nixos/modules/services/web-apps/piped-backend.nix
new file mode 100644
index 000000000000..3c9fde903389
--- /dev/null
+++ b/nixos/modules/services/web-apps/piped-backend.nix
@@ -0,0 +1,207 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  this = config.services.piped.backend;
+  https =
+    domain: if lib.hasSuffix ".localhost" domain then "http://${domain}" else "https://${domain}";
+in
+{
+  options.services.piped.backend = {
+    enable = lib.mkEnableOption "Piped Backend";
+
+    package = lib.mkPackageOption pkgs "piped-backend" { };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      example = 8000;
+      default = 28769;
+      description = ''
+        The port Piped Backend should listen on.
+
+        To allow access from outside,
+        you can use either {option}`services.piped.backend.nginx`
+        or add `config.services.piped.backend.port` to {option}`networking.firewall.allowedTCPPorts`.
+      '';
+    };
+
+    settings = lib.mkOption {
+      # Not actually used for file generation but for setting constraints on the values
+      inherit (pkgs.formats.javaProperties { }) type;
+      description = ''
+        The settings Piped Backend should use.
+
+        See [config.properties](https://github.com/TeamPiped/Piped-Backend/blob/master/config.properties) for a list of all possible options.
+      '';
+    };
+
+    externalUrl = lib.mkOption {
+      type = lib.types.str;
+      example = "https://pipedapi.example.com";
+      default = https this.nginx.domain;
+      defaultText = "The {option}`nginx.domain`";
+      description = ''
+        The external URL of Piped Backend.
+      '';
+    };
+
+    nginx = {
+      enable = lib.mkEnableOption "nginx as a reverse proxy for Piped Backend";
+
+      domain = lib.mkOption {
+        type = lib.types.str;
+        default = "pipedapi.localhost";
+        description = ''
+          The domain Piped Backend is reachable on.
+        '';
+      };
+
+      pubsubExtraConfig = lib.mkOption {
+        type = lib.types.str;
+        default = "";
+        example = "allow all;";
+        description = ''
+          Nginx extra config for the `/webhooks/pubsub` route.
+        '';
+      };
+    };
+
+    database = {
+      createLocally =
+        lib.mkEnableOption "create a local database with PostgreSQL"
+        // lib.mkOption { default = true; };
+      host = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        description = ''
+          The database host Piped should use.
+        '';
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = config.services.postgresql.settings.port;
+        defaultText = lib.literalExpression "config.services.postgresql.settings.port";
+        description = ''
+          The database port Piped should use.
+
+          Defaults to the the default postgresql port.
+        '';
+      };
+
+      database = lib.mkOption {
+        type = lib.types.str;
+        default = "piped-backend";
+        description = ''
+          The database Piped should use.
+        '';
+      };
+
+      username = lib.mkOption {
+        type = lib.types.str;
+        default = "piped-backend";
+        description = ''
+          The database username Piped should use.
+        '';
+      };
+
+      passwordFile = lib.mkOption {
+        type = lib.types.path;
+        example = "/run/keys/db_password";
+        default = throw "You must specify a `passwordFile`.";
+        description = ''
+          Path to file containing the database password.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf this.enable {
+    services.piped.backend = {
+      settings = {
+        PORT = toString this.port;
+        API_URL = this.externalUrl;
+      };
+    };
+
+    services.postgresql = lib.mkIf this.database.createLocally {
+      enable = true;
+      enableTCPIP = true; # Java can't talk postgres via UNIX sockets...
+      ensureDatabases = [ "piped-backend" ];
+      ensureUsers = [
+        {
+          name = "piped-backend";
+          ensureDBOwnership = true;
+          inherit (this.database) passwordFile;
+        }
+      ];
+    };
+
+    systemd.services.piped-backend =
+      let
+        databaseServices = lib.mkIf this.database.createLocally [ "postgresql.service" ];
+      in
+      {
+        after = databaseServices;
+        bindsTo = databaseServices;
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          User = "piped-backend";
+          Group = "piped-backend";
+          DynamicUser = true;
+          RuntimeDirectory = "piped-backend";
+          WorkingDirectory = "%t/piped-backend"; # %t is the RuntimeDirectory root
+          LoadCredential = [ "databasePassword:${this.database.passwordFile}" ];
+        };
+        environment = this.settings;
+        # We can't pass the DB connection password directly and must therefore
+        # put it into a transient config file instead. The WokringDirectory is
+        # under the RuntimeDirectory which itself is in RAM and dies with the
+        # service. This isn't optimal as credentials cann still be evicted into
+        # swap but the service itself does not make any effort to secure the
+        # password either.
+        preStart = ''
+          cat << EOF > config.properties
+          hibernate.connection.url: jdbc:postgresql://${this.database.host}:${toString this.database.port}/${this.database.database}
+          hibernate.connection.driver_class: org.postgresql.Driver
+          hibernate.dialect: org.hibernate.dialect.PostgreSQLDialect
+          hibernate.connection.username: ${this.database.username}
+          hibernate.connection.password: $(cat $CREDENTIALS_DIRECTORY/databasePassword)
+          EOF
+        '';
+        script = ''
+          ${this.package}/bin/piped-backend
+        '';
+      };
+
+    services.nginx = lib.mkIf this.nginx.enable {
+      enable = true;
+      appendHttpConfig = ''
+        proxy_cache_path /tmp/pipedapi_cache levels=1:2 keys_zone=pipedapi:4m max_size=2g inactive=60m use_temp_path=off;
+      '';
+      virtualHosts.${this.nginx.domain} = {
+        locations."/" = {
+          proxyPass = "http://127.0.0.1:${toString this.port}";
+          extraConfig = ''
+            proxy_cache pipedapi;
+          '';
+        };
+        locations."/webhooks/pubsub" = {
+          proxyPass = "http://127.0.0.1:${toString this.port}";
+          extraConfig = ''
+            proxy_cache pipedapi;
+            ${this.nginx.pubsubExtraConfig}
+          '';
+        };
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    defelo
+    atemu
+  ];
+}
diff --git a/nixos/modules/services/web-apps/piped-frontend.nix b/nixos/modules/services/web-apps/piped-frontend.nix
new file mode 100644
index 000000000000..12169e17446d
--- /dev/null
+++ b/nixos/modules/services/web-apps/piped-frontend.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  this = config.services.piped.frontend;
+  inherit (config.services.piped) backend;
+  https =
+    domain: if lib.hasSuffix ".localhost" domain then "http://${domain}" else "https://${domain}";
+in
+{
+  options.services.piped.frontend = {
+    enable = lib.mkEnableOption "Piped Frontend";
+
+    package = lib.mkPackageOption pkgs "piped-frontend" { };
+
+    domain = lib.mkOption {
+      type = lib.types.str;
+      default = "piped.localhost";
+      description = ''
+        The domain Piped Frontend is reachable on.
+      '';
+    };
+
+    externalUrl = lib.mkOption {
+      type = lib.types.str;
+      example = "https://piped.example.com";
+      default = https this.domain;
+      defaultText = "The {option}`domain`";
+      description = ''
+        The external URL of Piped Frontend.
+      '';
+    };
+  };
+
+  config = lib.mkIf this.enable {
+    services.piped.backend.settings = {
+      FRONTEND_URL = this.externalUrl;
+    };
+
+    services.nginx = {
+      enable = true;
+      virtualHosts.${this.domain} = {
+        locations."/" = {
+          root = pkgs.runCommand "piped-frontend-patched" { } ''
+            cp -r ${this.package} $out
+            chmod -R +w $out
+            # This is terrible but it's the upstream-intended method for this
+            ${pkgs.gnused}/bin/sed -i 's|https://pipedapi.kavin.rocks|${backend.externalUrl}|g' $out/{opensearch.xml,assets/*}
+          '';
+          tryFiles = "$uri /index.html";
+        };
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    defelo
+    atemu
+  ];
+}
diff --git a/nixos/modules/services/web-apps/piped-proxy.nix b/nixos/modules/services/web-apps/piped-proxy.nix
new file mode 100644
index 000000000000..4bda698d64cc
--- /dev/null
+++ b/nixos/modules/services/web-apps/piped-proxy.nix
@@ -0,0 +1,139 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+
+let
+  this = config.services.piped.proxy;
+  https =
+    domain: if lib.hasSuffix ".localhost" domain then "http://${domain}" else "https://${domain}";
+in
+
+{
+  options.services.piped.proxy = {
+    enable = lib.mkEnableOption "Piped Proxy";
+
+    package = lib.mkPackageOption pkgs "piped-proxy" { };
+
+    address = lib.mkOption {
+      type = lib.types.str;
+      default = if this.nginx.enable then "127.0.0.1" else "0.0.0.0";
+      defaultText = lib.literalExpression ''if config.services.piped.proxy.nginx.enable then "127.0.0.1" else "0.0.0.0"'';
+      description = ''
+        The IP address Piped Proxy should bind to.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      example = 8001;
+      default = 28784;
+      description = ''
+        The port Piped Proxy should listen on.
+
+        To allow access from outside,
+        you can use either {option}`services.piped.proxy.nginx`
+        or add `config.services.piped.proxy.port` to {option}`networking.firewall.allowedTCPPorts`.
+      '';
+    };
+
+    externalUrl = lib.mkOption {
+      type = lib.types.str;
+      example = "https://pipedproxy.example.com";
+      default = https this.nginx.domain;
+      defaultText = "The {option}`nginx.domain`";
+      description = ''
+        The external URL of Piped Proxy.
+      '';
+    };
+
+    nginx = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to configure nginx as a reverse proxy for Piped Proxy.
+        '';
+      };
+
+      domain = lib.mkOption {
+        type = lib.types.str;
+        default = "pipedproxy.localhost";
+        description = ''
+          The domain Piped Proxy is reachable on.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf this.enable {
+    services.piped.backend.settings = {
+      PROXY_PART = this.externalUrl;
+    };
+
+    systemd.services.piped-proxy = {
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        User = "piped-proxy";
+        Group = "piped-proxy";
+        DynamicUser = true;
+      };
+      environment = {
+        BIND = "${this.address}:${toString this.port}";
+      };
+      script = ''
+        ${this.package}/bin/piped-proxy
+      '';
+    };
+
+    services.nginx = lib.mkIf this.nginx.enable {
+      enable = true;
+      virtualHosts.${this.nginx.domain} =
+        let
+          # Taken from https://github.com/TeamPiped/Piped-Docker/blob/main/template/ytproxy.conf
+          ytproxy = ''
+            proxy_buffering on;
+            proxy_buffers 1024 16k;
+            proxy_set_header X-Forwarded-For "";
+            proxy_set_header CF-Connecting-IP "";
+            proxy_hide_header "alt-svc";
+            sendfile on;
+            sendfile_max_chunk 512k;
+            tcp_nopush on;
+            aio threads=default;
+            aio_write on;
+            directio 16m;
+            proxy_hide_header Cache-Control;
+            proxy_hide_header etag;
+            proxy_http_version 1.1;
+            proxy_set_header Connection keep-alive;
+            proxy_max_temp_file_size 32m;
+            access_log off;
+          '';
+        in
+        {
+          locations."/" = {
+            proxyPass = "http://${this.address}:${toString this.port}";
+            extraConfig = ''
+              ${ytproxy}
+              add_header Cache-Control "public, max-age=604800";
+            '';
+          };
+          locations."~ (/videoplayback|/api/v4/|/api/manifest/)" = {
+            proxyPass = "http://${this.address}:${toString this.port}";
+            extraConfig = ''
+              ${ytproxy}
+              add_header Cache-Control private always;
+            '';
+          };
+        };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    defelo
+    atemu
+  ];
+}
diff --git a/nixos/modules/services/web-apps/piped.nix b/nixos/modules/services/web-apps/piped.nix
deleted file mode 100644
index be1d0a6cb2e1..000000000000
--- a/nixos/modules/services/web-apps/piped.nix
+++ /dev/null
@@ -1,367 +0,0 @@
-{
-  lib,
-  config,
-  pkgs,
-  ...
-}: let
-  cfg = config.services.piped;
-  https = domain: if lib.hasSuffix ".localhost" domain then "http://${domain}" else "https://${domain}";
-in {
-  options.services.piped = {
-    # TODO split into 3 separate modules?
-    frontend = {
-      enable = lib.mkEnableOption "Piped Frontend";
-
-      package = lib.mkPackageOption pkgs "piped-frontend" {};
-
-      domain = lib.mkOption {
-        type = lib.types.str;
-        default = "piped.localhost";
-        description = ''
-          The domain Piped Frontend is reachable on.
-        '';
-      };
-
-      externalUrl = lib.mkOption {
-        type = lib.types.str;
-        example = "https://piped.example.com";
-        default = https cfg.frontend.domain;
-        defaultText = "The {option}`domain`";
-        description = ''
-          The external URL of Piped Frontend.
-        '';
-      };
-    };
-
-    backend = {
-      enable = lib.mkEnableOption "Piped Backend";
-
-      package = lib.mkPackageOption pkgs "piped-backend" {};
-
-      database = {
-        createLocally = lib.mkEnableOption "create a local database with PostgreSQL" // lib.mkOption {
-          default = true;
-        };
-        host = lib.mkOption {
-          type = lib.types.str;
-          default = "127.0.0.1";
-          description = ''
-            The database host Piped should use.
-          '';
-        };
-
-        port = lib.mkOption {
-          type = lib.types.port;
-          default = config.services.postgresql.settings.port;
-          defaultText = lib.literalExpression "config.services.postgresql.settings.port";
-          description = ''
-            The database port Piped should use.
-
-            Defaults to the the default postgresql port.
-          '';
-        };
-
-        database = lib.mkOption {
-          type = lib.types.str;
-          default = "piped-backend";
-          description = ''
-            The database Piped should use.
-          '';
-        };
-
-        username = lib.mkOption {
-          type = lib.types.str;
-          default = "piped-backend";
-          description = ''
-            The database username Piped should use.
-          '';
-        };
-
-        passwordFile = lib.mkOption {
-          type = lib.types.path;
-          example = "/run/keys/db_password";
-          default = throw "You must specify a `passwordFile`.";
-          description = ''
-            Path to file containing the database password.
-          '';
-        };
-      };
-
-      port = lib.mkOption {
-        type = lib.types.port;
-        example = 8000;
-        default = 28769;
-        description = ''
-          The port Piped Backend should listen on.
-
-          To allow access from outside,
-          you can use either {option}`services.piped.backend.nginx`
-          or add `config.services.piped.backend.port` to {option}`networking.firewall.allowedTCPPorts`.
-        '';
-      };
-
-      settings = lib.mkOption {
-        type = lib.types.attrsOf lib.types.str;
-        description = ''
-          The settings Piped Backend should use.
-
-          See [config.properties](https://github.com/TeamPiped/Piped-Backend/blob/master/config.properties) for a list of all possible options.
-        '';
-      };
-
-      externalUrl = lib.mkOption {
-        type = lib.types.str;
-        example = "https://pipedapi.example.com";
-        default = https cfg.backend.nginx.domain;
-        defaultText = "The {option}`nginx.domain`";
-        description = ''
-          The external URL of Piped Backend.
-        '';
-      };
-
-      nginx = {
-        enable = lib.mkEnableOption "nginx as a reverse proxy for Piped Backend";
-
-        domain = lib.mkOption {
-          type = lib.types.str;
-          default = "pipedapi.localhost";
-          description = ''
-            The domain Piped Backend is reachable on.
-          '';
-        };
-
-        pubsubExtraConfig = lib.mkOption {
-          type = lib.types.str;
-          default = "";
-          example = "allow all;";
-          description = ''
-            Nginx extra config for the `/webhooks/pubsub` route.
-          '';
-        };
-      };
-    };
-
-    proxy = {
-      enable = lib.mkEnableOption "Piped Proxy";
-
-      package = lib.mkPackageOption pkgs "piped-proxy" {};
-
-      address = lib.mkOption {
-        type = lib.types.str;
-        default =
-          if cfg.proxy.nginx.enable
-          then "127.0.0.1"
-          else "0.0.0.0";
-        defaultText = lib.literalExpression ''if config.services.piped.proxy.nginx.enable then "127.0.0.1" else "0.0.0.0"'';
-        description = ''
-          The IP address Piped Proxy should bind to.
-        '';
-      };
-
-      port = lib.mkOption {
-        type = lib.types.port;
-        example = 8001;
-        default = 28784;
-        description = ''
-          The port Piped Proxy should listen on.
-
-          To allow access from outside,
-          you can use either {option}`services.piped.proxy.nginx`
-          or add `config.services.piped.proxy.port` to {option}`networking.firewall.allowedTCPPorts`.
-        '';
-      };
-
-      externalUrl = lib.mkOption {
-        type = lib.types.str;
-        example = "https://pipedproxy.example.com";
-        default = https cfg.proxy.nginx.domain;
-        defaultText = "The {option}`nginx.domain`";
-        description = ''
-          The external URL of Piped Proxy.
-        '';
-      };
-
-      nginx = {
-        enable = lib.mkOption {
-          type = lib.types.bool;
-          default = false;
-          description = ''
-            Whether to configure nginx as a reverse proxy for Piped Proxy.
-          '';
-        };
-
-        domain = lib.mkOption {
-          type = lib.types.str;
-          default = "pipedproxy.localhost";
-          description = ''
-            The domain Piped Proxy is reachable on.
-          '';
-        };
-      };
-    };
-  };
-
-  config = let
-    frontendConfig = lib.mkIf cfg.frontend.enable {
-      services.nginx = {
-        enable = true;
-        virtualHosts.${cfg.frontend.domain} = {
-          locations."/" = {
-            root = pkgs.runCommand "piped-frontend-patched" {} ''
-              cp -r ${cfg.frontend.package} $out
-              chmod -R +w $out
-              # This is terrible but it's the upstream-intended method for this
-              ${pkgs.gnused}/bin/sed -i 's|https://pipedapi.kavin.rocks|${cfg.backend.externalUrl}|g' $out/{opensearch.xml,assets/*}
-            '';
-            tryFiles = "$uri /index.html";
-          };
-        };
-      };
-    };
-
-    backendConfig = lib.mkIf cfg.backend.enable {
-      services.piped.backend = {
-        # TODO should be freeform attr defaults
-        settings = {
-          PORT = toString cfg.backend.port;
-          PROXY_PART = cfg.proxy.externalUrl;
-          API_URL = cfg.backend.externalUrl;
-          FRONTEND_URL = cfg.frontend.externalUrl;
-        };
-      };
-
-      services.postgresql = lib.mkIf cfg.backend.database.createLocally {
-        enable = true;
-        enableTCPIP = true; # Java can't talk postgres via UNIX sockets...
-        ensureDatabases = [ "piped-backend" ];
-        ensureUsers = [
-          {
-            name = "piped-backend";
-            ensureDBOwnership = true;
-            inherit (cfg.backend.database) passwordFile;
-          }
-        ];
-      };
-
-      systemd.services.piped-backend = let
-        databaseServices = lib.mkIf cfg.backend.database.createLocally [
-          "postgresql.service"
-        ];
-      in {
-        after = databaseServices;
-        bindsTo = databaseServices;
-        wantedBy = ["multi-user.target"];
-        serviceConfig = {
-          User = "piped-backend";
-          Group = "piped-backend";
-          DynamicUser = true;
-          RuntimeDirectory = "piped-backend";
-          WorkingDirectory = "%t/piped-backend"; # %t is the RuntimeDirectory root
-          LoadCredential = ["databasePassword:${cfg.backend.database.passwordFile}"];
-        };
-        environment = cfg.backend.settings;
-        # We can't pass the DB connection password directly and must therefore
-        # put it into a transient config file instead. The WokringDirectory is
-        # under the RuntimeDirectory which itself is in RAM and dies with the
-        # service. This isn't optimal as credentials cann still be evicted into
-        # swap but the service itself does not make any effort to secure the
-        # password either.
-        preStart = ''
-          cat << EOF > config.properties
-          hibernate.connection.url: jdbc:postgresql://${cfg.backend.database.host}:${toString cfg.backend.database.port}/${cfg.backend.database.database}
-          hibernate.connection.driver_class: org.postgresql.Driver
-          hibernate.dialect: org.hibernate.dialect.PostgreSQLDialect
-          hibernate.connection.username: ${cfg.backend.database.username}
-          hibernate.connection.password: $(cat $CREDENTIALS_DIRECTORY/databasePassword)
-          EOF
-        '';
-        script = ''
-          ${cfg.backend.package}/bin/piped-backend
-        '';
-      };
-
-      services.nginx = lib.mkIf cfg.backend.nginx.enable {
-        enable = true;
-        appendHttpConfig = ''
-          proxy_cache_path /tmp/pipedapi_cache levels=1:2 keys_zone=pipedapi:4m max_size=2g inactive=60m use_temp_path=off;
-        '';
-        virtualHosts.${cfg.backend.nginx.domain} = {
-          locations."/" = {
-            proxyPass = "http://127.0.0.1:${toString cfg.backend.port}";
-            extraConfig = ''
-              proxy_cache pipedapi;
-            '';
-          };
-          locations."/webhooks/pubsub" = {
-            proxyPass = "http://127.0.0.1:${toString cfg.backend.port}";
-            extraConfig = ''
-              proxy_cache pipedapi;
-              ${cfg.backend.nginx.pubsubExtraConfig}
-            '';
-          };
-        };
-      };
-    };
-
-    proxyConfig = lib.mkIf cfg.proxy.enable {
-      systemd.services.piped-proxy = {
-        wantedBy = ["multi-user.target"];
-        serviceConfig = {
-          User = "piped-proxy";
-          Group = "piped-proxy";
-          DynamicUser = true;
-        };
-        environment = {
-          BIND = "${cfg.proxy.address}:${toString cfg.proxy.port}";
-        };
-        script = ''
-          ${cfg.proxy.package}/bin/piped-proxy
-        '';
-      };
-
-      services.nginx = lib.mkIf cfg.proxy.nginx.enable {
-        enable = true;
-        virtualHosts.${cfg.proxy.nginx.domain} = let
-          # Taken from https://github.com/TeamPiped/Piped-Docker/blob/main/template/ytproxy.conf
-          ytproxy = ''
-            proxy_buffering on;
-            proxy_buffers 1024 16k;
-            proxy_set_header X-Forwarded-For "";
-            proxy_set_header CF-Connecting-IP "";
-            proxy_hide_header "alt-svc";
-            sendfile on;
-            sendfile_max_chunk 512k;
-            tcp_nopush on;
-            aio threads=default;
-            aio_write on;
-            directio 16m;
-            proxy_hide_header Cache-Control;
-            proxy_hide_header etag;
-            proxy_http_version 1.1;
-            proxy_set_header Connection keep-alive;
-            proxy_max_temp_file_size 32m;
-            access_log off;
-          '';
-        in {
-          locations."/" = {
-            proxyPass = "http://${cfg.proxy.address}:${toString cfg.proxy.port}";
-            extraConfig = ''
-              ${ytproxy}
-              add_header Cache-Control "public, max-age=604800";
-            '';
-          };
-          locations."~ (/videoplayback|/api/v4/|/api/manifest/)" = {
-            proxyPass = "http://${cfg.proxy.address}:${toString cfg.proxy.port}";
-            extraConfig = ''
-              ${ytproxy}
-              add_header Cache-Control private always;
-            '';
-          };
-        };
-      };
-    };
-  in
-    lib.mkMerge [frontendConfig backendConfig proxyConfig];
-
-  meta.maintainers = with lib.maintainers; [defelo];
-}

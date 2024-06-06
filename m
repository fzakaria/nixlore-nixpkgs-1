From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/piped: init module
Date: Thu, 06 Jun 2024 20:05:37 +0000
Message-ID: <317817.patch.9ec3a1b572c9@nixpkgs.nixlore.dev>
In-Reply-To: <317817@nixpkgs.nixlore.dev>
References: <317817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317817/commits/9ec3a1b572c98a85a7ab3a11c96ae756275811d2
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/piped.nix     | 386 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/piped.nix                         |  84 ++++
 pkgs/by-name/pi/piped-backend/package.nix     |   5 +
 pkgs/by-name/pi/piped-proxy/package.nix       |   5 +
 pkgs/by-name/pi/piped/package.nix             |   5 +
 8 files changed, 489 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/piped.nix
 create mode 100644 nixos/tests/piped.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 984862d5af9e..306c598fca90 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -15,6 +15,8 @@
   for LLMs. Available as [services.open-webui](#opt-services.open-webui.enable)
   service.
 
+- [Piped](https://github.com/TeamPiped/Piped/), an alternative privacy-friendly YouTube frontend which is efficient by design. Available as [services.piped](options.html#opt-services.piped).
+
 - [Quickwit](https://quickwit.io), sub-second search & analytics engine on cloud storage. Available as [services.quickwit](options.html#opt-services.quickwit).
 
 - [Flood](https://flood.js.org/), a beautiful WebUI for various torrent clients. Available as [services.flood](options.html#opt-services.flood).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3cfdd943b35b..c5fcb71609ed 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1433,6 +1433,7 @@
   ./services/web-apps/phylactery.nix
   ./services/web-apps/photoprism.nix
   ./services/web-apps/pict-rs.nix
+  ./services/web-apps/piped.nix
   ./services/web-apps/plantuml-server.nix
   ./services/web-apps/plausible.nix
   ./services/web-apps/powerdns-admin.nix
diff --git a/nixos/modules/services/web-apps/piped.nix b/nixos/modules/services/web-apps/piped.nix
new file mode 100644
index 000000000000..c03f6a1dce9d
--- /dev/null
+++ b/nixos/modules/services/web-apps/piped.nix
@@ -0,0 +1,386 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}: let
+  cfg = config.services.piped;
+in {
+  options.services.piped = {
+    frontend = {
+      enable = lib.mkEnableOption "Piped Frontend";
+
+      package = lib.mkPackageOption pkgs "piped" {};
+
+      domain = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          The domain Piped Frontend is reachable on.
+        '';
+      };
+
+      externalUrl = lib.mkOption {
+        type = lib.types.str;
+        example = "https://piped.example.com";
+        description = ''
+          The external URL of Piped Frontend.
+        '';
+      };
+    };
+
+    backend = {
+      enable = lib.mkEnableOption "Piped Backend";
+
+      package = lib.mkPackageOption pkgs "piped-backend" {};
+
+      database = {
+        createLocally = lib.mkOption {
+          type = lib.types.bool;
+          default = true;
+          description = ''
+            Whether to create a local database with PostgreSQL.
+          '';
+        };
+
+        host = lib.mkOption {
+          type = lib.types.str;
+          default = "127.0.0.1";
+          description = ''
+            The database host Piped should use.
+          '';
+        };
+
+        port = lib.mkOption {
+          type = lib.types.port;
+          default = config.services.postgresql.settings.port;
+          defaultText = lib.literalExpression "config.services.postgresql.settings.port";
+          description = ''
+            The database port Piped should use.
+
+            Defaults to the the default postgresql port.
+          '';
+        };
+
+        database = lib.mkOption {
+          type = lib.types.str;
+          default = "piped";
+          description = ''
+            The database Piped should use.
+          '';
+        };
+
+        username = lib.mkOption {
+          type = lib.types.str;
+          default = "piped";
+          description = ''
+            The database username Piped should use.
+          '';
+        };
+
+        passwordFile = lib.mkOption {
+          type = lib.types.str;
+          example = "/run/keys/db_password";
+          description = ''
+            Path to file containing the database password.
+          '';
+        };
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        example = 8000;
+        description = ''
+          The port Piped Backend should listen on.
+
+          To allow access from outside,
+          you can use either {option}`services.piped.backend.nginx`
+          or add `config.services.piped.backend.port` to {option}`networking.firewall.allowedTCPPorts`.
+        '';
+      };
+
+      settings = lib.mkOption {
+        type = lib.types.attrsOf lib.types.str;
+        description = ''
+          The settings Piped Backend should use.
+
+          See [config.properties](https://github.com/TeamPiped/Piped-Backend/blob/master/config.properties) for a list of all possible options.
+        '';
+      };
+
+      externalUrl = lib.mkOption {
+        type = lib.types.str;
+        example = "https://pipedapi.example.com";
+        description = ''
+          The external URL of Piped Backend.
+        '';
+      };
+
+      nginx = {
+        enable = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = ''
+            Whether to configure nginx as a reverse proxy for Piped Backend.
+          '';
+        };
+
+        domain = lib.mkOption {
+          type = lib.types.str;
+          description = ''
+            The domain Piped Backend is reachable on.
+          '';
+        };
+
+        pubsubExtraConfig = lib.mkOption {
+          type = lib.types.str;
+          default = "";
+          example = "allow all;";
+          description = ''
+            Nginx extra config for the `/webhooks/pubsub` route.
+          '';
+        };
+      };
+    };
+
+    proxy = {
+      enable = lib.mkEnableOption "Piped Proxy";
+
+      package = lib.mkPackageOption pkgs "piped-proxy" {};
+
+      address = lib.mkOption {
+        type = lib.types.str;
+        default =
+          if cfg.proxy.nginx.enable
+          then "127.0.0.1"
+          else "0.0.0.0";
+        defaultText = lib.literalExpression ''if config.services.piped.proxy.nginx.enable then "127.0.0.1" else "0.0.0.0"'';
+        description = ''
+          The IP address Piped Proxy should bind to.
+        '';
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        example = 8001;
+        description = ''
+          The port Piped Proxy should listen on.
+
+          To allow access from outside,
+          you can use either {option}`services.piped.proxy.nginx`
+          or add `config.services.piped.proxy.port` to {option}`networking.firewall.allowedTCPPorts`.
+        '';
+      };
+
+      externalUrl = lib.mkOption {
+        type = lib.types.str;
+        example = "https://pipedproxy.example.com";
+        description = ''
+          The external URL of Piped Proxy.
+        '';
+      };
+
+      nginx = {
+        enable = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = ''
+            Whether to configure nginx as a reverse proxy for Piped Proxy.
+          '';
+        };
+
+        domain = lib.mkOption {
+          type = lib.types.str;
+          description = ''
+            The domain Piped Proxy is reachable on.
+          '';
+        };
+      };
+    };
+  };
+
+  config = let
+    frontendConfig = lib.mkIf cfg.frontend.enable {
+      services.piped.frontend.externalUrl = lib.mkDefault "https://${cfg.frontend.domain}";
+
+      services.nginx = {
+        enable = true;
+        virtualHosts.${cfg.frontend.domain} = {
+          locations."/" = {
+            root = pkgs.runCommand "piped-frontend-patched" {} ''
+              cp -r ${cfg.frontend.package} $out
+              chmod -R +w $out
+              ${pkgs.gnused}/bin/sed -i 's|https://pipedapi.kavin.rocks|${cfg.backend.externalUrl}|g' $out/{opensearch.xml,assets/*}
+            '';
+            tryFiles = "$uri /index.html";
+          };
+        };
+      };
+    };
+
+    backendConfig = lib.mkIf cfg.backend.enable {
+      services.piped.backend = {
+        externalUrl = lib.mkIf cfg.backend.nginx.enable (lib.mkDefault "https://${cfg.backend.nginx.domain}");
+
+        settings = {
+          PORT = toString cfg.backend.port;
+          PROXY_PART = cfg.proxy.externalUrl;
+          API_URL = cfg.backend.externalUrl;
+          FRONTEND_URL = cfg.frontend.externalUrl;
+        };
+      };
+
+      services.postgresql = lib.mkIf cfg.backend.database.createLocally {
+        enable = true;
+        enableTCPIP = true;
+      };
+
+      systemd.services.pipedPostgreSQLInit = lib.mkIf cfg.backend.database.createLocally {
+        after = ["postgresql.service"];
+        before = ["piped-backend.service"];
+        bindsTo = ["postgresql.service"];
+        path = [config.services.postgresql.package];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          User = "postgres";
+          Group = "postgres";
+          LoadCredential = ["databasePassword:${cfg.backend.database.passwordFile}"];
+        };
+        script = ''
+          set -o errexit -o pipefail -o nounset -o errtrace
+          shopt -s inherit_errexit
+
+          create_role="$(mktemp)"
+          trap 'rm -f "$create_role"' EXIT
+
+          # Read the password from the credentials directory and
+          # escape any single quotes by adding additional single
+          # quotes after them, following the rules laid out here:
+          # https://www.postgresql.org/docs/current/sql-syntax-lexical.html#SQL-SYNTAX-CONSTANTS
+          db_password="$(<"$CREDENTIALS_DIRECTORY/databasePassword")"
+          db_password="''${db_password//\'/\'\'}"
+
+          echo "CREATE ROLE \"${cfg.backend.database.username}\" WITH LOGIN PASSWORD '$db_password' CREATEDB" > "$create_role"
+          psql -tAc "SELECT 1 FROM pg_roles WHERE rolname='${cfg.backend.database.username}'" | grep -q 1 || psql -tA --file="$create_role"
+          psql -tAc "SELECT 1 FROM pg_database WHERE datname = '${cfg.backend.database.database}'" | grep -q 1 || psql -tAc 'CREATE DATABASE "${cfg.backend.database.database}" OWNER "${cfg.backend.database.username}"'
+        '';
+      };
+
+      systemd.services.piped-backend = let
+        databaseServices = lib.optionals cfg.backend.database.createLocally [
+          "pipedPostgreSQLInit.service"
+          "postgresql.service"
+        ];
+      in {
+        after = databaseServices;
+        bindsTo = databaseServices;
+        wantedBy = ["multi-user.target"];
+        serviceConfig = {
+          User = "piped-backend";
+          Group = "piped-backend";
+          DynamicUser = true;
+          RuntimeDirectory = "piped-backend";
+          WorkingDirectory = "/run/piped-backend";
+          LoadCredential = ["databasePassword:${cfg.backend.database.passwordFile}"];
+        };
+        environment = cfg.backend.settings;
+        preStart = ''
+          cat << EOF > config.properties
+          hibernate.connection.url: jdbc:postgresql://${cfg.backend.database.host}:${toString cfg.backend.database.port}/${cfg.backend.database.database}
+          hibernate.connection.driver_class: org.postgresql.Driver
+          hibernate.dialect: org.hibernate.dialect.PostgreSQLDialect
+          hibernate.connection.username: ${cfg.backend.database.username}
+          hibernate.connection.password: $(cat $CREDENTIALS_DIRECTORY/databasePassword)
+          EOF
+        '';
+        script = ''
+          ${cfg.backend.package}/bin/piped-backend
+        '';
+      };
+
+      services.nginx = lib.mkIf cfg.backend.nginx.enable {
+        enable = true;
+        appendHttpConfig = ''
+          proxy_cache_path /tmp/pipedapi_cache levels=1:2 keys_zone=pipedapi:4m max_size=2g inactive=60m use_temp_path=off;
+        '';
+        virtualHosts.${cfg.backend.nginx.domain} = {
+          locations."/" = {
+            proxyPass = "http://127.0.0.1:${toString cfg.backend.port}";
+            extraConfig = ''
+              proxy_cache pipedapi;
+            '';
+          };
+          locations."/webhooks/pubsub" = {
+            proxyPass = "http://127.0.0.1:${toString cfg.backend.port}";
+            extraConfig = ''
+              proxy_cache pipedapi;
+              ${cfg.backend.nginx.pubsubExtraConfig}
+            '';
+          };
+        };
+      };
+    };
+
+    proxyConfig = lib.mkIf cfg.proxy.enable {
+      services.piped.proxy.externalUrl = lib.mkIf cfg.proxy.nginx.enable (lib.mkDefault "https://${cfg.proxy.nginx.domain}");
+
+      systemd.services.piped-proxy = {
+        wantedBy = ["multi-user.target"];
+        serviceConfig = {
+          User = "piped-proxy";
+          Group = "piped-proxy";
+          DynamicUser = true;
+        };
+        environment = {
+          BIND = "${cfg.proxy.address}:${toString cfg.proxy.port}";
+        };
+        script = ''
+          ${cfg.proxy.package}/bin/piped-proxy
+        '';
+      };
+
+      services.nginx = lib.mkIf cfg.proxy.nginx.enable {
+        enable = true;
+        virtualHosts.${cfg.proxy.nginx.domain} = let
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
+        in {
+          locations."/" = {
+            proxyPass = "http://${cfg.proxy.address}:${toString cfg.proxy.port}";
+            extraConfig = ''
+              ${ytproxy}
+              add_header Cache-Control "public, max-age=604800";
+            '';
+          };
+          locations."~ (/videoplayback|/api/v4/|/api/manifest/)" = {
+            proxyPass = "http://${cfg.proxy.address}:${toString cfg.proxy.port}";
+            extraConfig = ''
+              ${ytproxy}
+              add_header Cache-Control private always;
+            '';
+          };
+        };
+      };
+    };
+  in
+    lib.mkMerge [frontendConfig backendConfig proxyConfig];
+
+  meta.maintainers = with lib.maintainers; [defelo];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d16b747bfa95..7cd665b666f4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -741,6 +741,7 @@ in {
   phylactery = handleTest ./web-apps/phylactery.nix {};
   pict-rs = handleTest ./pict-rs.nix {};
   pinnwand = handleTest ./pinnwand.nix {};
+  piped = handleTest ./piped.nix {};
   plantuml-server = handleTest ./plantuml-server.nix {};
   plasma-bigscreen = handleTest ./plasma-bigscreen.nix {};
   plasma5 = handleTest ./plasma5.nix {};
diff --git a/nixos/tests/piped.nix b/nixos/tests/piped.nix
new file mode 100644
index 000000000000..4a30dbb6258c
--- /dev/null
+++ b/nixos/tests/piped.nix
@@ -0,0 +1,84 @@
+import ./make-test-python.nix ({pkgs, ...}: {
+  name = "piped";
+
+  meta = {
+    maintainers = with pkgs.lib.maintainers; [defelo];
+  };
+
+  nodes = {
+    machine = {
+      config,
+      lib,
+      pkgs,
+      ...
+    }: {
+      services.piped = {
+        frontend = rec {
+          enable = true;
+          domain = "piped.example.com";
+          externalUrl = "http://${domain}";
+        };
+
+        backend = rec {
+          enable = true;
+          database.passwordFile = builtins.toFile "db-password" "correct horse battery staple";
+          port = 8000;
+          nginx = {
+            enable = true;
+            domain = "pipedapi.example.com";
+          };
+          externalUrl = "http://${nginx.domain}";
+        };
+
+        proxy = rec {
+          enable = true;
+          port = 8001;
+          nginx = {
+            enable = true;
+            domain = "pipedproxy.example.com";
+          };
+          externalUrl = "http://${nginx.domain}";
+        };
+      };
+
+      networking.hosts."127.0.0.1" = [
+        "piped.example.com"
+        "pipedapi.example.com"
+        "pipedproxy.example.com"
+      ];
+    };
+  };
+
+  testScript = ''
+    from pathlib import Path
+    import json
+    import re
+
+    machine.start()
+
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_open_port(80)
+    machine.succeed("curl -s http://piped.example.com/ | grep '<title>Piped</title>'")
+
+    asset = next(
+      x for x in Path("${pkgs.piped}/assets").iterdir()
+      if re.match(r"index-[a-zA-Z0-9_]+\.js", x.name)
+      and "pipedapi.kavin.rocks" in x.read_text()
+    )
+    status, content = machine.execute(f"curl -s http://piped.example.com/assets/{asset.name}")
+    assert status == 0
+    assert "http://pipedapi.example.com" in content
+
+    machine.wait_for_unit("piped-backend.service")
+    machine.wait_for_open_port(8000)
+    status, output = machine.execute("curl -s http://pipedapi.example.com/config")
+    assert status == 0
+    assert json.loads(output)["imageProxyUrl"] == "http://pipedproxy.example.com"
+
+    machine.wait_for_unit("piped-proxy.service")
+    machine.wait_for_open_port(8001)
+    status, content = machine.execute("curl -s http://pipedproxy.example.com/")
+    assert status == 0
+    assert content.strip() == "No host provided"
+  '';
+})
diff --git a/pkgs/by-name/pi/piped-backend/package.nix b/pkgs/by-name/pi/piped-backend/package.nix
index 691008d256fe..54ae7553b8b4 100644
--- a/pkgs/by-name/pi/piped-backend/package.nix
+++ b/pkgs/by-name/pi/piped-backend/package.nix
@@ -6,6 +6,7 @@
   gradle,
   perl,
   makeWrapper,
+  nixosTests,
 }: let
   pname = "piped-backend";
   version = "0-unstable-2024-07-11";
@@ -82,6 +83,10 @@ in
         --add-flags "-jar $out/share/piped-backend.jar"
     '';
 
+    passthru.tests = {
+      piped = nixosTests.piped;
+    };
+
     meta = {
       description = "The core component behind Piped, and other alternative frontends";
       homepage = "https://github.com/TeamPiped/Piped-Backend";
diff --git a/pkgs/by-name/pi/piped-proxy/package.nix b/pkgs/by-name/pi/piped-proxy/package.nix
index 584c7558ffeb..fdd69b04dc4a 100644
--- a/pkgs/by-name/pi/piped-proxy/package.nix
+++ b/pkgs/by-name/pi/piped-proxy/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nixosTests,
 }:
 rustPlatform.buildRustPackage {
   pname = "piped-proxy";
@@ -16,6 +17,10 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-d13I/YBbyms6MoXXcKkE6P3n9Tu7I2X1HP0eZHlhbuI=";
 
+  passthru.tests = {
+    piped = nixosTests.piped;
+  };
+
   meta = {
     description = "A proxy for Piped written in Rust";
     homepage = "https://github.com/TeamPiped/piped-proxy";
diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
index e9998198249a..d89499fdfdb2 100644
--- a/pkgs/by-name/pi/piped/package.nix
+++ b/pkgs/by-name/pi/piped/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nodejs,
   pnpm,
+  nixosTests,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "piped";
@@ -31,6 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r dist/ $out
   '';
 
+  passthru.tests = {
+    piped = nixosTests.piped;
+  };
+
   meta = {
     description = "An alternative privacy-friendly YouTube frontend which is efficient by design";
     homepage = "https://github.com/TeamPiped/Piped";

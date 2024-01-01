From: "Doosty" <Doosty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache Guacamole Extensions
Date: Mon, 01 Jan 2024 13:49:01 +0000
Message-ID: <278067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278067
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Extensions need to be manually installed, there is no existing module to enable them easily.

## Proposal

Add documentation on how to install them or create packages&modules to handle all existing extensions.

## My current way of installing them

If anyone is interested how to install two extensions which i believe should be already included by default (postgres and oidc auth), can look at the following:
```nix
# NOTES:
# - this will install pgsql and oidc auth extensions, import the base pgsql schema and create user guacadmin:guacadmin
# - to ensure a clean state wipe `/tomcat/webapps/guacamole` and clear out the pgsql database, but make sure it exists
# - oidc auth has a tiny 'Sign in with OpenID' button at the bottom left of the login page
# - for viewing logs use `sudo watch -n 2 tail -n 20 /var/tomcat/logs/catalina.out`

{ config, pkgs, ... }:
let
  app = "guacamole";
  guacVer = config.services.guacamole-client.package.version;
  pgsqlVer = "42.7.1"; # https://jdbc.postgresql.org/download/#latest-versions

  pgsqlDriverSrc = pkgs.fetchurl {
    url = "https://jdbc.postgresql.org/download/postgresql-${pgsqlVer}.jar";
    sha256 = "sha256-SbupwyANT2Suc5A9Vs4b0Jx0UX3+May0R0VQa0/O3lM=";
  };

  pgsqlExtension = pkgs.stdenv.mkDerivation {
    name = "guacamole-auth-jdbc-postgresql-${guacVer}";
    src = pkgs.fetchurl {
      url = "https://dlcdn.apache.org/guacamole/${guacVer}/binary/guacamole-auth-jdbc-${guacVer}.tar.gz";
      sha256 = "sha256-9Fc2so62ZHt+sNK0gzHhLlpDJmH2ERW2PRoFpb0gJE0=";
    };
    phases = "unpackPhase installPhase";
    unpackPhase = ''
      tar -xzf $src
    '';
    installPhase = ''
      mkdir -p $out
      cp -r guacamole-auth-jdbc-${guacVer}/postgresql/* $out
    '';
  };

  oidcExtension = pkgs.stdenv.mkDerivation {
    name = "guacamole-auth-sso-openid-${guacVer}";
    src = pkgs.fetchurl {
      url = "https://dlcdn.apache.org/guacamole/${guacVer}/binary/guacamole-auth-sso-${guacVer}.tar.gz";
      sha256 = "sha256-2Kptu0yRBPbF+reEOyO1DDK4RPZ8lTTjFrjQ5d+M/Oo=";
    };
    phases = "unpackPhase installPhase";
    unpackPhase = ''
      tar -xzf $src
    '';
    installPhase = ''
      mkdir -p $out
      cp guacamole-auth-sso-${guacVer}/openid/guacamole-auth-sso-openid-${guacVer}.jar $out
    '';
  };

  psql = "${pkgs.postgresql}/bin/psql";
  cat = "${pkgs.coreutils-full}/bin/cat";
in
{
  imports = [ ./config-traefik.nix ];

  services.guacamole-client = {
    enable = true;
    enableWebserver = true;
    package = pkgs.guacamole-client;
    settings = {
      guacd-hostname = "192.168.12.241";
      guacd-port = 4822;
      domain = "echoinstruments.eu";
      extension-priority = "*, openid";
      postgresql-hostname = "localhost";
      postgresql-database = app;
      postgresql-username = app;
      postgresql-password = "";
      openid-authorization-endpoint = "https://authentik.mydomain.eu/application/o/authorize/";
      openid-client-id = "redacted";
      openid-issuer = "https://authentik.mydomain.eu/application/o/guacamole-remote-desktop/";
      openid-jwks-endpoint = "https://authentik.mydomain.eu/application/o/guacamole-remote-desktop/jwks/";
      openid-redirect-uri = "https://guacamole.echoinstruments.eu/";
    };
  };

  environment.etc."guacamole/extensions/guacamole-auth-sso-openid-${guacVer}.jar".source =
    "${oidcExtension}/guacamole-auth-sso-openid-${guacVer}.jar";

  environment.etc."guacamole/lib/postgresql-${pgsqlVer}.jar".source = pgsqlDriverSrc;

  environment.etc."guacamole/extensions/guacamole-auth-jdbc-postgresql-${guacVer}.jar".source =
    "${pgsqlExtension}/guacamole-auth-jdbc-postgresql-${guacVer}.jar";
    
  systemd.services."guacamole-pgsql-schema-import" = {
    enable = true;
    requires = [ "postgresql.service" ];
    after = [ "postgresql.service" ];
    wantedBy = [ "tomcat.service" "multi-user.target" ]; # ??
    script = ''
        echo "[guacamole-bootstrapper] Info: checking if database '${app}' exists but is empty..."
        output=$(${psql} -U ${app} -c "\dt" 2>&1)
        if [[ $output == "Did not find any relations." ]]; then
          echo "[guacamole-bootstrapper] Info: installing guacamole postgres database schema..."
          ${cat} ${pgsqlExtension}/schema/*.sql | ${psql} -U ${app} -d ${app} -f -
        fi
    '';
  };

  services.postgresql = {
    enableTCPIP = true;
    port = 5432;
    authentication = pkgs.lib.mkOverride 10 ''
      #type database  DBuser  auth-method
      local all       all     trust
      #type database DBuser origin-address auth-method
      host  all      all    127.0.0.1/32   trust
    '';
    ensureDatabases = [
      app
    ];
    ensureUsers = [
      {
        name = app;
        ensureDBOwnership = true; # same name db
      }
    ];
  };

  systemd.services."tomcat" = {
    requires = [ "postgresql.service" ];
    after = [ "postgresql.service" ];
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278067

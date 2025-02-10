From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Mon, 10 Feb 2025 01:22:55 +0000
Message-ID: <380249.c2646726959@nixpkgs.nixlore.dev>
In-Reply-To: <380249@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#issuecomment-2646726959
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a WIP Umami module that may be of some interest:

module.nix
```nix
{ config, lib, pkgs, ... }:

# See:
# - <https://umami.is>
# - <https://github.com/jonaharagon/caddy-umami>

let
  umami-pkg = pkgs.callPackage ../packages/umami.nix { };
  cfg = config.services.umami;
  createDb = cfg.database.createLocally && cfg.database.host == null;
  postgresqlPkg = if config.services.postgresql.enable then config.services.postgresql.package else pkgs.postgresql;
in {
  options.services.umami = {
    enable = lib.mkEnableOption "Umami analytics";
    package = lib.mkOption {
      type = pkgs.lib.types.package;
      default = umami-pkg;
      description = "The umami package to use";
    };
    user = lib.mkOption {
      type = lib.types.str;
      default = "umami";
      description = lib.mdDoc "The user to run the umami service as";
    };
    group = lib.mkOption {
      type = lib.types.str;
      default = "umami";
      description = lib.mdDoc "Primary group of the umami user";
    };
    database = {
      name = lib.mkOption {
        type = lib.types.str;
        default = "umami";
        description = lib.mdDoc "The name of the umami database";
      };
      host = lib.mkOption {
        type = with lib.types; nullOr str;
        default = null;
        description = ''
          Umami database hostname. `null` means
          “prefer local unix socket connection”.
        '';
      };
      createLocally = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = lib.mdDoc "Whether to create the umami database";
      };
    };
  };

  config = lib.mkIf cfg.enable {
    systemd.services.umami = {
      description = "Umami analytics";
      after = [ "network-online.target" "postgresql.service" "umami-postgres-setup.service" ];
      bindsTo =
        lib.optionals (cfg.database.host == null) [
          "postgresql.service"
          "umami-postgres-setup.service"
        ];
      wants = [ "network-online.target" ];
      wantedBy = [ "multi-user.target" ];
      environment = {
        PORT = toString config.site.apps.umami.port;
        DATABASE_URL = "postgresql://${cfg.user}@localhost/umami?host=/run/postgresql";
        PRISMA_SCHEMA_ENGINE_BINARY = "${pkgs.prisma-engines}/bin/schema-engine";
        PRISMA_QUERY_ENGINE_BINARY = "${pkgs.prisma-engines}/bin/query-engine";
        PRISMA_QUERY_ENGINE_LIBRARY = "${pkgs.prisma-engines}/lib/libquery_engine.node";
        PRISMA_INTROSPECTION_ENGINE_BINARY = "${pkgs.prisma-engines}/bin/introspection-engine";
        PRISMA_FMT_BINARY = "${pkgs.prisma-engines}/bin/prisma-fmt";
      };
      path = with pkgs; [
        cfg.package
        openssl
        prisma-engines
        postgresqlPkg
      ];
      serviceConfig = {
        DynamicUser = true;
        User = cfg.user;
        ExecStartPre = [
          "${cfg.package}/node_modules/.bin/prisma migrate deploy"
          "${cfg.package}/node_modules/.bin/prisma db seed"
        ];
        ExecStart = "${cfg.package}/node_modules/.bin/next start -p $PORT";
        StateDirectory = "umami";
        StandardOutput = "journal";
      };
    };

    users.users = lib.optionalAttrs (cfg.user == "umami") {
      umami = {
        isSystemUser = true;
        group = cfg.group;
      };
    };

    users.groups = lib.optionalAttrs (cfg.group == "umami") {
      umami = { };
    };

    services.postgresql = lib.mkIf createDb {
      enable = true;
      ensureUsers = [ { name = cfg.user; } ];
    };

    systemd.services.umami-postgres-setup = lib.mkIf createDb {
      description = "Umami analytics PostgreSQL setup";
      after = [ "postgresql.service" ];
      requires = [ "postgresql.service" ];
      bindsTo = [ "postgresql.service" ];
      wantedBy = [ "umami.service" ];
      partOf = [ "umami.service" ];
      path = [ postgresqlPkg ];
      script = ''
        set -o errexit -o pipefail -o nounset -o errtrace
        shopt -s inherit_errexit

        psql -tAc "SELECT 1 FROM pg_database WHERE datname = '${cfg.database.name}'" | grep -q 1 || psql -tAc 'CREATE DATABASE "${cfg.database.name}" OWNER "${cfg.user}"'
        psql '${cfg.database.name}' -tAc "CREATE EXTENSION IF NOT EXISTS pg_trgm"
        psql '${cfg.database.name}' -tAc "CREATE EXTENSION IF NOT EXISTS hstore"
      '';
      serviceConfig = {
        User = config.services.postgresql.superUser;
        Type = "oneshot";
        RemainAfterExit = true;
      };
    };
  };
}
```

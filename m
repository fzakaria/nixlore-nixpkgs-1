From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keycloak: keycloakPostgreSQLInit does not respect database.port
Date: Mon, 19 Aug 2024 12:53:29 +0000
Message-ID: <335805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335805
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When postgresql is running on a non-default (5432) port, the keycloakPostgreSQLInit service fails to connect to it even though `keycloak.database.port` is set correctly.

### Steps To Reproduce

Applying the following nixos configuration settings
```nix
        services.postgresql = {
          enable = true;
          settings.port = 5433;
          enableTCPIP = true;
          authentication = pkgs.lib.mkOverride 10 ''
            #type database  DBuser  auth-method
            local all       all     trust
            host  all       all     127.0.0.0/8   trust
          '';
          ensureUsers = [
            {
              name = "root";
              ensureClauses.superuser = true;
            }
          ];
        };

        services.keycloak = {
          enable = true;

          database = {
            type = "postgresql";
            createLocally = true;

            username = "root";
            port = config.services.postgresql.settings.port;
            passwordFile = (pkgs.writeText "password" ''sekret'').outPath;
          };

          settings = {
            hostname = "domain.tld";
            http-relative-path = "/cloak";
            http-port = 38080;
            proxy = "passthrough";
            http-enabled = true;
          };
        };
```
leads to the following error in `keycloakPostgreSQLInit.service`
```
Aug 19 12:23:08 keycloak systemd[1]: Starting keycloakPostgreSQLInit.service...
Aug 19 12:23:08 keycloak keycloakPostgreSQLInit-start[278]: psql: error: connection to server on socket "/run/postgresql/.s.PGSQL.5432" failed: No such file or directory
Aug 19 12:23:08 keycloak keycloakPostgreSQLInit-start[278]:         Is the server running locally and accepting connections on that socket?
Aug 19 12:23:08 keycloak keycloakPostgreSQLInit-start[280]: psql: error: connection to server on socket "/run/postgresql/.s.PGSQL.5432" failed: No such file or directory
Aug 19 12:23:08 keycloak keycloakPostgreSQLInit-start[280]:         Is the server running locally and accepting connections on that socket?
Aug 19 12:23:08 keycloak systemd[1]: keycloakPostgreSQLInit.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Aug 19 12:23:08 keycloak systemd[1]: keycloakPostgreSQLInit.service: Failed with result 'exit-code'.
Aug 19 12:23:08 keycloak systemd[1]: Failed to start keycloakPostgreSQLInit.service.
```
### Expected behavior

I expected the keycloakPostgreSQLInit service to take `keycloak.database.port` in to account when connecting with `psql`.

### Additional context

A possible fix is to set the port correctly in the init script:
```nix
        script =
          let
            psql = "psql -p ${toString cfg.database.port} -tA";
          in
          ''
            set -o errexit -o pipefail -o nounset -o errtrace
            shopt -s inherit_errexit

            create_role="$(mktemp)"
            trap 'rm -f "$create_role"' EXIT

            # Read the password from the credentials directory and
            # escape any single quotes by adding additional single
            # quotes after them, following the rules laid out here:
            # https://www.postgresql.org/docs/current/sql-syntax-lexical.html#SQL-SYNTAX-CONSTANTS
            db_password="$(<"$CREDENTIALS_DIRECTORY/db_password")"
            db_password="''${db_password//\'/\'\'}"

            echo "CREATE ROLE keycloak WITH LOGIN PASSWORD '$db_password' CREATEDB" > "$create_role"
            ${psql} -c "SELECT 1 FROM pg_roles WHERE rolname='keycloak'" | grep -q 1 || ${psql} --file="$create_role"
            ${psql} -c "SELECT 1 FROM pg_database WHERE datname = 'keycloak'" | grep -q 1 || ${psql} -c 'CREATE DATABASE "keycloak" OWNER "keycloak"'
          '';
```
**Note**: MySQL init script might have the same issue.

### Notify maintainers

@talyz

### Metadata

nixos/nixpkgs rev `68c9ed8bbed9dfce253cc91560bf9043297ef2fe`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335805

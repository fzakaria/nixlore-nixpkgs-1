From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umami: init at 2.15.1 - wip umami with @tecosaur
Date: Tue, 07 Jan 2025 20:06:27 +0000
Message-ID: <371889.c2576130631@nixpkgs.nixlore.dev>
In-Reply-To: <371889@nixpkgs.nixlore.dev>
References: <371889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371889#issuecomment-2576130631
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got up to `Unable to connect to the database` by adding `prisma-engines` to nativeBuildInputs and setting some env variables for prisma (not actually sure which env variables are strictly necessary).
```
  env = {
    # Moved here so we don't repeat env.
    CYPRESS_INSTALL_BINARY = "0";
    NODE_ENV = "production";

    # This stops prisma trying to download the prisma engines
    PRISMA_SCHEMA_ENGINE_BINARY = "${prisma-engines}/bin/schema-engine";
    PRISMA_QUERY_ENGINE_BINARY = "${prisma-engines}/bin/query-engine";
    PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines}/lib/libquery_engine.node";
    PRISMA_INTROSPECTION_ENGINE_BINARY = "${prisma-engines}/bin/introspection-engine";
    PRISMA_FMT_BINARY = "${prisma-engines}/bin/prisma-fmt";
  };

```
End of build log
```
finished yarnConfigHook
configurePhase completed in 42 seconds
Running phase: buildPhase
Prisma schema loaded from prisma/schema.prisma

✔ Generated Prisma Client (v5.22.0) to ./node_modules/@prisma/client in 141ms

Start by importing your Prisma Client (See: https://pris.ly/d/importing-client)

Help us improve the Prisma ORM for everyone. Share your feedback in a short 2-min survey: https://pris.ly/orm/survey/release-5-22

Waiting for PostgreSQL to be ready..
psql: error: connection to server on socket "/build/.s.PGSQL.5432" failed: No such file or directory
        Is the server running locally and accepting connections on that socket?
2025-01-07 19:58:06.280 UTC [1013] LOG:  starting PostgreSQL 16.5 on x86_64-pc-linux-gnu, compiled by gcc (GCC) 13.3.0, 64-bit
2025-01-07 19:58:06.280 UTC [1013] LOG:  listening on IPv4 address "127.0.0.1", port 5432
2025-01-07 19:58:06.294 UTC [1013] LOG:  listening on Unix socket "/build/.s.PGSQL.5432"
2025-01-07 19:58:06.308 UTC [1018] LOG:  database system was shut down at 2025-01-07 19:57:52 UTC
2025-01-07 19:58:06.319 UTC [1013] LOG:  database system is ready to accept connections
CREATE ROLE
CREATE DATABASE
CREATE EXTENSION
CREATE EXTENSION
Executing yarnBuildHook
yarn run v1.22.22
$ npm-run-all check-env build-db check-db build-tracker build-geo build-app
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ node scripts/check-env.js
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ npm-run-all copy-db-files build-db-client
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ node scripts/copy-db-files.js
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ prisma generate
Prisma schema loaded from prisma/schema.prisma

✔ Generated Prisma Client (v5.22.0) to ./node_modules/@prisma/client in 190ms

Start by importing your Prisma Client (See: https://pris.ly/d/importing-client)

Help us improve the Prisma ORM for everyone. Share your feedback in a short 2-min survey: https://pris.ly/orm/survey/release-5-22

warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ node scripts/check-db.js
✓ DATABASE_URL is defined.
✗ Unable to connect to the database: The provided database string is invalid. Error parsing connection string: empty host in database URL. Please refer to the documentation in https://www.prisma.io/docs/reference/database-reference/connection-urls for constructing a correct connection string. In some cases, certain characters must be escaped. Please check the string for any illegal characters.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
ERROR: "check-db" exited with 1.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
```

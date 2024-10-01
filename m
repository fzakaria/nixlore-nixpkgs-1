From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Tue, 01 Oct 2024 21:46:46 +0000
Message-ID: <344300.c2387134294@nixpkgs.nixlore.dev>
In-Reply-To: <344300@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#issuecomment-2387134294
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, i followed this guide, and i ran into an issue with the database, it says that the migrations relations already exists:

```
Oct 01 23:36:38 immichcontainer server[557]: Starting microservices worker
Oct 01 23:36:41 immichcontainer server[557]: [Nest] 557  - 10/01/2024, 11:36:41 PM     LOG [Microservices:EventRepository] Initialized websocket server
Oct 01 23:36:41 immichcontainer server[557]: QueryFailedError: relation "migrations" already exists
Oct 01 23:36:41 immichcontainer server[557]:     at PostgresQueryRunner.query (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/node_modules/typeorm/driver/postgres/PostgresQueryRunner.js:219:19)
Oct 01 23:36:41 immichcontainer server[557]:     at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
Oct 01 23:36:41 immichcontainer server[557]:     at async PostgresQueryRunner.executeQueries (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/node_modules/typeorm/query-runner/BaseQueryRunner.js:425:13)
Oct 01 23:36:41 immichcontainer server[557]:     at async PostgresQueryRunner.createTable (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/node_modules/typeorm/driver/postgres/PostgresQueryRunner.js:425:9)
Oct 01 23:36:41 immichcontainer server[557]:     at async MigrationExecutor.createMigrationsTableIfNotExist (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/node_modules/typeorm/migration/MigrationExecutor.js:351:13)
Oct 01 23:36:41 immichcontainer server[557]:     at async MigrationExecutor.executePendingMigrations (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/node_modules/typeorm/migration/MigrationExecutor.js:129:9)
Oct 01 23:36:41 immichcontainer server[557]:     at async DataSource.runMigrations (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/node_modules/typeorm/data-source/DataSource.js:265:35)
Oct 01 23:36:41 immichcontainer server[557]:     at async DatabaseRepository.runMigrations (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/dist/repositories/database.repository.js:191:9)
Oct 01 23:36:41 immichcontainer server[557]:     at async /nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/dist/services/database.service.js:109:17
Oct 01 23:36:41 immichcontainer server[557]:     at async /nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/dist/repositories/database.repository.js:199:23 {
Oct 01 23:36:41 immichcontainer server[557]:   query: 'CREATE TABLE "migrations" ("id" SERIAL NOT NULL, "timestamp" bigint NOT NULL, "name" character varying NOT NULL, CONSTRAINT "PK_8c82d7f526340ab734260ea46be" PRIMARY KEY ("id"))',
Oct 01 23:36:41 immichcontainer server[557]:   parameters: undefined,
Oct 01 23:36:41 immichcontainer server[557]:   driverError: error: relation "migrations" already exists
Oct 01 23:36:41 immichcontainer server[557]:       at /nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/node_modules/pg/lib/client.js:535:17
Oct 01 23:36:41 immichcontainer server[557]:       at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
Oct 01 23:36:41 immichcontainer server[557]:       at async PostgresQueryRunner.query (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/node_modules/typeorm/driver/postgres/PostgresQueryRunner.js:184:25)
Oct 01 23:36:41 immichcontainer server[557]:       at async PostgresQueryRunner.executeQueries (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/node_modules/typeorm/query-runner/BaseQueryRunner.js:425:13)
Oct 01 23:36:41 immichcontainer server[557]:       at async PostgresQueryRunner.createTable (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/node_modules/typeorm/driver/postgres/PostgresQueryRunner.js:425:9)
Oct 01 23:36:41 immichcontainer server[557]:       at async MigrationExecutor.createMigrationsTableIfNotExist (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/node_modules/typeorm/migration/MigrationExecutor.js:351:13)
Oct 01 23:36:41 immichcontainer server[557]:       at async MigrationExecutor.executePendingMigrations (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/node_modules/typeorm/migration/MigrationExecutor.js:129:9)
Oct 01 23:36:41 immichcontainer server[557]:       at async DataSource.runMigrations (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/node_modules/typeorm/data-source/DataSource.js:265:35)
Oct 01 23:36:41 immichcontainer server[557]:       at async DatabaseRepository.runMigrations (/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/dist/repositories/database.repository.js:191:9)
Oct 01 23:36:41 immichcontainer server[557]:       at async /nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/dist/services/database.service.js:109:17 {
Oct 01 23:36:41 immichcontainer server[557]:     length: 104,
Oct 01 23:36:41 immichcontainer server[557]:     severity: 'ERROR',
Oct 01 23:36:41 immichcontainer server[557]:     code: '42P07',
Oct 01 23:36:41 immichcontainer server[557]:     detail: undefined,
Oct 01 23:36:41 immichcontainer server[557]:     hint: undefined,
Oct 01 23:36:41 immichcontainer server[557]:     position: undefined,
Oct 01 23:36:41 immichcontainer server[557]:     internalPosition: undefined,
Oct 01 23:36:41 immichcontainer server[557]:     internalQuery: undefined,
Oct 01 23:36:41 immichcontainer server[557]:     where: undefined,
Oct 01 23:36:41 immichcontainer server[557]:     schema: undefined,
Oct 01 23:36:41 immichcontainer server[557]:     table: undefined,
Oct 01 23:36:41 immichcontainer server[557]:     column: undefined,
Oct 01 23:36:41 immichcontainer server[557]:     dataType: undefined,
Oct 01 23:36:41 immichcontainer server[557]:     constraint: undefined,
Oct 01 23:36:41 immichcontainer server[557]:     file: 'heap.c',
Oct 01 23:36:41 immichcontainer server[557]:     line: '1149',
Oct 01 23:36:41 immichcontainer server[557]:     routine: 'heap_create_with_catalog'
Oct 01 23:36:41 immichcontainer server[557]:   },
Oct 01 23:36:41 immichcontainer server[557]:   length: 104,
Oct 01 23:36:41 immichcontainer server[557]:   severity: 'ERROR',
Oct 01 23:36:41 immichcontainer server[557]:   code: '42P07',
Oct 01 23:36:41 immichcontainer server[557]:   detail: undefined,
Oct 01 23:36:41 immichcontainer server[557]:   hint: undefined,
Oct 01 23:36:41 immichcontainer server[557]:   position: undefined,
Oct 01 23:36:41 immichcontainer server[557]:   internalPosition: undefined,
Oct 01 23:36:41 immichcontainer server[557]:   internalQuery: undefined,
Oct 01 23:36:41 immichcontainer server[557]:   where: undefined,
Oct 01 23:36:41 immichcontainer server[557]:   schema: undefined,
Oct 01 23:36:41 immichcontainer server[557]:   table: undefined,
Oct 01 23:36:41 immichcontainer server[557]:   column: undefined,
Oct 01 23:36:41 immichcontainer server[557]:   dataType: undefined,
Oct 01 23:36:41 immichcontainer server[557]:   constraint: undefined,
Oct 01 23:36:41 immichcontainer server[557]:   file: 'heap.c',
Oct 01 23:36:41 immichcontainer server[557]:   line: '1149',
Oct 01 23:36:41 immichcontainer server[557]:   routine: 'heap_create_with_catalog'
Oct 01 23:36:41 immichcontainer server[557]: }
Oct 01 23:36:41 immichcontainer server[557]: microservices worker error: QueryFailedError: relation "migrations" already exists
Oct 01 23:36:41 immichcontainer server[557]: microservices worker exited with code 1
Oct 01 23:36:41 immichcontainer systemd[1]: immich-server.service: Main process exited, code=exited, status=1/FAILURE
Oct 01 23:36:41 immichcontainer systemd[1]: immich-server.service: Failed with result 'exit-code'.
```

From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Immich upgrades might fail because of pgvectors indices
Date: Tue, 24 Dec 2024 17:05:56 +0000
Message-ID: <367967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367967
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I upgraded Immich installed via the NixOS module from version 119.1 to 123.0. (To install Immich on NixOS 24.05, I "sideloaded" the NixOS module & the package from the unstable branch at that time.) I then upgraded my VM now to 24.11, but Immich could not start because the pgvectors indices were broken due to the upgrade.

I am aware that I was using an unstable & unsupported setup before, but I still want to report this because I assume this might happen in future upgrades as well.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install Immich into a NixOS 24.05 image
  - import Immich module from NixOS unstable tree
  - import `immich` package via an overlay
  - configure `services.immich` according to the module’s doc
3. Upgrade to NixOS 24.11, where sideloading the module & applying the overlay are no longer required
4. See that Immich can no longer start

## Expected behavior

A smooth upgrade experience without (undocumented) hands-on required.

## Logs
```
Dec 24 16:13:10 immich systemd[1]: Started Immich backend server (Self-hosted photo and video backup solution).
Dec 24 16:13:12 immich immich[814]: Starting api worker
Dec 24 16:13:12 immich immich[814]: Starting microservices worker
Dec 24 16:13:14 immich immich[814]: [Nest] 814  - 12/24/2024, 4:13:14 PM     LOG [Microservices:EventRepository] Initialized websocket server
Dec 24 16:13:14 immich immich[814]: [Nest] 814  - 12/24/2024, 4:13:14 PM    WARN [Microservices:DatabaseService] Could not run vector reindexing checks. If the extension was updated, please restart the Postgres instance.
Dec 24 16:13:14 immich immich[814]: QueryFailedError: pgvecto.rs: The extension is upgraded so all index files are outdated.
Dec 24 16:13:14 immich immich[814]: ADVICE: Delete all index files. Please read `https://docs.pgvecto.rs/admin/upgrading.html`
Dec 24 16:13:14 immich immich[814]:     at PostgresQueryRunner.query (/nix/store/5hhz708v6r03r6bbb5g2fzf4ylvk8nd9-immich-1.123.0/node_modules/typeorm/driver/postgres/PostgresQueryRunner.js:219:19)
Dec 24 16:13:14 immich immich[814]:     at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
Dec 24 16:13:14 immich immich[814]:     at async DataSource.query (/nix/store/5hhz708v6r03r6bbb5g2fzf4ylvk8nd9-immich-1.123.0/node_modules/typeorm/data-source/DataSource.js:350:20)
Dec 24 16:13:14 immich immich[814]:     at async DatabaseRepository.shouldReindex (/nix/store/5hhz708v6r03r6bbb5g2fzf4ylvk8nd9-immich-1.123.0/dist/repositories/database.repository.js:136:25)
Dec 24 16:13:14 immich immich[814]:     at async DatabaseService.checkReindexing (/nix/store/5hhz708v6r03r6bbb5g2fzf4ylvk8nd9-immich-1.123.0/dist/services/database.service.js:144:17)
Dec 24 16:13:14 immich immich[814]:     at async /nix/store/5hhz708v6r03r6bbb5g2fzf4ylvk8nd9-immich-1.123.0/dist/services/database.service.js:93:13
Dec 24 16:13:14 immich immich[814]:     at async /nix/store/5hhz708v6r03r6bbb5g2fzf4ylvk8nd9-immich-1.123.0/dist/repositories/database.repository.js:197:23 {
Dec 24 16:13:14 immich immich[814]:   query: 'SELECT idx_status FROM pg_vector_index_stat WHERE indexname = $1',
Dec 24 16:13:14 immich immich[814]:   parameters: [ 'clip_index' ],
Dec 24 16:13:14 immich immich[814]:   driverError: error: pgvecto.rs: The extension is upgraded so all index files are outdated.
Dec 24 16:13:14 immich immich[814]:   ADVICE: Delete all index files. Please read `https://docs.pgvecto.rs/admin/upgrading.html`
Dec 24 16:13:14 immich immich[814]:       at /nix/store/5hhz708v6r03r6bbb5g2fzf4ylvk8nd9-immich-1.123.0/node_modules/pg/lib/client.js:535:17
Dec 24 16:13:14 immich immich[814]:       at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
Dec 24 16:13:14 immich immich[814]:       at async PostgresQueryRunner.query (/nix/store/5hhz708v6r03r6bbb5g2fzf4ylvk8nd9-immich-1.123.0/node_modules/typeorm/driver/postgres/PostgresQueryRunner.js:184:25)
Dec 24 16:13:14 immich immich[814]:       at async DataSource.query (/nix/store/5hhz708v6r03r6bbb5g2fzf4ylvk8nd9-immich-1.123.0/node_modules/typeorm/data-source/DataSource.js:350:20)
Dec 24 16:13:14 immich immich[814]:       at async DatabaseRepository.shouldReindex (/nix/store/5hhz708v6r03r6bbb5g2fzf4ylvk8nd9-immich-1.123.0/dist/repositories/database.repository.js:136:25)
Dec 24 16:13:14 immich immich[814]:       at async DatabaseService.checkReindexing (/nix/store/5hhz708v6r03r6bbb5g2fzf4ylvk8nd9-immich-1.123.0/dist/services/database.service.js:144:17)
Dec 24 16:13:14 immich immich[814]:       at async /nix/store/5hhz708v6r03r6bbb5g2fzf4ylvk8nd9-immich-1.123.0/dist/services/database.service.js:93:13
Dec 24 16:13:14 immich immich[814]:       at async /nix/store/5hhz708v6r03r6bbb5g2fzf4ylvk8nd9-immich-1.123.0/dist/repositories/database.repository.js:197:23 {
Dec 24 16:13:14 immich immich[814]:     length: 234,
Dec 24 16:13:14 immich immich[814]:     severity: 'ERROR',
Dec 24 16:13:14 immich immich[814]:     code: 'XX000',
Dec 24 16:13:14 immich immich[814]:     detail: undefined,
Dec 24 16:13:14 immich immich[814]:     hint: undefined,
Dec 24 16:13:14 immich immich[814]:     position: undefined,
Dec 24 16:13:14 immich immich[814]:     internalPosition: undefined,
Dec 24 16:13:14 immich immich[814]:     internalQuery: undefined,
Dec 24 16:13:14 immich immich[814]:     where: undefined,
Dec 24 16:13:14 immich immich[814]:     schema: undefined,
Dec 24 16:13:14 immich immich[814]:     table: undefined,
Dec 24 16:13:14 immich immich[814]:     column: undefined,
Dec 24 16:13:14 immich immich[814]:     dataType: undefined,
Dec 24 16:13:14 immich immich[814]:     constraint: undefined,
Dec 24 16:13:14 immich immich[814]:     file: 'error.rs',
Dec 24 16:13:14 immich immich[814]:     line: '125',
Dec 24 16:13:14 immich immich[814]:     routine: 'vectors::error::check_client'
Dec 24 16:13:14 immich immich[814]:   },
Dec 24 16:13:14 immich immich[814]:   length: 234,
Dec 24 16:13:14 immich immich[814]:   severity: 'ERROR',
Dec 24 16:13:14 immich immich[814]:   code: 'XX000',
Dec 24 16:13:14 immich immich[814]:   detail: undefined,
Dec 24 16:13:14 immich immich[814]:   hint: undefined,
Dec 24 16:13:14 immich immich[814]:   position: undefined,
Dec 24 16:13:14 immich immich[814]:   internalPosition: undefined,
Dec 24 16:13:14 immich immich[814]:   internalQuery: undefined,
Dec 24 16:13:14 immich immich[814]:   where: undefined,
Dec 24 16:13:14 immich immich[814]:   schema: undefined,
Dec 24 16:13:14 immich immich[814]:   table: undefined,
Dec 24 16:13:14 immich immich[814]:   column: undefined,
Dec 24 16:13:14 immich immich[814]:   dataType: undefined,
Dec 24 16:13:14 immich immich[814]:   constraint: undefined,
Dec 24 16:13:14 immich immich[814]:   file: 'error.rs',
Dec 24 16:13:14 immich immich[814]:   line: '125',
Dec 24 16:13:14 immich immich[814]:   routine: 'vectors::error::check_client'
Dec 24 16:13:14 immich immich[814]: }
Dec 24 16:13:14 immich immich[814]: microservices worker error: QueryFailedError: pgvecto.rs: The extension is upgraded so all index files are outdated.
Dec 24 16:13:14 immich immich[814]: ADVICE: Delete all index files. Please read `https://docs.pgvecto.rs/admin/upgrading.html`
Dec 24 16:13:14 immich immich[814]: microservices worker exited with code 1
Dec 24 16:13:14 immich immich[814]: Killing api process
Dec 24 16:13:14 immich systemd[1]: immich-server.service: Main process exited, code=exited, status=1/FAILURE
Dec 24 16:13:14 immich systemd[1]: immich-server.service: Failed with result 'exit-code'.
Dec 24 16:13:14 immich systemd[1]: immich-server.service: Consumed 6.541s CPU time, 616.6M memory peak, 137.9M read from disk.
Dec 24 16:13:17 immich systemd[1]: immich-server.service: Scheduled restart job, restart counter is at 1.
```
## Additional context

I solved this via following the upgrade step documented [here](https://web.archive.org/web/20240910231531/https://docs.pgvecto.rs/admin/upgrading.html#upgrading). In full, this was:

- logging into the affected server
- `sudo -u postgres psql`
  - these lines to get access to the extension: https://github.com/NixOS/nixpkgs/blob/1807c2b91223227ad5599d7067a61665c52d1295/nixos/modules/services/web-apps/immich.nix#L239-L244
  - then `ALTER EXTENSION vectors UPDATE;`
  - finally `SELECT pgvectors_upgrade();`
- `systemctl restart postgresql && systemctl restart immich-server`

## Metadata

(sorry, I cannot yet provide this for this VM, as is has no way to access the internet.)

## Notify maintainers

@jvanbruegge as maintainer of the module & package

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367967

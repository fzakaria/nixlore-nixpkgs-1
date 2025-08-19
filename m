From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Tue, 19 Aug 2025 19:31:27 +0000
Message-ID: <344300.c3201968435@nixpkgs.nixlore.dev>
In-Reply-To: <344300@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#issuecomment-3201968435
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to adapt the path-fixing step slightly, because my database had a mix of absolute paths (`/usr/src/app/upload`) and relative paths. Also, I had to update the system metadata as well, otherwise I would see this error:

```
immich[192172]: [Nest] 192172  - 08/19/2025, 12:00:34 PM     LOG [Microservices:StorageService] Successfully verified system mount folder checks
immich[192172]: [Nest] 192172  - 08/19/2025, 12:00:34 PM     LOG [Microservices:StorageService] Media location changed (from=/usr/src/app/upload, to=/srv/large/photos/immich)
immich[192172]: Error: Detected an inconsistent media location. For more information, see https://immich.app/errors#inconsistent-media-location
immich[192172]:     at /nix/store/phyl6h4rhs2qbpfcr4hvd8cn5snzppla-immich-1.138.0/dist/services/storage.service.js:96:31
immich[192172]:     at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
immich[192172]:     at async /nix/store/phyl6h4rhs2qbpfcr4hvd8cn5snzppla-immich-1.138.0/dist/repositories/database.repository.js:379:27
immich[192172]:     at async /nix/store/phyl6h4rhs2qbpfcr4hvd8cn5snzppla-immich-1.138.0/node_modules/kysely/dist/cjs/kysely.js:535:20
immich[192172]:     at async DefaultConnectionProvider.provideConnection (/nix/store/phyl6h4rhs2qbpfcr4hvd8cn5snzppla-immich-1.138.0/node_modules/kysely/dist/cjs/driver/default-connection-provider.js>
immich[192172]:     at async /nix/store/phyl6h4rhs2qbpfcr4hvd8cn5snzppla-immich-1.138.0/dist/repositories/database.repository.js:376:13
immich[192172]: microservices worker error: Error: Detected an inconsistent media location. For more information, see https://immich.app/errors#inconsistent-media-location, stack: Error: Detected an >
immich[192172]:     at /nix/store/phyl6h4rhs2qbpfcr4hvd8cn5snzppla-immich-1.138.0/dist/services/storage.service.js:96:31
immich[192172]:     at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
immich[192172]:     at async /nix/store/phyl6h4rhs2qbpfcr4hvd8cn5snzppla-immich-1.138.0/dist/repositories/database.repository.js:379:27
immich[192172]:     at async /nix/store/phyl6h4rhs2qbpfcr4hvd8cn5snzppla-immich-1.138.0/node_modules/kysely/dist/cjs/kysely.js:535:20
immich[192172]:     at async DefaultConnectionProvider.provideConnection (/nix/store/phyl6h4rhs2qbpfcr4hvd8cn5snzppla-immich-1.138.0/node_modules/kysely/dist/cjs/driver/default-connection-provider.js>
immich[192172]:     at async /nix/store/phyl6h4rhs2qbpfcr4hvd8cn5snzppla-immich-1.138.0/dist/repositories/database.repository.js:376:13
immich[192172]: microservices worker exited with code 1
immich[192172]: Killing api process
systemd[1]: immich-server.service: Main process exited, code=exited, status=1/FAILURE
```

So this is the script that worked for me:
```sql
START TRANSACTION;

UPDATE "system_metadata" SET "value" = regexp_replace("value"::TEXT, '"(/usr/src/app/)?upload"', '"$TARGET_LOCATION/immich"')::JSONB WHERE "key" = 'MediaLocation';
UPDATE "asset_file" SET "path" = regexp_replace("path", '^(/usr/src/app/)?upload/', '$TARGET_LOCATION/immich/');
UPDATE "asset" SET "originalPath" = regexp_replace("originalPath", '^(/usr/src/app/)?upload/', '$TARGET_LOCATION/immich/'),
                   "encodedVideoPath" = regexp_replace("encodedVideoPath", '^(/usr/src/app/)?upload/', '$TARGET_LOCATION/immich/'),
                   "sidecarPath" = regexp_replace("sidecarPath", '^(/usr/src/app/)?upload/', '$TARGET_LOCATION/immich/');
UPDATE "move_history" SET "oldPath" = regexp_replace("oldPath", '^(/usr/src/app/)?upload/', '$TARGET_LOCATION/immich/'),
                          "newPath" = regexp_replace("newPath", '^(/usr/src/app/)?upload/', '$TARGET_LOCATION/immich/');
UPDATE "person" SET "thumbnailPath" = regexp_replace("thumbnailPath", '^(/usr/src/app/)?upload/', '$TARGET_LOCATION/immich/');
UPDATE "user" SET "profileImagePath" = regexp_replace("profileImagePath", '^(/usr/src/app/)?upload/', '$TARGET_LOCATION/immich/');

COMMIT;
```
I strongly recommend **against including the sed path fixer** in the final document. Postgres already provides a much more robust way to do what's needed without trying to parse sql dumps with regex.

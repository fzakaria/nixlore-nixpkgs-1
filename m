From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: init at 2.3.0
Date: Tue, 06 May 2025 09:14:49 +0000
Message-ID: <404423.c2853833392@nixpkgs.nixlore.dev>
In-Reply-To: <404423@nixpkgs.nixlore.dev>
References: <404423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404423#issuecomment-2853833392
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, please use absolute paths to which the user running the command can read and write to.
Same goes for the database path in the settings.json

I tried that but got the same result:
attempt
```console
~/etherpad-lite ❯ /home/$USER/nixpkgs/result/bin/etherpad-lite --settings /home/$USER/etherpad-lite/settings.json --credentials /home/$USER/etherpad-lite/credentials.json --sessionkey /home/$USER/etherpad-lite/sessionkey.txt
[2025-05-06T10:22:44.183] [INFO] settings - All relative paths will be interpreted relative to the identified Etherpad base dir: /nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib
[2025-05-06T10:22:44.229] [INFO] settings - settings loaded from: /home/gep/etherpad-lite/settings.json
[2025-05-06T10:22:44.232] [INFO] settings - No credentials file found in /home/gep/etherpad-lite/credentials.json. Ignoring.
[2025-05-06T10:22:44.234] [WARN] settings - loglevel: INFO
[2025-05-06T10:22:44.234] [WARN] settings - logLayoutType: colored
[2025-05-06T10:22:44.235] [INFO] settings - Using skin "colibris" in dir: /nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/src/static/skins/colibris
[2025-05-06T10:22:44.235] [WARN] settings - DirtyDB is used. This is not recommended for production. File location: /nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/var/dirty.db
[2025-05-06T10:22:44.236] [INFO] settings - Random string used for versioning assets: 447bd054
[2025-05-06T10:22:45.918] [INFO] server - Starting Etherpad...
[2025-05-06T10:22:46.011] [INFO] plugins - check installed plugins for migration
[2025-05-06T10:22:46.013] [ERROR] server - Metrics at time of fatal error:
{
  "httpStartTime": 0,
  "memoryUsage": 224854016,
  "memoryUsageHeap": 79756000,
  "ueberdb_lockAwaits": 0,
  "ueberdb_lockAcquires": 0,
  "ueberdb_lockReleases": 0,
  "ueberdb_reads": 0,
  "ueberdb_readsFailed": 0,
  "ueberdb_readsFinished": 0,
  "ueberdb_readsFromCache": 0,
  "ueberdb_readsFromDb": 0,
  "ueberdb_readsFromDbFailed": 0,
  "ueberdb_readsFromDbFinished": 0,
  "ueberdb_writes": 0,
  "ueberdb_writesFailed": 0,
  "ueberdb_writesFinished": 0,
  "ueberdb_writesObsoleted": 0,
  "ueberdb_writesToDb": 0,
  "ueberdb_writesToDbFailed": 0,
  "ueberdb_writesToDbFinished": 0,
  "ueberdb_writesToDbRetried": 0
}
[2025-05-06T10:22:46.014] [ERROR] server - Error: ENOENT: no such file or directory, open '/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/var/dirty.db'
[2025-05-06T10:22:46.014] [INFO] server - Exiting...
[2025-05-06T10:22:46.019] [INFO] plugins - pnpm --version: 9.15.9
[2025-05-06T10:22:46.021] [INFO] plugins - /nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/var/installed_plugins.json not found, creating using current node modules
[2025-05-06T10:22:46.021] [INFO] plugins - start migration of plugins in node_modules
[2025-05-06T10:22:47.305] [WARN] plugins - unable to create /nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/var/installed_plugins.json, skipping plugin migrations
[2025-05-06T10:22:47.307] [INFO] plugins - Loading plugin ep_etherpad-lite...
[2025-05-06T10:22:47.310] [INFO] plugins - Loaded 1 plugins
[2025-05-06T10:22:49.416] [INFO] server - Installed plugins:
[2025-05-06T10:22:49.420] [INFO] settings - Report bugs at https://github.com/ether/etherpad-lite/issues
[2025-05-06T10:22:49.421] [WARN] settings - Can't get git version for server header
ENOENT: no such file or directory, lstat '/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/.git'
[2025-05-06T10:22:49.421] [WARN] settings - Can't get git version for server header
ENOENT: no such file or directory, lstat '/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/.git'
[2025-05-06T10:22:49.422] [INFO] settings - Your Etherpad version is 2.3.0 ()
[2025-05-06T10:22:49.440] [ERROR] server - Error occurred while starting Etherpad
[2025-05-06T10:22:49.441] [ERROR] server - Metrics at time of fatal error:
{
  "httpStartTime": 0,
  "memoryUsage": 278147072,
  "memoryUsageHeap": 128541104,
  "ueberdb_lockAwaits": 0,
  "ueberdb_lockAcquires": 1,
  "ueberdb_lockReleases": 1,
  "ueberdb_reads": 0,
  "ueberdb_readsFailed": 0,
  "ueberdb_readsFinished": 0,
  "ueberdb_readsFromCache": 0,
  "ueberdb_readsFromDb": 0,
  "ueberdb_readsFromDbFailed": 0,
  "ueberdb_readsFromDbFinished": 0,
  "ueberdb_writes": 1,
  "ueberdb_writesFailed": 1,
  "ueberdb_writesFinished": 1,
  "ueberdb_writesObsoleted": 0,
  "ueberdb_writesToDb": 1,
  "ueberdb_writesToDbFailed": 1,
  "ueberdb_writesToDbFinished": 1,
  "ueberdb_writesToDbRetried": 0,
  "totalUsers": 0,
  "activePads": 0
}
[2025-05-06T10:22:49.446] [ERROR] server - Error [ERR_STREAM_DESTROYED]: Cannot call write after a stream was destroyed
    at _write (node:internal/streams/writable:491:11)
    at Writable.write (node:internal/streams/writable:510:10)
    at Dirty._flush (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/node_modules/.pnpm/ueberdb2@5.0.6/node_modules/ueberdb2/dist/index.js:62691:54)
    at Dirty.set (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/node_modules/.pnpm/ueberdb2@5.0.6/node_modules/ueberdb2/dist/index.js:62546:19)
    at Dirty_db.set (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/node_modules/.pnpm/ueberdb2@5.0.6/node_modules/ueberdb2/dist/index.js:62776:17)
    at node:internal/util:455:21
    at new Promise (<anonymous>)
    at bound set (node:internal/util:441:12)
    at writeOneOp (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/node_modules/.pnpm/ueberdb2@5.0.6/node_modules/ueberdb2/dist/index.js:586:46)
    at Database._write (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/node_modules/.pnpm/ueberdb2@5.0.6/node_modules/ueberdb2/dist/index.js:598:19)
    at Database._setLocked (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/node_modules/.pnpm/ueberdb2@5.0.6/node_modules/ueberdb2/dist/index.js:423:22)
    at Database.set (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/node_modules/.pnpm/ueberdb2@5.0.6/node_modules/ueberdb2/dist/index.js:377:26)
    at async Object.set (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/src/node/db/DB.ts:50:47)
    at async SecretRotator._publish (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/src/node/security/SecretRotator.ts:114:5)
[2025-05-06T10:22:49.446] [ERROR] server - Error occurred while waiting to exit. Forcing an immediate unclean exit...
```
I think we also need to patch the `findEtherpadRoot` function in `AbsolutePaths.ts` file, I'll check this later.

From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] karakeep: module tweaks and added module test
Date: Sun, 15 Jun 2025 18:52:18 +0000
Message-ID: <412414.c2974577830@nixpkgs.nixlore.dev>
In-Reply-To: <412414@nixpkgs.nixlore.dev>
References: <412414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412414#issuecomment-2974577830
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting  this error after upgrading from prev versions.
```
[hritwik@karakeep:~]$ journalctl -feu meilisearch.service
Jun 15 22:35:49 karakeep systemd[1]: Started MeiliSearch daemon.
Jun 15 22:35:49 karakeep meilisearch[314]: 2025-06-15T17:05:49.659665Z ERROR meilisearch: error=Your database version (1.14.0) is incompatible with your current engine version (1.15.2).
Jun 15 22:35:49 karakeep meilisearch[314]: To migrate data between Meilisearch versions, please follow our guide on https://www.meilisearch.com/docs/learn/update_and_migration/updating.
Jun 15 22:35:49 karakeep meilisearch[314]: Error: Your database version (1.14.0) is incompatible with your current engine version (1.15.2).
Jun 15 22:35:49 karakeep meilisearch[314]: To migrate data between Meilisearch versions, please follow our guide on https://www.meilisearch.com/docs/learn/update_and_migration/updating.
Jun 15 22:35:49 karakeep systemd[1]: meilisearch.service: Main process exited, code=exited, status=1/FAILURE
Jun 15 22:35:49 karakeep systemd[1]: meilisearch.service: Failed with result 'exit-code'.
Jun 15 22:35:49 karakeep systemd[1]: meilisearch.service: Consumed 19ms CPU time, 15.1M memory peak, 43.1M read from disk.
```

@tetov can you add  `services.karakeep.meilisearch.dumplessUpgrade` option to this module which would just change value of  `services.meilisearch.dumplessUpgrade` . this would fix the upgrade issues.

i've tested this on my machine and setting `services.meilisearch.dumplessUpgrade = true;` solves the issue. 

docs for the same: https://www.meilisearch.com/docs/learn/update_and_migration/updating#dumpless-upgrade
karakeep discussion on this: https://github.com/karakeep-app/karakeep/issues/1333

From: "SirStone" <SirStone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitea: translation is missing for task "sync_repo_licenses"
Date: Mon, 02 Jun 2025 08:29:43 +0000
Message-ID: <413172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413172
X-GitHub-Login: SirStone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Just upgraded my nixos server to the new stable 25.05 channel and gitea stopped starting spitting this error:

_Jun 02 10:17:22 nixos gitea[6094]: 2025/06/02 10:17:22 ...rvices/cron/tasks.go:210:RegisterTaskFatal() [F] Unable to register cron task sync_repo_licenses Error: translation is missing for task "sync_repo_licenses", please add translation for "admin.dashboard.sync_repo_licenses"_

I've tried to switch back to the previous generation but the problem persisted

### Steps to reproduce

Start with a working gitea installation on 24.11 channel, switch the system to the 25.05, check that gitea is not starting anymore

### Expected behaviour

gitea should update without manual intervention

### Screenshots

_No response_

### Relevant log output

```console
Jun 02 10:25:29 nixos systemd[1]: Starting gitea...
Jun 02 10:25:29 nixos gitea-pre-start[9567]: 2025/06/02 10:25:29 cmd/migrate.go:33:runMigrate() [I] AppPath: /nix/store/kij5plw2w19rfvz41a94fddd31wn9x3v-gitea-1.23.8/bin/gitea
Jun 02 10:25:29 nixos gitea-pre-start[9567]: 2025/06/02 10:25:29 cmd/migrate.go:34:runMigrate() [I] AppWorkPath: /var/lib/gitea
Jun 02 10:25:29 nixos gitea-pre-start[9567]: 2025/06/02 10:25:29 cmd/migrate.go:35:runMigrate() [I] Custom path: /var/lib/gitea/custom
Jun 02 10:25:29 nixos gitea-pre-start[9567]: 2025/06/02 10:25:29 cmd/migrate.go:36:runMigrate() [I] Log path: /var/lib/gitea/log
Jun 02 10:25:29 nixos gitea-pre-start[9567]: 2025/06/02 10:25:29 cmd/migrate.go:37:runMigrate() [I] Configuration file: /var/lib/gitea/custom/conf/app.ini
Jun 02 10:25:29 nixos gitea-pre-start[9567]: 2025/06/02 10:25:29 ...2@v2.27.5/command.go:269:Run() [I] PING DATABASE sqlite3
Jun 02 10:25:29 nixos gitea-pre-start[9567]: 2025/06/02 10:25:29 ...2@v2.27.5/command.go:269:Run() [W] Table system_setting Column version db default is , struct default is 1
Jun 02 10:25:29 nixos systemd[1]: Started gitea.
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 cmd/web.go:253:runWeb() [I] Starting Gitea on PID: 9597
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 cmd/web.go:112:showWebStartupMessage() [I] Gitea version: 1.23.8 built with go1.24.3 : sqlite, sqlite_unlock_notify
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 cmd/web.go:113:showWebStartupMessage() [I] * RunMode: prod
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 cmd/web.go:114:showWebStartupMessage() [I] * AppPath: /nix/store/kij5plw2w19rfvz41a94fddd31wn9x3v-gitea-1.23.8/bin/gitea
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 cmd/web.go:115:showWebStartupMessage() [I] * WorkPath: /var/lib/gitea
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 cmd/web.go:116:showWebStartupMessage() [I] * CustomPath: /var/lib/gitea/custom
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 cmd/web.go:117:showWebStartupMessage() [I] * ConfigFile: /var/lib/gitea/custom/conf/app.ini
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 cmd/web.go:118:showWebStartupMessage() [I] Prepare to run web server
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 routers/init.go:117:InitWebInstalled() [I] Git version: 2.49.0 (home: /var/lib/gitea/data/home)
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...s/storage/storage.go:176:initAttachments() [I] Initialising Attachment storage with type: local
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /var/lib/gitea/data/attachments
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...s/storage/storage.go:166:initAvatars() [I] Initialising Avatar storage with type: local
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /var/lib/gitea/data/avatars
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...s/storage/storage.go:192:initRepoAvatars() [I] Initialising Repository Avatar storage with type: local
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /var/lib/gitea/data/repo-avatars
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...s/storage/storage.go:186:initLFS() [I] Initialising LFS storage with type: local
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /var/lib/gitea/data/lfs
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...s/storage/storage.go:198:initRepoArchives() [I] Initialising Repository Archive storage with type: local
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /var/lib/gitea/data/repo-archive
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...s/storage/storage.go:219:initActions() [I] Initialising Actions storage with type: local
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /var/lib/gitea/data/actions_log
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...s/storage/storage.go:223:initActions() [I] Initialising ActionsArtifacts storage with type: local
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /var/lib/gitea/data/actions_artifacts
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 routers/init.go:139:InitWebInstalled() [I] SQLite3 support is enabled
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 routers/common/db.go:23:InitDBEngine() [I] Beginning ORM engine initialization.
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 routers/common/db.go:30:InitDBEngine() [I] ORM engine initialization attempt #1/10...
Jun 02 10:25:29 nixos gitea[9597]: 2025/06/02 10:25:29 cmd/web.go:205:serveInstalled() [I] PING DATABASE sqlite3
Jun 02 10:25:30 nixos gitea[9597]: 2025/06/02 10:25:30 cmd/web.go:205:serveInstalled() [W] Table system_setting Column version db default is , struct default is 1
Jun 02 10:25:30 nixos gitea[9597]: 2025/06/02 10:25:30 routers/init.go:145:InitWebInstalled() [I] ORM engine initialization successful!
Jun 02 10:25:30 nixos gitea[9597]: 2025/06/02 10:25:30 ...er/issues/indexer.go:76:func1() [I] PID 9597: Initializing Issue Indexer: bleve
Jun 02 10:25:30 nixos gitea[9597]: 2025/06/02 10:25:30 ...xer/stats/indexer.go:41:populateRepoIndexer() [I] Populating the repo stats indexer with existing repositories
Jun 02 10:25:30 nixos gitea[9597]: 2025/06/02 10:25:30 ...xer/stats/indexer.go:87:populateRepoIndexer() [I] Done (re)populating the repo stats indexer with existing repositories
Jun 02 10:25:30 nixos gitea[9597]: 2025/06/02 10:25:30 ...er/issues/indexer.go:153:func2() [I] Issue Indexer Initialization took 1.363626ms
Jun 02 10:25:31 nixos gitea[9597]: 2025/06/02 10:25:31 ...rvices/cron/tasks.go:210:RegisterTaskFatal() [F] Unable to register cron task sync_repo_licenses Error: translation is missing for task "sync_repo_licenses", please add translation for "admin.dashboard.sync_repo_licenses"
Jun 02 10:25:31 nixos systemd[1]: gitea.service: Main process exited, code=exited, status=1/FAILURE
Jun 02 10:25:31 nixos systemd[1]: gitea.service: Failed with result 'exit-code'.
Jun 02 10:25:31 nixos systemd[1]: gitea.service: Consumed 3.138s CPU time, 229M memory peak, 8K written to disk.
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.802746.7282cb574e06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(****): `""`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/im2ksnmi4gf7s145gngmgxwsymfl322w-nixos-25.05/nixos`

### Notify maintainers

@techknowlogick @SuperSandro2000

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413172

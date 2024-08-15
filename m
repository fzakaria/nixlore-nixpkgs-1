From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't restore Mealie backup
Date: Thu, 15 Aug 2024 02:42:05 +0000
Message-ID: <325391.c2290425611@nixpkgs.nixlore.dev>
In-Reply-To: <325391@nixpkgs.nixlore.dev>
References: <325391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325391#issuecomment-2290425611
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it still seems to be the same error:

```
Aug 14 19:41:01 haddock mealie[2543954]: INFO     2024-08-14T19:41:01 - initializing backup restore
Aug 14 19:41:01 haddock mealie[2543954]: INFO     2024-08-14T19:41:01 - dropping all database tables
Aug 14 19:41:02 haddock mealie[2543954]: INFO     2024-08-14T19:41:02 - importing database tables
Aug 14 19:41:02 haddock mealie[2543954]: ERROR    2024-08-14T19:41:02 - Path doesn't exist: '/nix/store/z9a8pij846xx0yh29ygc6lk2m9iq6ch1-mealie-1.11.0/alembic'.  Please use the 'init' command to create a new scripts folder.
Aug 14 19:41:02 haddock mealie[2543954]: Traceback (most recent call last):
Aug 14 19:41:02 haddock mealie[2543954]:   File "/nix/store/z9a8pij846xx0yh29ygc6lk2m9iq6ch1-mealie-1.11.0/lib/python3.12/site-packages/mealie/routes/admin/admin_backups.py", line 105, in import_one
Aug 14 19:41:02 haddock mealie[2543954]:     backup.restore(file)
Aug 14 19:41:02 haddock mealie[2543954]:   File "/nix/store/z9a8pij846xx0yh29ygc6lk2m9iq6ch1-mealie-1.11.0/lib/python3.12/site-packages/mealie/services/backups_v2/backup_v2.py", line 101, in restore
Aug 14 19:41:02 haddock mealie[2543954]:     self.db_exporter.restore(database_json)
Aug 14 19:41:02 haddock mealie[2543954]:   File "/nix/store/z9a8pij846xx0yh29ygc6lk2m9iq6ch1-mealie-1.11.0/lib/python3.12/site-packages/mealie/services/backups_v2/alchemy_exporter.py", line 164, in restore
Aug 14 19:41:02 haddock mealie[2543954]:     command.upgrade(alembic_cfg, alembic_version)
Aug 14 19:41:02 haddock mealie[2543954]:   File "/nix/store/78sps7nkzmii8k6l9plwqj2c9lcs0qiz-python3.12-alembic-1.13.1/lib/python3.12/site-packages/alembic/command.py", line 383, in upgrade
Aug 14 19:41:02 haddock mealie[2543954]:     script = ScriptDirectory.from_config(config)
Aug 14 19:41:02 haddock mealie[2543954]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Aug 14 19:41:02 haddock mealie[2543954]:   File "/nix/store/78sps7nkzmii8k6l9plwqj2c9lcs0qiz-python3.12-alembic-1.13.1/lib/python3.12/site-packages/alembic/script/base.py", line 226, in from_config
Aug 14 19:41:02 haddock mealie[2543954]:     return ScriptDirectory(
Aug 14 19:41:02 haddock mealie[2543954]:            ^^^^^^^^^^^^^^^^
Aug 14 19:41:02 haddock mealie[2543954]:   File "/nix/store/78sps7nkzmii8k6l9plwqj2c9lcs0qiz-python3.12-alembic-1.13.1/lib/python3.12/site-packages/alembic/script/base.py", line 107, in __init__
Aug 14 19:41:02 haddock mealie[2543954]:     raise util.CommandError(
Aug 14 19:41:02 haddock mealie[2543954]: alembic.util.exc.CommandError: Path doesn't exist: '/nix/store/z9a8pij846xx0yh29ygc6lk2m9iq6ch1-mealie-1.11.0/alembic'.  Please use the 'init' command to create a new scripts folder.
Aug 14 19:41:02 haddock mealie[2543954]: ERROR    2024-08-14T19:41:02 - Path doesn't exist: '/nix/store/z9a8pij846xx0yh29ygc6lk2m9iq6ch1-mealie-1.11.0/alembic'.  Please use the 'init' command to create a new scripts folder.
Aug 14 19:41:02 haddock mealie[2543954]: Traceback (most recent call last):
Aug 14 19:41:02 haddock mealie[2543954]:   File "/nix/store/z9a8pij846xx0yh29ygc6lk2m9iq6ch1-mealie-1.11.0/lib/python3.12/site-packages/mealie/routes/admin/admin_backups.py", line 105, in import_one
Aug 14 19:41:02 haddock mealie[2543954]:     backup.restore(file)
Aug 14 19:41:02 haddock mealie[2543954]:   File "/nix/store/z9a8pij846xx0yh29ygc6lk2m9iq6ch1-mealie-1.11.0/lib/python3.12/site-packages/mealie/services/backups_v2/backup_v2.py", line 101, in restore
Aug 14 19:41:02 haddock mealie[2543954]:     self.db_exporter.restore(database_json)
Aug 14 19:41:02 haddock mealie[2543954]:   File "/nix/store/z9a8pij846xx0yh29ygc6lk2m9iq6ch1-mealie-1.11.0/lib/python3.12/site-packages/mealie/services/backups_v2/alchemy_exporter.py", line 164, in restore
Aug 14 19:41:02 haddock mealie[2543954]:     command.upgrade(alembic_cfg, alembic_version)
Aug 14 19:41:02 haddock mealie[2543954]:   File "/nix/store/78sps7nkzmii8k6l9plwqj2c9lcs0qiz-python3.12-alembic-1.13.1/lib/python3.12/site-packages/alembic/command.py", line 383, in upgrade
Aug 14 19:41:02 haddock mealie[2543954]:     script = ScriptDirectory.from_config(config)
Aug 14 19:41:02 haddock mealie[2543954]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Aug 14 19:41:02 haddock mealie[2543954]:   File "/nix/store/78sps7nkzmii8k6l9plwqj2c9lcs0qiz-python3.12-alembic-1.13.1/lib/python3.12/site-packages/alembic/script/base.py", line 226, in from_config
Aug 14 19:41:02 haddock mealie[2543954]:     return ScriptDirectory(
Aug 14 19:41:02 haddock mealie[2543954]:            ^^^^^^^^^^^^^^^^
Aug 14 19:41:02 haddock mealie[2543954]:   File "/nix/store/78sps7nkzmii8k6l9plwqj2c9lcs0qiz-python3.12-alembic-1.13.1/lib/python3.12/site-packages/alembic/script/base.py", line 107, in __init__
Aug 14 19:41:02 haddock mealie[2543954]:     raise util.CommandError(
Aug 14 19:41:02 haddock mealie[2543954]: alembic.util.exc.CommandError: Path doesn't exist: '/nix/store/z9a8pij846xx0yh29ygc6lk2m9iq6ch1-mealie-1.11.0/alembic'.  Please use the 'init' command to create a new scripts folder.
Aug 14 19:41:02 haddock mealie[2543954]: INFO     2024-08-14T19:41:02 - [192.168.1.1:0] 500 Internal Server Error "POST /api/admin/backups/mealie_2024.06.10.22.49.23.zip/restore HTTP/1.1"
```

Performing this operation actually borks the Mealie install too. Presumably because it's dropping the database before performing the backup :grimacing:.

From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't restore Mealie backup
Date: Mon, 08 Jul 2024 01:30:03 +0000
Message-ID: <325391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325391
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm attempting to restore a backup of Mealie using the built-in restore tool, but I'm running into an error:

```console
ERROR    2024-07-07T18:20:53 - Path doesn't exist: '/nix/store/c3z2jp21qqr97j2bssmz89d7x9krkjf9-python3.11-mealie-1.9.0/lib/python3.11/site-packages/alembic'.  Please use the 'init' command to create a new scripts folder.
Traceback (most recent call last):
  File "/nix/store/c3z2jp21qqr97j2bssmz89d7x9krkjf9-python3.11-mealie-1.9.0/lib/python3.11/site-packages/mealie/routes/admin/admin_backups.py", line 105, in import_one
    backup.restore(file)
  File "/nix/store/c3z2jp21qqr97j2bssmz89d7x9krkjf9-python3.11-mealie-1.9.0/lib/python3.11/site-packages/mealie/services/backups_v2/backup_v2.py", line 101, in restore
    self.db_exporter.restore(database_json)
  File "/nix/store/c3z2jp21qqr97j2bssmz89d7x9krkjf9-python3.11-mealie-1.9.0/lib/python3.11/site-packages/mealie/services/backups_v2/alchemy_exporter.py", line 158, in restore
    command.upgrade(alembic_cfg, alembic_version)
  File "/nix/store/7s0lpzck4khnaxbbvg5vj49cpwz5pkgr-python3.11-alembic-1.13.1/lib/python3.11/site-packages/alembic/command.py", line 383, in upgrade
    script = ScriptDirectory.from_config(config)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/7s0lpzck4khnaxbbvg5vj49cpwz5pkgr-python3.11-alembic-1.13.1/lib/python3.11/site-packages/alembic/script/base.py", line 226, in from_config
    return ScriptDirectory(
           ^^^^^^^^^^^^^^^^
  File "/nix/store/7s0lpzck4khnaxbbvg5vj49cpwz5pkgr-python3.11-alembic-1.13.1/lib/python3.11/site-packages/alembic/script/base.py", line 107, in __init__
    raise util.CommandError(
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use this Mealie configuration:

```nix
services.mealie = {
  enable = true;
  package = pkgs.mealie.overrideAttrs (o: {
    patches = (o.patches or [ ]) ++ [
      (pkgs.fetchpatch {
        url = "https://github.com/mealie-recipes/mealie/commit/445754c5d844ccf098f3678bc4f3cc9642bdaad6.patch";
        hash = "sha256-ZdATmSYxhGSjoyrni+b5b8a30xQPlUeyp3VAc8OBmDY=";
        revert = true;
      })
    ];
  });
};
```

3. Sign in as an administrator
4. Attempt to restore a backup

### Expected behavior
The restore succeeds

### Notify maintainers

@litchipi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.34, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.1`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325391

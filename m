From: "bee1850" <bee1850@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgadmin4 service fails to start in and out of declarative container
Date: Tue, 28 Nov 2023 11:46:12 +0000
Message-ID: <270624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270624
X-GitHub-Login: bee1850
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After declaring the pgadmin4 service along with the postgresql service, the pgadmin4 service fails to start with the following error:
```
Nov 28 11:56:20 database pgadmin-pre-start[268]: During handling of the above exception, another exception occurred:
Nov 28 11:56:20 database pgadmin-pre-start[268]: Traceback (most recent call last):
Nov 28 11:56:20 database pgadmin-pre-start[268]:   File "/nix/store/6pgy07z6ycg2g3q2rqmhyf7ggsz1z7qf-pgadmin-7.7/bin/.pgadmin4-setup-wrapped", line 9, in <module>
Nov 28 11:56:20 database pgadmin-pre-start[268]:     sys.exit(main())
Nov 28 11:56:20 database pgadmin-pre-start[268]:              ^^^^^^
Nov 28 11:56:20 database pgadmin-pre-start[268]:   File "/nix/store/6pgy07z6ycg2g3q2rqmhyf7ggsz1z7qf-pgadmin-7.7/lib/python3.11/site-packages/pgadmin4/setup.py", line 223, in main
Nov 28 11:56:20 database pgadmin-pre-start[268]:     app = create_app()
Nov 28 11:56:20 database pgadmin-pre-start[268]:           ^^^^^^^^^^^^
Nov 28 11:56:20 database pgadmin-pre-start[268]:   File "/nix/store/6pgy07z6ycg2g3q2rqmhyf7ggsz1z7qf-pgadmin-7.7/lib/python3.11/site-packages/pgadmin4/pgadmin/__init__.py", line 477, in create_app
Nov 28 11:56:20 database pgadmin-pre-start[268]:     run_migration_for_sqlite()
Nov 28 11:56:20 database pgadmin-pre-start[268]:   File "/nix/store/6pgy07z6ycg2g3q2rqmhyf7ggsz1z7qf-pgadmin-7.7/lib/python3.11/site-packages/pgadmin4/pgadmin/__init__.py", line 414, in run_migration_for_sqlite
Nov 28 11:56:20 database pgadmin-pre-start[268]:     upgrade_db()
Nov 28 11:56:20 database pgadmin-pre-start[268]:   File "/nix/store/6pgy07z6ycg2g3q2rqmhyf7ggsz1z7qf-pgadmin-7.7/lib/python3.11/site-packages/pgadmin4/pgadmin/__init__.py", line 395, in upgrade_db
Nov 28 11:56:20 database pgadmin-pre-start[268]:     backup_db_file()
Nov 28 11:56:20 database pgadmin-pre-start[268]:   File "/nix/store/6pgy07z6ycg2g3q2rqmhyf7ggsz1z7qf-pgadmin-7.7/lib/python3.11/site-packages/pgadmin4/pgadmin/__init__.py", line 383, in backup_db_file
Nov 28 11:56:20 database pgadmin-pre-start[268]:     raise RuntimeError('Migration failed')
Nov 28 11:56:20 database pgadmin-pre-start[268]: RuntimeError: Migration failed
Nov 28 11:56:20 database systemd[1]: pgadmin.service: Control process exited, code=exited, status=1/FAILURE
Nov 28 11:56:20 database systemd[1]: pgadmin.service: Failed with result 'exit-code'.
Nov 28 11:56:20 database systemd[1]: Failed to start pgadmin.service.
Nov 28 11:56:20 database systemd[1]: pgadmin.service: Consumed 1.667s CPU time.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Add the following configuration to your configuration.nix :
```nix
containers.database =
    {
      config =
        { config, pkgs, ... }:
         {
          system.stateVersion = "23.05";
          services.postgresql.enable = true;
          services.pgadmin.enable = true;
          services.pgadmin.initialEmail = "bee1850@example.com";
          services.pgadmin.initialPasswordFile = pkgs.writeText "pgadminPW" ''
            admin
          '';
        };
    };
```
3. rebuild the system
4. root-login into the container and run `systemctl status pgadmin.service`

### Expected behavior
pgadmin4 7.7 runs normally.

### Additional context
I am on the NixOS unstable channel.
The container and its remnants in /var/lib/nixos-containers were removed before trying to start again (there should be no "old" database)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.11 (Tapir), 23.11.20231119.e4ad989`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 
[user@system:~]$ nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270624

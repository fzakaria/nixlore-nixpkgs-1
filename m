From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgmatic service cannot find cat or pg_dump
Date: Wed, 24 Jul 2024 08:39:19 +0000
Message-ID: <329602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329602
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I've set up a borgmatic backup script using the borgmatic service. I can run the backup manually by running `borgmatic` as root, but `systemctl start borgmatic.service` fails with the following error:

```
Jul 24 08:06:55 foo systemd[1]: Starting borgmatic backup...
Jul 24 08:07:56 foo borgmatic[4134]: INFO borgbase: Creating archive
Jul 24 08:07:56 foo borgmatic[4134]: INFO ssh://myrepo.repo.borgbase.com/./repo: Dumping PostgreSQL databases
Jul 24 08:07:57 foo borgmatic[4134]: WARNING ssh://myrepo.repo.borgbase.com/./repo: Ignoring configured "read_special" value of false, as true is needed for database hooks.
Jul 24 08:07:58 foo borgmatic[4134]: INFO passcommand supplied in BORG_PASSCOMMAND failed: [Errno 2] No such file or directory: 'cat'
Jul 24 08:07:58 foo borgmatic[4134]: CRITICAL borgbase: Error running actions for repository
Jul 24 08:07:58 foo borgmatic[4134]: CRITICAL Command 'borg create --compression auto,lzma --one-file-system --read-special --info ssh://myrepo.repo.borgbase.com/./repo::{hostname}-{now:%Y-%m-%dT%H:%M:%S.%f} /etc/borgmatic/config.yaml /root/.borgmatic' returned non-zero exit status 2.
Jul 24 08:07:58 foo borgmatic[4134]: CRITICAL /etc/borgmatic/config.yaml: An error occurred
Jul 24 08:07:58 foo borgmatic[4134]: CRITICAL
Jul 24 08:07:58 foo borgmatic[4134]: CRITICAL summary:
Jul 24 08:07:58 foo borgmatic[4134]: CRITICAL /etc/borgmatic/config.yaml: An error occurred
Jul 24 08:07:58 foo borgmatic[4134]: CRITICAL borgbase: Error running actions for repository
Jul 24 08:07:58 foo borgmatic[4134]: CRITICAL passcommand supplied in BORG_PASSCOMMAND failed: [Errno 2] No such file or directory: 'cat'
Jul 24 08:07:58 foo borgmatic[4134]: CRITICAL Command 'borg create --compression auto,lzma --one-file-system --read-special --info ssh://myrepo.repo.borgbase.com/./repo::{hostname}-{now:%Y-%m-%dT%H:%M:%S.%f} /etc/borgmatic/config.yaml /root/.borgmatic' returned non-zero exit status 2.
Jul 24 08:07:58 foo borgmatic[4134]: CRITICAL
Jul 24 08:07:58 foo borgmatic[4134]: CRITICAL Need some help? https://torsion.org/borgmatic/#issues
Jul 24 08:07:58 foo systemd-inhibit[4133]: /nix/store/bpfcj0anz5f75zx5vc2sgs3lnhaa10ix-borgmatic-1.8.11/bin/borgmatic failed with exit status 1.
Jul 24 08:07:58 foo systemd[1]: borgmatic.service: Main process exited, code=exited, status=1/FAILURE
Jul 24 08:07:58 foo systemd[1]: borgmatic.service: Failed with result 'exit-code'.
Jul 24 08:07:58 foo systemd[1]: Failed to start borgmatic backup.
Jul 24 08:07:58 foo systemd[1]: borgmatic.service: Consumed 2.222s CPU time, received 22.0K IP traffic, sent 4.5K IP traffic.
```

Here is the service definition I used:

```nix
  services.borgmatic = {
    enable = true;
    settings = {
      repositories = [{
        path = "ssh://myrepo.repo.borgbase.com/./repo";
        label = "borgbase";
      }];
      encryption_passcommand =
        "cat ${config.age.secrets.borg_passphrase.path}";
      ssh_command = "ssh -i /run/keys/id_ed25519_borgbase";
      compression = "auto,lzma";
      postgresql_databases = [{
        name = "foodb";
        username = "postgres";
        # "custom" allows us to use pg_restore (and borgmatic) to restore the
        # database
        format = "custom";
        # Compression is handled by borg
        options = "--compress=0";
      }];
      source_directories = [ ];
    };
  };
```

I then tried to pass an absolute path to cat, by replacing `cat` with `${pkgs.coreutils}/bin/cat` and got the following similar error:

```
Jul 24 08:23:32 foo systemd[1]: Starting borgmatic backup...
Jul 24 08:24:33 foo borgmatic[4525]: INFO borgbase: Creating archive
Jul 24 08:24:33 foo borgmatic[4525]: INFO ssh://myrepo.repo.borgbase.com/./repo: Dumping PostgreSQL databases
Jul 24 08:24:33 foo borgmatic[4525]: WARNING ssh://myrepo.repo.borgbase.com/./repo: Ignoring configured "read_special" value of false, as true is needed for database hooks.
Jul 24 08:24:35 foo borgmatic[4525]: INFO Creating archive at "ssh://myrepo.repo.borgbase.com/./repo::foo-2024-07-24T08:24:34.194070"
Jul 24 08:24:35 foo borgmatic[4525]: INFO Remote: Storage quota: 5.22 GB out of 9.93 GB used.
Jul 24 08:24:35 foo borgmatic[4525]: INFO Remote: Storage quota: 5.22 GB out of 9.93 GB used.
Jul 24 08:24:35 foo borgmatic[4525]: ERROR /nix/store/agkxax48k35wdmkhmmija2i2sxg8i7ny-bash-5.2p26/bin/sh: line 1: pg_dump: command not found
Jul 24 08:24:35 foo borgmatic[4525]: CRITICAL borgbase: Error running actions for repository
Jul 24 08:24:35 foo borgmatic[4525]: CRITICAL Command 'pg_dump --no-password --clean --if-exists --username postgres --format custom --compress=0 foodb > /root/.borgmatic/postgresql_databases/localhost/foodb' returned non-zero exit status 127.
Jul 24 08:24:35 foo borgmatic[4525]: CRITICAL /etc/borgmatic/config.yaml: An error occurred
Jul 24 08:24:35 foo borgmatic[4525]: CRITICAL
Jul 24 08:24:35 foo borgmatic[4525]: CRITICAL summary:
Jul 24 08:24:35 foo borgmatic[4525]: CRITICAL /etc/borgmatic/config.yaml: An error occurred
Jul 24 08:24:35 foo borgmatic[4525]: CRITICAL borgbase: Error running actions for repository
Jul 24 08:24:35 foo borgmatic[4525]: CRITICAL /nix/store/agkxax48k35wdmkhmmija2i2sxg8i7ny-bash-5.2p26/bin/sh: line 1: pg_dump: command not found
Jul 24 08:24:35 foo borgmatic[4525]: CRITICAL Command 'pg_dump --no-password --clean --if-exists --username postgres --format custom --compress=0 foodb > /root/.borgmatic/postgresql_databases/localhost/foodb' returned non-zero exit status 127.
Jul 24 08:24:35 foo borgmatic[4525]: CRITICAL
Jul 24 08:24:35 foo borgmatic[4525]: CRITICAL Need some help? https://torsion.org/borgmatic/#issues
Jul 24 08:24:35 foo systemd-inhibit[4524]: /nix/store/bpfcj0anz5f75zx5vc2sgs3lnhaa10ix-borgmatic-1.8.11/bin/borgmatic failed with exit status 1.
Jul 24 08:24:35 foo systemd[1]: borgmatic.service: Main process exited, code=exited, status=1/FAILURE
Jul 24 08:24:35 foo systemd[1]: borgmatic.service: Failed with result 'exit-code'.
Jul 24 08:24:35 foo systemd[1]: Failed to start borgmatic backup.
Jul 24 08:24:36 foo systemd[1]: borgmatic.service: Consumed 2.477s CPU time, received 24.4K IP traffic, sent 22.9K IP traffic.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use one of the service definitions above
2. Run `borgmatic` and observe that running it manually works.
3. Run `systemctl start borgmatic.service`
4. Observe the output in `journalctl -fu borgmatic.service`

### Expected behavior

No errors, as both `cat` and `pg_dump` are present on the system, and I can run

### Additional context

I also noticed that borgmatics default value for `source_directories`, `null`, causes an error when the borgmatic service is run.

### Notify maintainers

@imlonghao 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.36, NixOS, 24.11 (Vicuna), 24.11.20240701.7f993cd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329602

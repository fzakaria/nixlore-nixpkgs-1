From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.prometheus.exporters.restic requires write access but it is locked down
Date: Mon, 16 Sep 2024 09:03:54 +0000
Message-ID: <342243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342243
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Prometheus restic-exporter requires write access to the cache directory.
It updates the cache directory timestamp to indicate that the cache is still in use (and from what I gathered also updates the cache if it is incomplete)
If restic can't use the cache many commands become slow.
In this specific case, if a cache directory is specified (the same used by `services.restic.backups.<name>`) the exporter hangs when it tries to execute `restic -r stats ...`

### Steps To Reproduce
Steps to reproduce the behavior:
1. I created a backup using `services.restic.backups.hetzner`
2. Add `services.prometheus.exporters.restic`
I had to
   - disable DynamicUser and set the exporter to run as root, so that it can access the restic backup repository.
   - set user and group to `root` so that the exporter can access the repository and the cache
   - set `Environment = "RESTIC_CACHE_DIR=/var/cache/restic-backups-hetzner";` to make it use the the cache directory used when the backup is created

3. The exporter hangs.
The last time it reported in the systemd journal to be listening on the configured port 15h after the service was started.

When I abort the restic process created by the exporter I get the following output from `journalctl -xfeu prometheus-restic-exporter` after
`sudo kill -s SIGABRT 717738` where `717738` is from the process invoked by the exporter like
```
root      717738 52.5  2.8 4297200704 702744 ?   Sl   10:07   5:25 /nix/store/932b7injh79dppl9sldshc2can5z3m4l-restic-0.17.1/bin/restic -r /mnt/restic_storagebox/backups/myhost -p /run/credentials/prometheus-restic-exporter.service/RESTIC_PASSWORD_FILE --no-lock check
```
```
Sep 16 09:45:25 smarthome prometheus-restic-exporter-start[712438]: 2024-09-16 09:45:25 INFO     Starting Restic Prometheus Exporter
Sep 16 09:45:25 smarthome prometheus-restic-exporter-start[712438]: 2024-09-16 09:45:25 INFO     It could take a while if the repository is remote
Sep 16 09:45:30 smarthome prometheus-restic-exporter-start[712438]: 2024-09-16 09:45:30 ERROR    Unable to collect metrics from Restic. Exception: Error executing restic snapshot command: unable to open cache: chtimes /var/cache/restic-backups-hetzner/4e9d191be3f64af41bb531f6f9c2378ddca03164a4754aa0edfe46139e429044: read-only file system SIGABRT: abort ...
```
5. Allowing write access to the cache directory fixes the issue
   - set `ReadWritePaths = "/var/cache/restic-backups-hetzner";` to allow it to update the cache

Then the exporter succeeds collecting stats.

### Expected behavior

It should at least be more obvious that the exporter is by default configured to not use the cache and configuring a cache location should not make it hang without any output.
The later probably needs fixing in restic or the restic-exporter.

It should be easier to make the exporter run as a user that can access cache and repository.

### Additional context

- That the cache directory is read only seems to come from `ProtectSystem=strict`
https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ProtectSystem=
- restic requires the cache to be writeable https://github.com/restic/restic/issues/3769
- The hint to send SIGABRT to get diagnose information https://github.com/restic/restic/issues/4257
- restic performance issues without cache https://github.com/restic/restic/issues/4591, https://github.com/restic/restic/issues/2126

### Notify maintainers

@MinerSebas I hope it's ok to tag you.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32-hardened1, NixOS, 24.11 (Vicuna), 24.11.20240913.345c263`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/l3amk5lsakpc93him5kry24kax23sn4h-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342243

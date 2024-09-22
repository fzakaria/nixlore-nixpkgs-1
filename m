From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openvswitch: 3.4.0 breaks mandb build in NixOS
Date: Sun, 22 Sep 2024 09:44:19 +0000
Message-ID: <343687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343687
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The manpage of openvswitch 3.4.0 will lead to a man-cache build error in NixOS:
```console
error: builder for '/nix/store/mddwdxa8swh1w075hasqcilp9s7cfzyp-man-cache.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/hrj8rra5c10l38f0pf2mbwnic6q2hz78-etc-man_db.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mmv76hc7pbm1x4sw2vxxji7xr13ljq33-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/96mds146gxspxfsv3alzv8bhlvqmqwri-nixos-system-n100-24.11.20240919.c04d565.drv' failed to build
```
Revert to openvswitch 3.3.0 could fix the issue. Directly run the `mandb` command:
```console
❯ mandb -C man.conf -psc
Processing manual pages under /nix/store/6sdhp2i44anqid2prhjpm1igm466cxvj-openvswitch-3.4.0-man/share/man...
Updating index cache for path `/nix/store/6sdhp2i44anqid2prhjpm1igm466cxvj-openvswitch-3.4.0-man/share/man/man7'. Wait.../etc/profiles/per-user/ltrump/bin/mandb: warning: /nix/store/6sdhp2i44anqid2prhjpm1igm466cxvj-openvswitch-3.4.0-man/share/man/man7/ovsdb-server.7*: competing extensions
/etc/profiles/per-user/ltrump/bin/mandb: warning: /nix/store/6sdhp2i44anqid2prhjpm1igm466cxvj-openvswitch-3.4.0-man/share/man/man7/ovs-actions.7*: competing extensions
/etc/profiles/per-user/ltrump/bin/mandb: warning: /nix/store/6sdhp2i44anqid2prhjpm1igm466cxvj-openvswitch-3.4.0-man/share/man/man7/ovsdb.7*: competing extensions
Updating index cache for path `/nix/store/6sdhp2i44anqid2prhjpm1igm466cxvj-openvswitch-3.4.0-man/share/man/man5'. Wait.../etc/profiles/per-user/ltrump/bin/mandb: warning: failed to store entry for ovsdb(5)
/etc/profiles/per-user/ltrump/bin/mandb: bad fetch on multi key ovsdb	5
/etc/profiles/per-user/ltrump/bin/mandb: index cache /home/ltrump/Codes/manpage-tests/test/70093 corrupt
```
```
// man.conf
MANDB_MAP /nix/store/6sdhp2i44anqid2prhjpm1igm466cxvj-openvswitch-3.4.0-man/share/man /home/ltrump/Codes/manpage-tests/test
```
### Steps To Reproduce
Steps to reproduce the behavior:
run `nixos-rebuild switch` with openvswitch 3.4.0 package added.

### Notify maintainers
@adamcstephens

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11.20240919.c04d565`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.6`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343687

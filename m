From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxc: breaking changes between version 5.21.0 and 6.0.1
Date: Sun, 01 Sep 2024 12:28:37 +0000
Message-ID: <338793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338793
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After LXC was updated from 5.21.0 in channel 24.05, there are a number of changes that break how containers are started and this is a breaking change I didn't expect to happen in the stable channel.

lxc start: when trying to start my container ("mx") I now get the following:
```
# lxc start mx
lxc-start: mx: ../src/lxc/tools/lxc_start.c: lxc_start_main: 267 No container config specified
```
I don't know where the config file lives (or used to live) so I don't know how to fix this. Apparently they took out `lxc config edit` so that no longer works either:
```
# lxc config edit mx
Unknown configuration item: edit
```
### Notify maintainers
@aanderse @adamcstephens @jnsgruk @megheaiulian @mkg20001

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Note: this is where everything still works - I can't have the system running on the newer version because I need this mx container up and running for email.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.11-hardened1, NixOS, 24.05 (Uakari), 24.05.20240701.d032c1a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(markvd): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
The version I tried where lxc fails is `24.05.20240830.6e99f2a`

Thank you.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338793

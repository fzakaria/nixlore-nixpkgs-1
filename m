From: "cscutcher" <cscutcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxd: Since dqlite was updated to 1.18.0 lxd fails with "Error: Failed to start dqlite server: raft_start(): io: LZ4 not available"
Date: Fri, 21 Feb 2025 14:45:57 +0000
Message-ID: <383962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383962
X-GitHub-Login: cscutcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I noticed my lxd service failing to start with the following output;

```
Feb 12 14:36:47 aeryn systemd[1]: Starting LXD Container Management Daemon...
Feb 12 14:36:47 aeryn lxd[3295]: time="2025-02-12T14:36:47Z" level=warning msg="AppArmor support has been disabled because of lack of kernel support"
Feb 12 14:36:47 aeryn lxd[3295]: time="2025-02-12T14:36:47Z" level=warning msg=" - AppArmor support has been disabled, Disabled because of lack of kernel support"
Feb 12 14:36:47 aeryn lxd[3295]: time="2025-02-12T14:36:47Z" level=warning msg=" - Couldn't find the CGroup hugetlb controller, hugepage limits will be ignored"
Feb 12 14:36:47 aeryn lxd[3295]: time="2025-02-12T14:36:47Z" level=warning msg=" - Couldn't find the CGroup network priority controller, per-instance network priority will be ignored. Please use per-device limits.priority instead"
Feb 12 14:36:48 aeryn lxd[3295]: time="2025-02-12T14:36:48Z" level=error msg="Failed to start the daemon" err="Failed to start dqlite server: raft_start(): io: LZ4 not available"
Feb 12 14:36:48 aeryn lxd[3295]: Error: Failed to start dqlite server: raft_start(): io: LZ4 not available
Feb 12 14:36:48 aeryn systemd[1]: lxd.service: Main process exited, code=exited, status=1/FAILURE
Feb 12 14:38:17 aeryn systemd[1]: lxd.service: start-post operation timed out. Terminating.
Feb 12 14:38:17 aeryn systemd[1]: lxd.service: Control process exited, code=killed, status=15/TERM
Feb 12 14:38:17 aeryn systemd[1]: lxd.service: Failed with result 'exit-code'.
Feb 12 14:38:17 aeryn systemd[1]: Failed to start LXD Container Management Daemon.
Feb 12 14:38:17 aeryn systemd[1]: lxd.service: Consumed 292ms CPU time, 225.2M memory peak, 194.9M read from disk, 8K written to disk.
```



### Steps to reproduce

The error occurs immediately when attempting to start lxd;

```console
$ sudo lxd

WARNING[2025-02-21T14:36:38Z] AppArmor support has been disabled because of lack of kernel support
WARNING[2025-02-21T14:36:38Z]  - AppArmor support has been disabled, Disabled because of lack of kernel support
WARNING[2025-02-21T14:36:38Z]  - Couldn't find the CGroup CPU controller, CPU pinning will be ignored
WARNING[2025-02-21T14:36:38Z]  - Couldn't find the CGroup hugetlb controller, hugepage limits will be ignored
WARNING[2025-02-21T14:36:38Z]  - Couldn't find the CGroup network priority controller, per-instance network priority will be ignored. Please use per-device limits.priority instead
ERROR  [2025-02-21T14:36:38Z] Failed to start the daemon                    err="Failed to start dqlite server: raft_start(): io: LZ4 not available"
Error: Failed to start dqlite server: raft_start(): io: LZ4 not available
```

From the fact there's no other reports I can see about this, I assume this doesn't occur with fresh lxd database/state. I have pre-existing state/config in my /var/lib/lxd .

### Expected behaviour

LXD should start

### Screenshots

_No response_

### Relevant log output

```console
WARNING[2025-02-21T14:36:38Z] AppArmor support has been disabled because of lack of kernel support
WARNING[2025-02-21T14:36:38Z]  - AppArmor support has been disabled, Disabled because of lack of kernel support
WARNING[2025-02-21T14:36:38Z]  - Couldn't find the CGroup CPU controller, CPU pinning will be ignored
WARNING[2025-02-21T14:36:38Z]  - Couldn't find the CGroup hugetlb controller, hugepage limits will be ignored
WARNING[2025-02-21T14:36:38Z]  - Couldn't find the CGroup network priority controller, per-instance network priority will be ignored. Please use per-device limits.priority instead
ERROR  [2025-02-21T14:36:38Z] Failed to start the daemon                    err="Failed to start dqlite server: raft_start(): io: LZ4 not available"
Error: Failed to start dqlite server: raft_start(): io: LZ4 not available
```

### Additional context

I bisected nixpkgs to discover where things broke as it's quite easy to test with `(nix build '.#lxd-lts' || nix build '.#lxd' ) && sudo result/bin/lxd`. 

This revealed fb3b671d0ded ("dqlite: 1.16.7 -> 1.18.0") to be the first bad commit.

The dqlite repo shows 1.18.0 includes this change, which I assume is related [[Fix the build when liblz4 is missing and test it by cole-miller · Pull Request #693 · canonical/dqlite](https://github.com/canonical/dqlite/pull/693)](https://github.com/canonical/dqlite/pull/693).

I assume I could fix this for myself using an override, but I can't see any indication that lz4 support was intentionally deprecated/disabled, so I assume we'd want to fix it in nixpkgs.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(cscutcher): `"home-manager-21.05"`
 - channels(root): `"nixpkgs-21.05.4726.530a53dcbc9"`
 - nixpkgs: `/nix/store/9sc1sk4axpaczgz3zdzjw746m3as0z98-nixpkgs_default.nix`



### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/383962

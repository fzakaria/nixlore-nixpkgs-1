From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: glusterfs
Date: Sat, 06 Jul 2024 17:31:22 +0000
Message-ID: <325079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325079
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

At `master`:
1. `nix build .#glusterfs`

### Build log

Fails at `installCheckPhase`:
```
File "/nix/store/0nmmvyg1xkh6sd88y17i0a3sw4smhq58-glusterfs-11.1/bin/.gluster-eventsapi-wrapped", line 26, in <module>
       >     from gluster.cliutils import (Cmd, node_output_ok, node_output_notok,
       > ModuleNotFoundError: No module named 'gluster'
```
Log: https://termbin.com/rvqq

### Additional context

* Found this issue [while fixing a `ceph` build](https://github.com/NixOS/nixpkgs/pull/325059#issuecomment-2211817301).
* If `installCheckPhase` is disabled, it builds.

### Notify maintainers

CC @7c6f434c (raskin)

### Pending

- [ ] Mark `glusterfs` broken

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325079

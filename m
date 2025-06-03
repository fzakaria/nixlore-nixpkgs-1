From: "N-Parsons" <N-Parsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: x2goserver: Build failure due to broken symlinks
Date: Tue, 03 Jun 2025 09:59:36 +0000
Message-ID: <413544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413544
X-GitHub-Login: N-Parsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I'm having trouble building `x2goserver` on multiple machines using the 25.05 channel. Build attempts error out due to broken symlinks.

### Steps to reproduce

1. Attempt to package with `nix-build '<nixpkgs>' -A x2goserver -K -vv --show-trace`

### Expected behaviour

Package builds without errors

### Screenshots

_No response_

### Relevant log output
```console
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3
shrinking /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3/lib/x2go/libx2go-server-db-sqlite3-wrapper
checking for references to /build/ in /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3...
gzipping man pages under /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3/share/man/
moving /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3/sbin/* to /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3/bin
patching script interpreter paths in /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3
/nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3/lib/x2go/x2gocheckport: interpreter directive changed from "#!/bin/bash" to "/nix/store/1q9lw4r2mbap8rsr8cja46nap6wvrw2p-bash-interactive-5.2p37/bin/bash"
stripping (with command strip and flags -S -p) in  /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3/lib /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3/bin /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3/sbin
ERROR: noBrokenSymlinks: the symlink /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3/nix/store/g0f6kj9lb0nmcahpr4gl1lvnxkwkpljh-nx-libs-3.5.99.26/lib/nx/bin/x2goagent points to a missing target: /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3/nix/store/g0f6kj9lb0nmcahpr4gl1lvnxkwkpljh-nx-libs-3.5.99.26/lib/nx/bin/nxagent
ERROR: noBrokenSymlinks: the symlink /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3/share/x2go/versions/VERSION.x2goserver-x2goagent points to a missing target: /nix/store/0mpaqbfxrhkp6i54wzcpid49fc5f4jdc-x2goserver-4.1.0.3/share/nx/VERSION.nxagent
ERROR: noBrokenSymlinks: found 2 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```
### Additional context

The package builds as expected using the `nixos-24.11` channel.

### System metadata

**Machine 1:**
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.90, NixOS, 24.11 (Vicuna), 24.11.718051.9b5ac7ad4529`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

**Machine 2:**
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.05 (Warbler), 25.05.802491.7c43f080a7f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"agenix, nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/8fbwrdjnkysqayqwc19y2gcw082jd5rq-nixos-25.05/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413544

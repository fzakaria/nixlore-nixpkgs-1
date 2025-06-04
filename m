From: "esp0xdeadbeef" <esp0xdeadbeef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxc: unpriv containers fail to start on 25.05 with "Failed to preserve net namespace"
Date: Wed, 04 Jun 2025 21:14:17 +0000
Message-ID: <414057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414057
X-GitHub-Login: esp0xdeadbeef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

On NixOS 25.05, unprivileged LXC containers fail to start with:

```
ERROR    start - ../src/lxc/start.c:lxc_spawn:1832 - Permission denied - Failed to preserve net namespace
```
This issue does not occur on 24.11 or nixos-unstable.

### Steps to reproduce

Use NixOS 25.05 (https://hydra.nixos.org/build/299185971/log)

Set up a working unprivileged container config

Run:
```bash
systemd-run --user --scope --property=Delegate=yes \
  lxc-start -n test-container --logfile /tmp/test-container.log --logpriority DEBUG
```

Will fail.

### Expected behaviour

Container starts successfully (as it does on 24.11 (https://hydra.nixos.org/build/299168864) and unstable (https://hydra.nixos.org/build/298486936)).

### Screenshots

_No response_

### Relevant log output

```console
lxc-start test-container ERROR start - ../src/lxc/start.c:lxc_spawn:1832 - Permission denied - Failed to preserve net namespace
lxc-start test-container ERROR start - ../src/lxc/start.c:__lxc_start:2147 - Failed to spawn container "test-container"
lxc-start test-container WARN  conf - ../src/lxc/conf.c:lxc_delete_network:3596 - Failed to delete network
lxc-start test-container ERROR lxc_start - ../src/lxc/tools/lxc_start.c:main:308 - The container failed to start
```

### Additional context

Additional context
 - Working on: nixos-24.11, nixos-unstable (confirmed as of 2025-06-04)

 - Broken on: nixos-25.05

Tests (nixos/tests/lxc/default.nix) are unchanged across versions

Upstream bug report: https://github.com/lxc/lxc/issues/4556



### System metadata

I cant right now :(, check the hydra build logs:

https://hydra.nixos.org/job/nixos/release-25.05/nixos.tests.lxc.x86_64-linux

### Notify maintainers


@aanderse
@adamcstephens
@jnsgruk
@megheaiulian
@mkg20001 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414057

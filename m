From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incus VM image does enable hotplugged CPU cores
Date: Wed, 17 Apr 2024 15:31:08 +0000
Message-ID: <304816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304816
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Incus allow CPU hotplugging, but the cores remain offline in the NixOS VM image.

### Steps To Reproduce
Steps to reproduce the behavior:
1. incus launch images:nixos/unstable nixos-cpu-hotplug
2. incus config set nixos-cpu-hotplug limits.cpu 2
3. incus shell nixos-cpu-hotplog
4. check online state of CPU cores, e.g., using htop or the sysfs

### Expected behavior
Hot plugged CPU cores need to be brought online to become usable.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Installing the following rule sets hotplugged CPU online.
https://github.com/openSUSE/udev-extra-rules/blame/master/80-hotplug-cpu-mem.rules#L10

The question that remains is whether to have the rules downstream or try to bring them upstream. I tested Ubuntu 24.04 for example, and they didn't have udev rules for that as well, so the ecosystem would likely benefit.

### Notify maintainers
@aanderse
@adamcstephens
@jnsgruk
@mkg20001

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.26, NixOS, 24.05 (Uakari), 24.05pre611350.cfd6b5fc90b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05pre611350.cfd6b5fc90b1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304816

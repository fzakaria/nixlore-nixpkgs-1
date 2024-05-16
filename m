From: "freekvh" <freekvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incus containers nor VMs have networking
Date: Thu, 16 May 2024 14:45:59 +0000
Message-ID: <312229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312229
X-GitHub-Login: freekvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Creating incus container or VMs works but they can't access the internet

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install incus according to instructions: https://linuxcontainers.org/incus/docs/main/installing/ (click NixOS)
2. Start an Ubuntu 24.04 VM: `incus launch images:ubuntu/24.04 ubuntu-2404 --vm`
3. Enter the VM: `incus exec ubuntu-2404 -- bash`
4. Ping google `ping google.com`
5. See result: `ping: google.com: Temporary failure in name resolution`

### Expected behavior
There is no network connection, no IPv4 address, I expect to be able to ping other machines

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The problem is descibed in the Incus repo here but the conclusion is that there is something NixOS specific that is not working: https://github.com/lxc/incus/issues/525

### Notify maintainers

@aanderse
@adamcstephens
@jnsgruk
@megheaiulian
@mkg20001

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.7122.9ddcaffecdf0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312229

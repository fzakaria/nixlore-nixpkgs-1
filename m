From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.initrd.systemd.enable breaks the boot.initrd.network.ssh.authorizedKeys
Date: Thu, 07 Mar 2024 11:24:13 +0000
Message-ID: <294032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294032
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If `boot.initrd.systemd.enable=true` and `boot.initrd.systemd.users.root.shell` is used instead of `boot.initrd.network.ssh.shell`, authorizedKeys aren't propagated properly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have ssh enabled and functional in initrd.
2. Enable `boot.initrd.systemd.enable`.
3. Observe the warning "trace: warning: Please set 'boot.initrd.systemd.users.root.shell' instead of 'boot.initrd.network.ssh.shell'"
4. Do as it says.
5. Fail to log into initrd due to public key no longer being accepted.

### Expected behavior
Initrd is still accessible over ssh.

### Additional context
This is nixpkgs-unstable at 1536926ef5621b09bba54035ae2bb6d806d72ac8.

### Notify maintainers

@maralorn @ElvishJerricco @nikstur

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240229.1536926`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/root/.config/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294032

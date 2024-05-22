From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sysinit-reactivation.target takes ages on `nixos rebuild`
Date: Wed, 22 May 2024 14:37:05 +0000
Message-ID: <313696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313696
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As reported [here](https://discourse.nixos.org/t/nixos-switch-rebuild-quite-long-to-run-restarting-sysinit-reactivation-target/40955) and confirmed by others, when I run `nixos-rebuild switch` without anything new, it takes like 4s to start printing `setting up /etc` (so to finish building)… but then it takes 1mn40s just to run `restarting sysinit-reactivation.target`:
```
$ time sudo nixos-rebuild switch
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
activating the configuration...
setting up /etc...
reloading user units for leo...
restarting sysinit-reactivation.target
sudo nixos-rebuild switch  0,01s user 0,01s system 0% cpu 1:40,76 total
```
This is a really long time for not much, which is annoyingly long when we need to apply many changes to our configuration sequentially.

Is it normal? Why is it taking so long? It seems like it would be more efficient to just reboot to apply the changes :-P Is there any plan to make this faster somehow?

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nixos-rebuild switch`

### Expected behavior
Not 2mn long for a no-op.

### Metadata

Using b8697e57f10292a6165a20f03d2f42920dfaf973
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313696

From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Earlyoom doesn't work
Date: Sat, 27 Apr 2024 09:30:23 +0000
Message-ID: <307170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307170
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I enabled earlyoom, but it doesn't trigger under high memory pressure, and the kernel OOM killer activated instead.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable earlyoom
2. Make sure earlyoom is running by `systemctl status earlyoom`
3. Run `tail /dev/zero`
4. Check earlyoom's log by `journalctl -u earlyoom | grep sending`

### Expected behavior
Earlyoom kills the process and logs something like `Feb 20 10:59:34 debian earlyoom[10231]: sending SIGTERM to process 7378 uid 1000 "tail": oom_score 156, VmRSS 4962 MiB`, as explained in its README.

### Screenshots
![图片](https://github.com/NixOS/nixpkgs/assets/12882091/12364178-6189-4a27-b3f4-d5e46a38c42b)

### Additional context
I also have `zramSwap.enable = true` set. Not sure whether it is relevant.

### Notify maintainers
@AndersonTorres

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28-xanmod1, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307170

From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd's out-of-memory killer (`oomd`) is turned on, despite kernel OoM killer (`mglru`) also being enabled on kernels past 6.2 (NixOS 24.05+)
Date: Thu, 29 Aug 2024 12:51:36 +0000
Message-ID: <338175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338175
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
From nixOS 24.05 onward, there are two Out-of-Memory killers turned on, the userspace implementation via `systemd-oomd` and the kernel implementation via `mglru`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `systemd.oomd.enable` is `true` by default
2. `cat /sys/kernel/mm/lru_gen/enabled` returns `0x0007`, which means enabled

### Expected behavior
Either systemd's or the kernel's OoM killer should be disabled, as running two of them concurrently is counterproductive.
MGLRU is widely considered to be better, so probably "systemd-oomd" should be turned off.
This can be achieved by setting `systemd.oomd.enable` to `false` by default, for nixOS versions past 23.11.

### Notify maintainers
@lf- 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338175

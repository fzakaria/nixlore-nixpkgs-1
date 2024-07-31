From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BUG: Ananicy does not work anymore on nixos-unstable
Date: Wed, 31 Jul 2024 15:13:34 +0000
Message-ID: <331320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331320
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Neither the original `ananicy`, nor the `ananicy-cpp` programs support cgroupsv2 which only creates issues because systemd deprecated cgroupsv1. On boot, systemd itself throws the error `Refusing to run under cgroup v1, SYSTEMD_CGROUP_ENABLE_LEGACY_FORCE=1 not specified on kernel command line at boot after update`, and if that cmdline parameter is added my system boots slower.

I think that these two programs and the subsequent module that enables them should be removed from nixpkgs at least until the programs migrate to cgroupsv2, or (bad idea) enable that kernel cmdline parameter if ananicy is enabled

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run NixOS unstable
2. enable ananicy

### Expected behavior
Not applicable

### Screenshots
Not applicable

### Additional context
- Initially I made an issue on NixOS Discourse where I didn't initially know what was at fault: https://discourse.nixos.org/t/getting-refusing-to-run-under-cgroup-v1-at-boot-after-update/49924
- I created an issue on the Ananicy-Cpp GitLab repo regarding this issue: https://gitlab.com/ananicy-cpp/ananicy-cpp/-/issues/74
- Original Ananicy program is archived so there wasn't any point in creating an issue in there.
- I'll be happy to make a PR by myself for a solution to this, I just want some feedback and to say that this issue exists.

### Notify maintainers
@Artturin
@JohnRTitor

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1-zen1, NixOS, 24.11 (Vicuna), 24.11.20240728.52ec9ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331320

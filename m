From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gamemode is unable to change the processor scheduler
Date: Sun, 14 Jan 2024 17:18:24 +0000
Message-ID: <280976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280976
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
gamemode is unable to change the processor scheduler

### Steps To Reproduce
Steps to reproduce the behavior:
1. set any (schedutil for example) CPU scheduler as default (`powerManagement.cpuFreqGovernor = "schedutil";`)
2. set `programs.gamemode.enable` and `programs.gamemode.enableRenice` to true, set `programs.gamemode.settings.general.desiredgov` to different CPU scheduler (performance for example)
3. run any command with `gamemoderun` and check logs of service (`journalctl --user -e -u gamemoded`), there will be pkexec "Not authorized" errors. Or run `/run/wrappers/bin/gamemoded -t` it will report that tests failing

### Expected behavior
The CPU scheduler is changed to the one specified in `programs.gamemode.settings.general.desiredgov` for the duration of the execution of the gamemoderun command, and then returned to the default value

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

tested on nixpkgs commit `317484b1ead87b9c1b8ac5261a8d2dd748a0492d`

### Notify maintainers

@kira-bruneau

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.9-xanmod1, NixOS, 24.05 (Uakari), 24.05.20240108.317484b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/wckjmzcqc347li9r9154nvav82f22g8n-0g53xyh39z3y90p4d8r341wbqyjy1zhl-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280976

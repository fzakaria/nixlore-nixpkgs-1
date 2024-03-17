From: "addy419" <addy419@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asusd-user service fails to start - core dump
Date: Sun, 17 Mar 2024 20:14:15 +0000
Message-ID: <296743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296743
X-GitHub-Login: addy419
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Asus Daemon from the latest nixos-unstable core dumps. Can someone help me on how to debug this?

### Steps To Reproduce
Steps to reproduce the behavior:
1. systemctl --user start asusd-user.service

### Expected behavior
Service should start

### Additional context
```
~ ➜ systemctl --user status asusd-user.service
× asusd-user.service - ASUS User Daemon
     Loaded: loaded (/etc/systemd/user/asusd-user.service; linked-runtime; preset: enabled)
    Drop-In: /nix/store/yz0mj4ddqzw4ynfqbkp9w5r2vz3ikfgs-user-units/asusd-user.service.d
             └─overrides.conf
     Active: failed (Result: core-dump) since Sun 2024-03-17 20:01:48 GMT; 6s ago
   Duration: 54ms
    Process: 3799 ExecStartPre=/nix/store/mb488rr560vq1xnl10hinnyfflcrd51n-coreutils-9.4/bin/sleep 2 (code=exited, status=0/SUCCESS)
    Process: 3801 ExecStart=/nix/store/nrkpkxh6g4j41rsb4ppcbqy3l0i1d5p6-asusctl-5.0.7/bin/asusd-user (code=dumped, signal=ABRT)
   Main PID: 3801 (code=dumped, signal=ABRT)
        CPU: 7ms

Mar 17 20:01:47 orca systemd[2175]: asusd-user.service: Failed with result 'core-dump'.
Mar 17 20:01:48 orca systemd[2175]: asusd-user.service: Scheduled restart job, restart counter is at 2.
Mar 17 20:01:48 orca systemd[2175]: asusd-user.service: Start request repeated too quickly.
Mar 17 20:01:48 orca systemd[2175]: asusd-user.service: Failed with result 'core-dump'.
Mar 17 20:01:48 orca systemd[2175]: Failed to start ASUS User Daemon.
```
### Notify maintainers
@K900 @aacebedo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0, NixOS, 24.05 (Uakari), 24.05.20240314.d691274`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.0`
 - nixpkgs: `/nix/store/9mf8fkjw3vw1gm4s6j5fqlwrv5wf2knf-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296743

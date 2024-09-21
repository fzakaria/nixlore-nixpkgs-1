From: "dmitry-boreysha" <dmitry-boreysha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't run borgmatic.service under user privileges
Date: Sat, 21 Sep 2024 08:18:19 +0000
Message-ID: <343454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343454
X-GitHub-Login: dmitry-boreysha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I use a stable channel of NixOS and have _borgmatic-1.8.11_ version.
I did all needed settings for my backup usage task and I can run it into command line interface.
But when I tried to schedule it with _borgmatic.timer_ or just run as a service I got errors in my log.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and set _borgmatic_
2. Check if I can run into cli -  yes, without any errors.
3. Check if I can schedule _borgmatic_ or launch it as a service - no, I get errors and _borgmatic_ doesn't run:
```console
% systemctl status --user borgmatic.service
× borgmatic.service - borgmatic backup
     Loaded: loaded (/home/dmitry/.config/systemd/user/borgmatic.service; linked; preset: enabled)
     Active: failed (Result: exit-code) since Sat 2024-09-21 10:47:51 +03; 2s ago
TriggeredBy: ○ borgmatic.timer
    Process: 27468 ExecStartPre=/nix/store/mr63za5vkxj0yip6wj3j9lya2frdm3zc-coreutils-9.5/bin/sleep 3m (code=exited, status=214/SETSCHEDULER)
        CPU: 965us

Sep 21 10:47:51 nixos-hp (sleep)[27468]: borgmatic.service: Failed to set up CPU scheduling: Operation not permitted
Sep 21 10:47:51 nixos-hp systemd[1605]: Starting borgmatic backup...
Sep 21 10:47:51 nixos-hp systemd[1605]: borgmatic.service: Control process exited, code=exited, status=214/SETSCHEDULER
Sep 21 10:47:51 nixos-hp systemd[1605]: borgmatic.service: Failed with result 'exit-code'.
Sep 21 10:47:51 nixos-hp systemd[1605]: Failed to start borgmatic backup.
```

### Expected behavior
I want to launch _borgmatic_ on my schedule.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7-xanmod1, NixOS, 24.05 (Uakari), 24.05.20240918.dbebdd6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/2bgr2mxzslxfn3cd4ifjw7s68x91dki5-source`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343454

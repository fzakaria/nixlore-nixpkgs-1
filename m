From: "OptimoSupreme" <OptimoSupreme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module request: auto-upgrade
Date: Sat, 14 Dec 2024 02:44:13 +0000
Message-ID: <365085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365085
X-GitHub-Login: OptimoSupreme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

I think the [auto-upgrade](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/tasks/auto-upgrade.nix) module could really use a WakeSystem option. It's important for many desktop systems that sleep to still be able to upgrade during downtime. The persistent option is fine for some people, but for lower end systems or systems with limited bandwidth, upgrading right when someone gets on the computer will lead to poor performance.

I tried to implement this myself but couldn't get it to work. Perhaps I was close, perhaps I was way off. Here's what I tried adding:
```
...
      wakeSystem = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = ''
          Whether to allow the system to wake from sleep to perform automatic upgrades.
          If true, the systemd timer will have `WakeSystem=true` set.
        '';
      };
...
```
and
```
...
    systemd.timers.nixos-upgrade = {
      timerConfig = {
        RandomizedDelaySec = cfg.randomizedDelaySec;
        FixedRandomDelay = cfg.fixedRandomDelay;
        Persistent = cfg.persistent;
        WakeSystem = cfg.wakeSystem;
      };
    };
...
```
## Notify maintainers

-----

Note for maintainers: Please tag this issue in your PR.

---
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365085

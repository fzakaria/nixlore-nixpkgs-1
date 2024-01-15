From: "mpapamanz" <mpapamanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow in logind to specify a delay for hibernating when using "sleep-then-hibernating"
Date: Mon, 15 Jan 2024 06:42:36 +0000
Message-ID: <281081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281081
X-GitHub-Login: mpapamanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Per [suspend-then-hibernate documentation](https://www.freedesktop.org/software/systemd/man/latest/systemd-sleep.conf.html#suspend-then-hibernate), the system can hibernate in 2 cases
1. When the battery is <= 5% (pretty risky for the battery imo but better than 0%)
2. After `n` seconds when `HibernateDelaySec=n` (in the `[Sleep]` section of logind.conf) is set

Currently logind.nix doesn't allow to set HibernateDelaySec (nor any other parameter in `[Sleep]` if I read the nix file correctly).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.logind.lidSwitch = "sleep-then-hibernate"
4. Get confused there isn't a `services.logind.hibernateDelay`
5. File this bug :smile:

### Expected behavior
Have a `services.logind.hibernateDelay` (or similar) option that sets
```[Sleep]
HibernateDelaySec=
```
### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
This is relevant for a laptop that, for example, it is used at a desk. Then it is necessary to go to a meeting and open the laptop from the meeting room (without waiting 1m till the system is restored from disk). On the other hand, it is desirable at the end of the day when the lid is closed for good that the system is hibernate and the additional restore time is acceptable.
This can be achieved with sleep-then-hibernate + HibernateDelaySec set to 30m (or something like that)

Having only sleep causes overheating when the laptop is carried around, (relatively) fast battery draining and risking to damage the battery if it reaches 0% (current batteries get damaged when they reach <5-10%)
Having only hibernate is inconvenient when the lid is closed for a small amount of time (e.g., time to go to a meeting room)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

`` - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 23.11 (Tapir), 23.11.1779.cf28ee258fd5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281081

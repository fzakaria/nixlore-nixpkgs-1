From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab: race condition of restarting coupled DB services ends up in gitlab being inactive
Date: Mon, 05 Feb 2024 17:02:48 +0000
Message-ID: <286530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286530
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In the NixOS gitlab module, the fleet of Gitlab component services is strongly coupled to the (local) postgresql and – via sidekiq – to Redis. On a systemd unit dependency level, this happens via a `bindsTo` relationship and causes the other services to be stopped and (re)started when just one of them is instructed to do so.
Unfortunately, there can be several edge cases where the system ends up with not all of the components being in the desired state (mostly up).

### Steps To Reproduce
Steps to reproduce the behavior:
This issue is a subtle race condition, so I choose to describe the general problematic setup instead of trying to engineer a reproducer:
I've encountered a situation where both `redis-gitlab.service` and `postgresql.service` where restarted (stop and start) at system switch time due to changed configuration. This triggered Gitlab to be stopped as well. Unfortunately the service(s) was in its startup (*Activating*) phase and stayed inactive.

### Expected behavior
The expectation is that Gitlab comes back after the dependency restart.

### Potential Fixes

Instead of continuing to tune the strongly-tied, evermore complex inter-service dependencies I propose to decouple postgresql and redis from the rest of the gitlab services. I'll open a WIP pr on this.

### Notify maintainers

@globin @krav @talyz @yayayayaka @yu-re-ka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.146, NixOS, 23.11 (Tapir), 23.11.dev3109.af2cc4b3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286530

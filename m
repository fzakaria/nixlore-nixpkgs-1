From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd initrd does not manage hardware watchdog
Date: Fri, 03 Jan 2025 01:52:09 +0000
Message-ID: <370446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370446
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

systemd initrd does not respect the `systemd.watchdog` config and does not manage the hardware watchdog.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Configure `systemd.watchdog.runtimeTime = "30s"`.
2. `/etc/systemd/system.conf` in the fully booted system contains `RuntimeWatchdogSec=30s`.
3. `/etc/systemd/system.conf` in the initrd doesn't set `RuntimeWatchdogSec`.

## Expected behavior

systemd in stage 1 should respect the same watchdog settings as in stage 2.

## Additional context

I manually configured the watchdog in systemd initrd with
```nix
{
  boot.initrd.systemd.extraConfig = ''
    RuntimeWatchdogSec=60s
  '';
}
```
and triggered a kernel panic with an initrd service. The system correctly reset after a minute.

## Notify maintainers

@ElvishJerricco @mdlayher

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370446

From: "imoBooze" <imoBooze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUPS daemon is always started on boot when Avahi is enabled
Date: Sun, 13 Oct 2024 23:18:11 +0000
Message-ID: <348377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348377
X-GitHub-Login: imoBooze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
CUPS is always started on boot unless Avahi is disabled, in which case printers cannot be network discovered.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `services.printing`
2. Enable `services.avahi`
3. Check status of CUPS daemon

### Expected behavior
The CUPS daemon should be stopped when nothing is being printed. The issue can be partially mitigated by setting `services.cups.browsed.enable` to false. This allows network discovery to still function, but new printers are not automatically added. Perhaps cups-browsed is the thing that is causing cups to start on every boot?

### Notify maintainers
@matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9-zen1, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348377

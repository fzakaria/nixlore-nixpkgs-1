From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild hangs under circumstances involving systemd-tty-ask-password
Date: Mon, 08 Jul 2024 10:56:33 +0000
Message-ID: <325508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325508
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a headless NixOS machine with a ZFS partition that is 1) encrypted, and 2) configured with `keylocation=prompt`.
2. When you run `nixos-rebuild switch`, service restarts trigger the `systemd-tty-ask-password`
3. Depending on your system configuration, it's very easy to end up in a situation where the password prompt does not appear. So it appears to hang for no reason.

### Expected behavior
The prompt should either be reliably visible from the terminal.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
As it stands, some executable from `systemd` is probably misbehaving when called from `nixos-rebuild switch`, resulting in the password query not showing up in the terminal.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, Dolomite, 24.05 (Uakari), 24.05.20240704.c0d0be0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/gwdrgcmnnxji8laxiv7zyhi8s1iijcgw-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325508

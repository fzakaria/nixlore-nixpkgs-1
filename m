From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.matrix-appservice-irc: systemd hardening breaks ExecStartPre script
Date: Wed, 13 Dec 2023 08:54:39 +0000
Message-ID: <273929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273929
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After upgrading to NixOS 23.11, I got in the unit logs:
```
line 29:  1254 Bad system call         (core dumped) sed -i "s/^id:.*$/$id/g" /var/lib/matrix-appservice-irc/registration.yml
```
If I remove `/var/lib/matrix-appservice-irc/registration.yml`, then I get:
```
line 32:  1513 Bad system call         (core dumped) chgrp matrix-synapse /var/lib/matrix-appservice-irc/registration.yml
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install matrix-appservice-irc on NixOS 23.05
2. Upgrade to NixOS 23.11

### Expected behavior
The service should start without failing.

### Additional context
This is due to 6ae8e13396ead.
Commit ef477d56771c5 already fixes part of the problem, but it does not seem to fix everything.

Maybe we should add more syscalls to the allowlist?

### Notify maintainers

@mweinelt @Ralith 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[root@redacted:/etc/nixos]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.66, NixOS, 23.11 (Tapir), 23.11.1697.781e2a9797ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273929

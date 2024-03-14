From: "ddormer" <ddormer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd-ssh: unable to change PasswordAuthentication
Date: Thu, 14 Mar 2024 15:37:35 +0000
Message-ID: <295916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295916
X-GitHub-Login: ddormer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unable to configure `PasswordAuthentication` as it has a default value of `no`, without any configurable options. Using `PasswordAuthentication yes` in the `extraConfig` option doesn't override the default of `no`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable initrd-ssh.
2. configure `boot.initrd.network.ssh.extraConfig = ""PasswordAuthentication yes""`

### Expected behavior
Being able to log in with a password 

### Additional context
While it may be a sane default, I'm in the situation where password authentication is preferred when unlocking my LUKS volumes over a network and don't necessarily have a key on me.

### Metadata

```console
[root@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 23.11 (Tapir), 23.11.4315.c68a9fc85c2c`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/295916

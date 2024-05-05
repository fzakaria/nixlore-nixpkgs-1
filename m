From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: loading "libpcsclite_real.so.1" failed: Seems to affect sudo and polkit in GNome
Date: Sun, 05 May 2024 01:00:35 +0000
Message-ID: <309158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309158
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running pkexec within Gnome:
```console
$ journalctl
May 04 18:55:28 neo .gnome-shell-wr[2649]: Unknown line 'loading "libpcsclite_real.so.1" failed: libpcsclite_real.so.>
```

Gnome authentication window never opens, meaning I cannot authenticate. Same as if I use polkit for 1Password.

Similar message is printed in console when running sudo

### Steps To Reproduce
Steps to reproduce the behavior:
1. Attempt action that requires polkit authentication

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
Gnome authentication window opens.

No errors when using sudo
### Additional context
Add any other context about the problem here.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240504.9a22fec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/a1bhfahqhc6cbj5hc7wq00rikm7vy4d2-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309158

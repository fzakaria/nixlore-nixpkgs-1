From: "leon-thomm" <leon-thomm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: expressvpn needs re-activation after reboot
Date: Sat, 03 Aug 2024 14:32:46 +0000
Message-ID: <332003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332003
X-GitHub-Login: leon-thomm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`expressvpn` needs to be activated with an activation code using the `expressvpn activate` command. While I remember on Debian systems I only need to do this once, on NixOS it seems I need to do this after every reboot, which gets annoying.

### Steps To Reproduce
Steps to reproduce the behavior:
1. have an ExpressVPN subscription
2. on NixOS set `config.services.expressvpn.enable = true;` and add `expressvpn` to your user packages
4. `expressvpn connect Germany` (observe failure)
5. `expressvpn activate`
6. `expressvpn connect Germany` (observe success)
7. reboot
8. `expressvpn connect Germany` (observe failure)

### Expected behavior
It should cache the activation key.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.05 (Uakari), 24.05.2662.249fbde2a178`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-24.05, nixos-hardware, nixpkgs-24.05"`
 - nixpkgs: `/home/leon/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332003

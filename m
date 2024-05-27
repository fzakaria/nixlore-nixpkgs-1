From: "jason-m" <jason-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Removing static IP Configuration doesnt initiate dhcp renewal
Date: Mon, 27 May 2024 17:54:17 +0000
Message-ID: <315152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315152
X-GitHub-Login: jason-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Switching from static ip on an interface to dhcp breaks connectivity

### Steps To Reproduce
Steps to reproduce the behavior:

1. configure static ip address via networking.interfaces.ethX.ipv4.addresses
2. remove that configuration so that it reverts back to dhcp
3. nixos-rebuild switch will leave the interface with no configured ip address

### Expected behavior
given dhcp is the default setting for unconfigured interfaces when doing a rebuild switch i would expect the interface to be reconfigured by dhcp rather than left completely unconfigured

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.6981.27c13997bf45`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/315152

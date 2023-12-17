From: "keval6b" <keval6b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doas with nixos-rebuild --use-remote-sudo
Date: Sun, 17 Dec 2023 16:26:13 +0000
Message-ID: <275018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275018
X-GitHub-Login: keval6b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nixos-rebuild --use-remote-sudo` doesn't work with doas

### Steps To Reproduce
On remote:
1. Disable sudo
2. Add doas nopasswd
3. Add wheel user

On local:
1. nixos-rebuild --target-host user@remote --use-remote-sudo
2. Observe missing sudo executable error

### Suggested solutions

1. Add --use-remote-doas
2. Replace --use-remote-sudo with --use-remote-elevation and have it automatically pick one

### Notify maintainers

@lheckemann

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.1115.5de0b32be6e8`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/275018

From: "ivan770" <ivan770@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disabled `users.mutableUsers` conflicts with mutable overlay-based `/etc`
Date: Tue, 14 May 2024 14:08:28 +0000
Message-ID: <311665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311665
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The following assertion triggers in a configuration where `users.mutableUsers = false;` and `system.etc.overlay.mutable = true;`:

https://github.com/NixOS/nixpkgs/blob/ee188fbed47ca12a726091b2b87d35fa01b95fe2/nixos/modules/system/etc/etc-activation.nix#L29-L35

It should be possible to have a mutable `/etc` while using static `systemd-sysusers` configuration at the same time.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `users.mutableUsers` to `false`
2. Set `system.etc.overlay.mutable` to `true`
3. Build the system

### Expected behavior
The build succeeds.

### Notify maintainers

From `git blame`: @nikstur 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240513.cbd6db0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311665

From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild switch` produces a new generation but does not take effect otherwise
Date: Thu, 18 Apr 2024 22:43:06 +0000
Message-ID: <305161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305161
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm finding that `nixos-rebuild switch` is running successfully (zero exit code), creating a new generation as listed by `sudo nix-env --profile /nix/var/nix/profiles/system --list-generations`, but the changes in the config do not take any effect on the system. For example, adding or removing an entry from `imports` has no effect.

What can I do to debug this kind of behavior?

### Steps To Reproduce
Run `nixos-rebuild switch`.

### Expected behavior
`nixos-rebuild switch` to successfully update the system configuration or report an error that it is unable to do so.

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.75, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305161

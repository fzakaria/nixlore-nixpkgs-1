From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration-ng: failed to find generated unit file
Date: Fri, 14 Mar 2025 20:21:01 +0000
Message-ID: <389928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389928
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Upon switch, get:

```console
…
restarting sysinit-reactivation.target
Error: Failed to open unit file /nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-nixos-system-myhost-25.05.20250313.6607cf7/etc/systemd/system/srv-mymount.mount
```

This is a generated unit file, though, and is in `/run/systemd/generator/srv-mymount.mount`.

### Steps to reproduce

Don’t have a minimal reproducer yet, this is something new with the latest nixos-unstable since the staging update. The relevant mount unit is the one generated from fstab, it does have a few `x-systemd*` options that may be related since it may put it in the dependency graph in a unique way.

### Expected behaviour

nixos-rebuild switch to succeed

### Screenshots

_No response_

### Relevant log output

(see above)

### Additional context

Changing to `system.switch.enableNg = false;` resolves the problem.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05.20250313.6607cf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`

### Notify maintainers

@jmbaur 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389928

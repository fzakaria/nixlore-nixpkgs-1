From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/users-groups: non-lingering users not cleared when no users linger
Date: Thu, 19 Jun 2025 07:57:52 +0000
Message-ID: <418101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418101
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

NixOS systemd configuration does not configure lingering / non-lingering behaviour if there are no users configured to linger. That's fine in the mainline case, but means that if a system is set up with some users lingering, then changed so no users linger, the lingering configuration will be left in place.

### Steps to reproduce

Option 1:

1. Get a NixOS system that has at least one user configured with `users.users.<name>.linger = true`.
2. Update the system configuration such that all users have `….linger = false` and switch to the new configuration.
3. Note that users who used to linger are still recorded as lingering by having files in `/var/lib/systemd/linger/`

Option 2:

Run the tests introduced in #363209 without also having the fixes included in that PR.

### Expected behaviour

Lingering is cleared from all users after switching to a configuration where no users are set to linger

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 24.11 (Vicuna), 24.11.20250604.8eb3b6a`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/dli48i29mmjfxn9v0igzw0na6iz94b2h-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418101

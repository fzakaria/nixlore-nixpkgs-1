From: "adtyars" <adtyars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM provides a fingerprint login even if it's disabled via security.pam.services.login.fprintAuth
Date: Sun, 18 Aug 2024 21:30:20 +0000
Message-ID: <335681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335681
X-GitHub-Login: adtyars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Previously fingerprint auth could be disabled only for login via `security.pam.services.login.fprintAuth`. But currently even if it is set to false, gdm still allows for logging in with fingerprint.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use GDM as the displaymanager
2. Enable fingerprint with `services.fprintd.enable = true` (along with the necessary drivers)
3. Disable fingerprint for login with `security.pam.services.login.fprintAuth = false`

### Expected behavior

GDM should only allow for login via password and not allow to login with fingerprint

### Screenshots

N/A

### Additional context

I think this affects other display managers also, I tried `ly` and two different greeters with `greetd` but they could be disabled independently by setting `security.pam.services.<dm_name>.fprintAuth = false`. But with gdm this doesn't work.

### Notify maintainers

@eclairevoyant , @jtojnar , @bobby285271
Unsure who is the right maintainer for this, but tagging last couple of committers. Please tag the right person, if these are not the right maintainers.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.5, NixOS, 24.11 (Vicuna), 24.11pre668102.a0d6390cb3e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335681

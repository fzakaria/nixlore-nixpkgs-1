From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cosmic cosmic-session searches for xdg-desktop-portal-cosmic in /bin but the actual binary is placed in libexec
Date: Wed, 25 Jun 2025 14:55:48 +0000
Message-ID: <419906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419906
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Following error is printed in journal:
`Jun 25 14:41:25 t14 cosmic-session[2928]: failed to start /nix/store/pq6rcbal59vypdp9g1r8g13pkhslsy6k-xdg-desktop-portal-cosmic-1.0.0-alpha.7/bin/xdg-desktop-portal-cosmic: failed to start process: No such file or directory (os error 2)`
Upon inspection it turns out the actua binary is stored in `/nix/store/pq6rcbal59vypdp9g1r8g13pkhslsy6k-xdg-desktop-portal-cosmic-1.0.0-alpha.7/libexec/xdg-desktop-portal-cosmic`

### Steps to reproduce

1. Enable cosmic-session and cosmic-greeter services
2. Reboot (just to be sure)
3. Check journal for errors

### Expected behaviour

Either binary is stored in /bin or cosmic-session searches for it in /libexec

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250625.992f916`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/0mq640xwzmwc519d1xs1x8nx3q0v55gy-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419906

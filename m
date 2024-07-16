From: "elliott-farrall" <elliott-farrall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kmscon display frozen
Date: Tue, 16 Jul 2024 12:38:23 +0000
Message-ID: <327638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327638
X-GitHub-Login: elliott-farrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `kmscon` on a tty, switching to that tty shows a frozen kmscon terminal. Text can be inputted but will not be displayed until you switch to a different tty and then switch back.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `services.kmscon`
2. Switch to tty2-6
3. Try to input something

### Expected behavior
Terminal should show the users input.

### Additional context
I have observed the same behaviour with nixpkgs-unstable `kmscon`+`libtsm`, the latest versions of `kmscon`+`libtsm` and also (interestingly) `fbterm`. I have also tried building with `fbdev` disabled and this resulted in `ksmcon` being completely frozen, just displaying what ever was previously on the screen.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8, NixOS, 24.11 (Vicuna), 24.11.20240709.feb2849`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/xr9wjzx0cdnwkmhzz74h8lphgn5jmyv3-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327638

From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild: support `doas`
Date: Thu, 19 Dec 2024 13:13:13 +0000
Message-ID: <366527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366527
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Running on a system where sudo is disabled and replaced with doas.
It is not possible to run nixos-rebuild with `--use-remote-sudo` without having the `doas-sudo-shim` package installed.
This works fine if `doas-sudo-shim` is installed.
```
nixos-rebuild test --flake .# --use-remote-sudo 
building the system configuration...
/nix/store/qj5gxld272jprjdvf83mp1ca5y211nvd-nixos-rebuild/bin/nixos-rebuild: line 218: sudo: command not found
/nix/store/qj5gxld272jprjdvf83mp1ca5y211nvd-nixos-rebuild/bin/nixos-rebuild: line 218: sudo: command not found
warning: error(s) occurred while switching to the new configuration
```
## Steps To Reproduce

Steps to reproduce the behavior:

 1. Disable sudo and enable doas with `security.sudo.enable = false` and `security.doas.enable = true`.
 2. Make sure `doas-sudo-shim` is **not** installed
 3. Run `nixos-rebuild` with `--use-remote-sudo`

## Notify maintainers
@Profpatsch `nixos-rebuild`

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366527

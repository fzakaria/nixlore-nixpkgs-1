From: "Familex" <Familex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium suddenly installed on system update
Date: Sun, 11 Aug 2024 23:05:44 +0000
Message-ID: <334008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334008
X-GitHub-Login: Familex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I don't have chromium in my system flake, but on recent update it appeared in system path.

I tried to bisect a specific commit: in ad80525b035676e0e39e4372cae2bf6f63f4f877 it not present, but in d4961abbcab3b72fa30b0f3ee0e2e8c858a8f63d it does.
But it didn't make sense to me, because it is python library update.

I inspected it with `nix-tree`, and it doesn't seem to be a dependency.

### Steps To Reproduce
- `nix flake update --override-input nixpkgs github:nixos/nixpkgs/d4961abbcab3`
- `sudo nixos-rebuild test`

### Expected behavior
Should not.

### Screenshots
Here is I switch between adjacent commits and chromium appears.

![image](https://github.com/user-attachments/assets/a7bed5d8-4fc7-4d20-bb44-865286f33eeb)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.3, NixOS, 24.11 (Vicuna), 24.11.20240809.d4961ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/znxkpcwydayfhscc8liwf35hhzpk61hx-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334008

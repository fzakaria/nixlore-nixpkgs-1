From: "mbaechler" <mbaechler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cups / cups-browsed is not working with Brother printers
Date: Sat, 02 Mar 2024 16:31:33 +0000
Message-ID: <292819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292819
X-GitHub-Login: mbaechler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have a brother printer using wifi and a few NixOS computers.
With this setup, I can usually print something right after I boot the computer but then I get this error:

> "No destination host name supplied by cups-browsed for printer "Brother_HL_L3270CDW_series@BRWAC50DED7F480.local", is cups-browsed running?"

This is documented and fixed by https://github.com/OpenPrinting/cups-browsed/commit/57d9351ea45f47b3bd185f263b1e37d276cf17b8
However, there's no release of cups-browsed including this fix for now, so it probably requires to include this fix as a patch of the nix package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. boot computer
2. print a document
3. print another document

### Expected behavior
I would like the document to be sent to the printer

### Notify maintainers

@matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.5, NixOS, 23.11 (Tapir), 23.11.4575.526d051b128b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292819

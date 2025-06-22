From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libreoffice (cross-compilation)
Date: Sun, 22 Jun 2025 20:50:50 +0000
Message-ID: <419090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419090
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
nix-build '<nixpkgs>' -I nixpkgs=channel:nixos-unstable \
--arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }' \
-A libreoffice
```
### Failing dependencies

- #419102
- #419345
- #419355
- #419359
- #419409

### Optional failing dependencies

- #419917 — LibreOffice requires `libcmis` which in turn requires `docbook2x`. And `docbook2x` explicitly states that it does not support cross-compilation. It looks like `libcmis` is an optional feature which can be avoided.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.1, NixOS, 25.05 (Warbler), 25.05.803579.70c74b02eac4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/gdz4yp5sjq3b1q0g9ad9hicqsx1alvif-nixos-25.05/nixos`

### LibreOffice maintainer

@7c6f434c

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419090

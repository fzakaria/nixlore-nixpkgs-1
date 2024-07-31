From: "jrbp" <jrbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: emacsPackages.jupyter + emacs-gtk
Date: Wed, 31 Jul 2024 19:05:20 +0000
Message-ID: <331349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331349
X-GitHub-Login: jrbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
`nix-shell -p "(emacsPackagesFor emacs-gtk).withPackages (epkgs: [epkgs.jupyter])"`
or
`nix-shell -p "(emacsPackagesFor emacs29-pgtk).withPackages (epkgs: [epkgs.jupyter])"`

### Build log

[gist](https://gist.github.com/jrbp/cc02fd605f75eaf9397098fe0f8e50f1)

### Additional context
Seems to fail while loading emacs-zmq.
Works fine with the default emacs package:
`nix-shell -p "(emacsPackagesFor emacs).withPackages (epkgs: [epkgs.jupyter])"`

### Notify maintainers

@AndersonTorres

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11.20240719.1d9c2c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/l6spwdi1xs20q24fqfi3xwxx0d2x9q2m-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331349

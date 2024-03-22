From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: catppuccin-gtk
Date: Fri, 22 Mar 2024 13:25:35 +0000
Message-ID: <298043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298043
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build catppuccin-gtk

### Build log
```
error: builder for '/nix/store/vlxyr01rb4myzzg44jsylqc5dzhy3mx8-catppuccin-gtk-0.7.1.drv' failed with exit code 1;
       last 10 log lines:
       > colloid/install.sh: interpreter directive changed from "#! /usr/bin/env bash" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash"
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > Traceback (most recent call last):
       >   File "/build/source/install.py", line 12, in <module>
       >     from scripts.ctp_colors import ctp_colors, get_all_accent
       >   File "/build/source/scripts/ctp_colors.py", line 1, in <module>
       >     from catppuccin import Flavour
       > ImportError: cannot import name 'Flavour' from 'catppuccin' (/nix/store/1y5kbppc2d4f9zsfaim4lp59aa1zis13-python3-3.11.8-env/lib/python3.11/site-packages/catppuccin/__init__.py)
       For full logs, run 'nix log /nix/store/vlxyr01rb4myzzg44jsylqc5dzhy3mx8-catppuccin-gtk-0.7.1.drv'.
error: 1 dependencies of derivation '/nix/store/2lm0iznjlgbkmwnwpxwhmf1plnqbbbmw-hm_gtk4.0gtk.css.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zr1i436wd9nbpvvjab5qg9jnvwb0dln9-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/51sfrffqmy4bx4dxjgiy73d6psn3wnz9-home-manager-generation.drv' failed to build

```
### Additional context

related to https://github.com/catppuccin/gtk/issues/152
incompatible dependency to python312Packages.catppuccin 2.0.0

### Notify maintainers

@fufexan @dixslyf

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05.20240321.20f77aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/wa8lhchql76i6czzvad3bqz6lvnjnbr5-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298043

From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oranchelo-icon-theme: noBrokenSymlinks error thrown in version 0.9.0
Date: Wed, 19 Mar 2025 08:08:38 +0000
Message-ID: <391218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391218
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Possibly related to #380279, which occurred at essentially the same time. The theme / package fails to build with the error logs shown below.

### Steps to reproduce

`nix-build -A oranchelo-icon-theme` or rebuild your system with the package included

### Expected behaviour

The package builds without errors.

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/6mfbbvy5l4d9y91g3ipc05z47sr9z146-oranchelo-icon-theme-0.9.0.drv' failed with exit code 1;
       last 25 log lines:
       > gtk-update-icon-cache: Cache file created successfully.
       > gtk-update-icon-cache: Cache file created successfully.
       > gtk-update-icon-cache: Cache file created successfully.
       > gtk-update-icon-cache: Cache file created successfully.
       > Running phase: dropIconThemeCache
       > Running phase: fixupPhase
       > Symlinking parent icon themes...
       >   theme: Oranchelo-Beka
       >     parent: Oranchelo  -> /nix/store/7dw8hcbnav15mv5v5hyrgk02ln5rdhwc-oranchelo-icon-theme-0.9.0/share/icons/Oranchelo
       >   theme: Oranchelo-Classic-Folders
       >     parent: Oranchelo      -> /nix/store/7dw8hcbnav15mv5v5hyrgk02ln5rdhwc-oranchelo-icon-theme-0.9.0/share/icons/Oranchelo
       >   theme: Oranchelo-Green
       >     parent: Oranchelo        -> /nix/store/7dw8hcbnav15mv5v5hyrgk02ln5rdhwc-oranchelo-icon-theme-0.9.0/share/icons/Oranchelo
       >   theme: Oranchelo
       >     parent: gnome  ->
       >     parent: breeze  -> /nix/store/ggz4kr9jrp3gw83h07l5q96yz0i2rc31-breeze-icons-5.116.0/share/icons/breeze
       >     parent: breeze-dark -> /nix/store/ggz4kr9jrp3gw83h07l5q96yz0i2rc31-breeze-icons-5.116.0/share/icons/breeze-dark
       >     parent: hicolor        -> /nix/store/kmzngi440k20bf77cjjf9rqkld3k25jr-hicolor-icon-theme-0.18/share/icons/hicolor
       > shrinking RPATHs of ELF executables and libraries in /nix/store/7dw8hcbnav15mv5v5hyrgk02ln5rdhwc-oranchelo-icon-theme-0.9.0
       > checking for references to /build/ in /nix/store/7dw8hcbnav15mv5v5hyrgk02ln5rdhwc-oranchelo-icon-theme-0.9.0...
       > patching script interpreter paths in /nix/store/7dw8hcbnav15mv5v5hyrgk02ln5rdhwc-oranchelo-icon-theme-0.9.0
       > ERROR: noBrokenSymlinks: the symlink /nix/store/7dw8hcbnav15mv5v5hyrgk02ln5rdhwc-oranchelo-icon-theme-0.9.0/share/icons/Oranchelo/apps/scalable/org.sparkleshare.SparkleShare.svg points to a missing target: /nix/store/7dw8hcbnav15mv5v5hyrgk02ln5rdhwc-oranchelo-icon-theme-0.9.0/share/icons/Oranchelo/places/scalable/folder-bookmarks.svg
       > ERROR: noBrokenSymlinks: the symlink /nix/store/7dw8hcbnav15mv5v5hyrgk02ln5rdhwc-oranchelo-icon-theme-0.9.0/share/icons/Oranchelo/apps/scalable/snes9x-gtk.svg points to a missing target: /nix/store/7dw8hcbnav15mv5v5hyrgk02ln5rdhwc-oranchelo-icon-theme-0.9.0/share/icons/Oranchelo/apps/scalable/snes.svg
       > ERROR: noBrokenSymlinks: the symlink /nix/store/7dw8hcbnav15mv5v5hyrgk02ln5rdhwc-oranchelo-icon-theme-0.9.0/share/icons/Oranchelo/apps/scalable/sparkleshare.svg points to a missing target: /nix/store/7dw8hcbnav15mv5v5hyrgk02ln5rdhwc-oranchelo-icon-theme-0.9.0/share/icons/Oranchelo/places/scalable/folder-bookmarks.svg
       > ERROR: noBrokenSymlinks: found 3 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/6mfbbvy5l4d9y91g3ipc05z47sr9z146-oranchelo-icon-theme-0.9.0.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05.20250315.cb435d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/dyl3yn2ynasr3bfx2vjiycanrx18kslm-source`


### Notify maintainers


@414owen

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391218

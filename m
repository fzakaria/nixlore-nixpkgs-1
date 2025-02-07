From: "John-Rodriguez-Git" <John-Rodriguez-Git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mint-l-icons
Date: Fri, 07 Feb 2025 21:44:57 +0000
Message-ID: <380201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380201
X-GitHub-Login: John-Rodriguez-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

The error appears as I try to build the lastest unstable.
```
  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.cinnamon.enable = true;
  #programs.wayfire.enable = true;
  ## To make Qt 5 applications look similar to GTK ones:
  qt.enable = true;
  qt.platformTheme = lib.mkForce "gnome";
  qt.style = lib.mkForce "adwaita-dark";
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287935291

### Relevant log output

```console
mint-l-icons> ERROR: noBrokenSymlinks: found 48 dangling symlinks and 0 reflexive symlinks
error: builder for '/nix/store/xakq3k2gcp5p2gmnlw55mq7xnc712sr4-mint-l-icons-1.7.4.drv' failed with exit code 1;
       last 25 log lines:
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/256/org.gnome.Tetravex.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/256/tetravex.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/256/de.wolfvollprecht.UberWriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/256/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/256/Uberwriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/256/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/64/org.gnome.Tetravex.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/64/tetravex.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/64/de.wolfvollprecht.UberWriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/64/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/64/Uberwriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/64/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/48/org.gnome.Tetravex.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/48/tetravex.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/48/de.wolfvollprecht.UberWriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/48/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/48/Uberwriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/48/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/32/org.gnome.Tetravex.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/32/tetravex.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/32/de.wolfvollprecht.UberWriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/32/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/32/Uberwriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/32/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/64@2x/org.gnome.Tetravex.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/64@2x/tetravex.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/64@2x/de.wolfvollprecht.UberWriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/64@2x/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/64@2x/Uberwriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/64@2x/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/16/org.gnome.Tetravex.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/16/tetravex.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/16/de.wolfvollprecht.UberWriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/16/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/16/Uberwriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/16/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/96@2x/org.gnome.Tetravex.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/96@2x/tetravex.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/96@2x/de.wolfvollprecht.UberWriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/96@2x/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/96@2x/Uberwriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/96@2x/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/32@2x/org.gnome.Tetravex.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/32@2x/tetravex.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/32@2x/de.wolfvollprecht.UberWriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/32@2x/uberwriter.png
       > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/32@2x/Uberwriter.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/32@2x/uberwriter.png
       > ERROR: noBrokenSymlinks: found 48 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/xakq3k2gcp5p2gmnlw55mq7xnc712sr4-mint-l-icons-1.7.4.drv'.
error: 1 dependencies of derivation '/nix/store/3hbwlm8p7yx0xy5k1nb685lkbbc32jll-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3h86fkc1r1prc9pw2wn1v7qwgxcrygc2-mint-l-icons-1.7.4_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5kra4imk7w8alhs3vj0qqay0ka3rbx9z-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cgfjdx7p6i9mq9cbsi277hjmz9pbp0sz-nixos-system-h-25.05.20250206.550e11f.drv' failed to build
┏━ 1 Errors: 
 ⋮ 
┃        > ERROR: noBrokenSymlinks: the symlink /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint-l-icons-1.7.4/share/icons/Mint-L/apps/256/org.gnome.Tetravex.png points to a missing target /nix/store/fzc8srffaz4x69dhighf7d6fawg3hw46-mint…
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/k8nkf470zpidpa5nh76lh2x6rxfzpwa4-source`


### Notify maintainers

@bobby285271 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380201

From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: catppuccin-papirus-folders: accent/flavor overrides cause collisions resulting in build failure
Date: Tue, 23 Apr 2024 21:08:11 +0000
Message-ID: <306394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306394
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When you build catppuccin-papirus-folders while overriding the default flavor and accent, you cannot change either the flavor or the accent in subsequent rebuilds due to a collision with icon files.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build catppuccin-papirus-folders with any given flavor/accent override.
2. Change accent or flavor and rebuild
3. Build fails due to collision.

### Expected behavior
You should be able to rebuild the icon pack with different accents and flavors without collision.

### Additional context
Original config:
```nix
      iconTheme = {
        package = pkgs.catppuccin-papirus-folders.override {
          flavor = "frappe";
          accent = "mauve";
        };
        name = "Papirus-Dark";
      };
```
New config:
```nix
      iconTheme = {
        package = pkgs.catppuccin-papirus-folders.override {
          flavor = "frappe";
          accent = "pink";
        };
        name = "Papirus-Dark";
      };
```
Error message on `nixos-rebuild`
```console
building the system configuration...
warning: Git tree '/home/aly/src/nixcfg' is dirty
error: builder for '/nix/store/fflkwp3z59pz0mjc3fw1sag7drvqj7nl-home-manager-path.drv' failed with exit code 255;
       last 1 log lines:
       > error: collision between `/nix/store/nj433wgwa0i2mws62a4m344zr5scm1ya-catppuccin-papirus-folders-unstable-2023-08-02/share/icons/Papirus/128x128/apps/folder_doc_q4os_startmenu.svg' and `/nix/store/w5d7m8g51pynzwb3m4mrkjlwrhzk5iqq-catppuccin-papirus-folders-unstable-2023-08-02/share/icons/Papirus/128x128/apps/folder_doc_q4os_startmenu.svg'
       For full logs, run 'nix log /nix/store/fflkwp3z59pz0mjc3fw1sag7drvqj7nl-home-manager-path.drv'.
error: 1 dependencies of derivation '/nix/store/9df302lqafm65im2hha468q6br39yr6w-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/65gi6m68hmh8krl2gv8838d7aavarvyv-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rqph9c8g22bmbp6ch2rajara89iciagp-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lz2gfjgzfvacrq38q9c2hy6kqsks9rqv-nixos-system-petalburg-24.05.20240421.6143fc5.drv' failed to build
```
I've tried it in both by home-managaer config and my NixOS config, similar error.

### Notify maintainers
@rubyowo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[aly@petalburg:~/src/nixcfg] $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05.20240421.6143fc5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/cc0ribc27c349w1v2anrby7z8kigy5pq-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306394

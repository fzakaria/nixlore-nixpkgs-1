From: "jr1221" <jr1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vivaldi deskop launcher not operating, but command line environment can launch browser
Date: Sat, 11 May 2024 04:54:16 +0000
Message-ID: <310755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310755
X-GitHub-Login: jr1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Run `vivaldi` and it opens.  Select vivaldi on desktop and it does not.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nix unstable with kde6 and plasma wayland
2. Setup your nix config like so: ```(vivaldi.override {
      enableWidevine = true;
      proprietaryCodecs = true;
      commandLineArgs = [
        "--enable-features=UseOzonePlatform"
        "--ozone-platform=wayland"
        "--ozone-platform-hint=auto"
        "--enable-features=WaylandWindowDecorations"
      ];
    })```
and
```
  environment.sessionVariables.NIXOS_OZONE_WL = "1"; # for electron wayland
```
3. Observe the package opens on command line, but cannot launch on .desktop file.  Even when I copy and paste the exec line from the file it works, as well as using `xdg-open`.  It only fails when run from the KDE launcher.

### Expected behavior
Since both ways run the same binary wrapper, I want them to apply the same things to vivaldi.  However, my guess is the environment PATH or variables differ between the command line and desktop file.

### Additional context
Vivaldi is finnicky with qt6, wayland, and pretty much everything haha.  However the real problem here is the difference in behavior between the command line and desktop file.

I also tried the `ksyscoca6` hack and `xdg-desktop-menu forceupdate`.  There is no terminal output from vivaldi when it fails to launch.

### Notify maintainers

@otwieracz
@badmutex

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05pre623656.f1010e0469db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos, nixos-unstable, plasma-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310755

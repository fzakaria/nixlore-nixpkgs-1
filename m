From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nwg-look warns: "gsettings": executable file not found in $PATH
Date: Sat, 11 May 2024 19:00:41 +0000
Message-ID: <310902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310902
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I see a `"gsettings": executable file not found in $PATH` warning when running `nwg-look`:
```
❯ nwg-look
INFO[0000] /home/[REDACTED]/.config/nwg-look/config file not found, creating
INFO[0000] lang: en_US
INFO[0000] >>> Loading basic lang from '/nix/store/lk2drr76p44pz6kjza82lm3xvikhbgxn-nwg-look-0.2.6/share/nwg-look/langs/en_US.json'
WARN[0000] exec: "gsettings": executable file not found in $PATH
INFO[0000] >>> Parsing original /home/[REDACTED]/.config/gtk-3.0/settings.ini
WARN[0000] Unsupported config key: gtk-decoration-layout
WARN[0000] Unsupported config key: gtk-enable-animations
WARN[0000] Unsupported config key: gtk-modules
WARN[0000] Unsupported config key: gtk-primary-button-warps-slider
WARN[0000] Unsupported config key: gtk-sound-theme-name
WARN[0000] Unsupported config key: gtk-xft-dpi
INFO[0000] >>> Reading gsettings
WARN[0000] Couldn't read gtk-theme, leaving default Adwaita
WARN[0000] Couldn't read icon-theme, leaving default Adwaita
WARN[0000] Couldn't read font-name, leaving default Sans 10
WARN[0000] Couldn't read cursor-theme, leaving default
WARN[0000] Couldn't read cursorSize, leaving default %!s(int=24)
WARN[0000] Couldn't read toolbar-style, leaving default both-horiz
WARN[0000] Couldn't read toolbar-icons-size, leaving default large
WARN[0000] Couldn't read font-hinting, leaving default medium
WARN[0000] Couldn't read font-antialiasing, leaving default grayscale
WARN[0000] Couldn't read font-rgba-order, leaving default rgb
WARN[0000] Couldn't read textScalingFactor, leaving default %!s(float64=1)
WARN[0000] Couldn't read color-scheme, leaving default default
WARN[0000] Couldn't read event-sounds, leaving default true
WARN[0000] Couldn't read input-feedback-sounds, leaving default false
```

(The other warnings most likely result from KDE Plasma's GTK config.)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `environment.systemPackages = [ pkgs.nwg-look ]`
2. execute `nwg-look`

### Expected behavior

`nwg-look` should have `gsettings` in its `PATH` / have the path hardcoded into the binary.

### Notify maintainers

@max-amb (listed in https://search.nixos.org/packages?channel=unstable&show=nwg-look&from=0&size=50&sort=relevance&type=packages)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240509.f1010e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - channels([REDACTED]): `""`
 - nixpkgs: `/nix/store/asymc3nsl739p1wwr0w6xbjnqs3qb94p-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310902

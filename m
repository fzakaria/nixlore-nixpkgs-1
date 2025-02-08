From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Phoenix & Dove: init at 2025.02.21.1
Date: Sat, 08 Feb 2025 16:35:37 +0000
Message-ID: <380398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380398
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Phoenix](https://codeberg.org/celenity/Phoenix) and [Dove](https://codeberg.org/celenity/Dove) are suites of configurations & advanced modifications for Mozilla Firefox & Thunderbird (respectively) with a focus on privacy, security, freedom, & usability.

Fix #379289.

Usage:
```nix
  environment.etc."firefox/defaults/pref/phoenix-desktop.js".source =
    "${pkgs.phoenix}/prefs/phoenix-desktop.js";
  environment.etc."firefox/phoenix/userjs".source = "${pkgs.phoenix}/userjs";
  environment.etc."firefox/phoenix/configs".source = "${pkgs.phoenix}/configs";

  environment.etc."thunderbird/defaults/pref/dove.js".source =
    "${pkgs.dove}/prefs/dove.js";

  nixpkgs.overlays = [
    (self: super: {
      # Alternatively, use programs.firefox options, but this way also works for home-manager:
      firefox = super.firefox.override {
        extraPoliciesFiles = [ "${pkgs.phoenix}/policies.json" ];
        extraPrefsFiles = [ "${pkgs.phoenix}/phoenix.cfg" ];
      };

      thunderbird = super.thunderbird.override {
        extraPoliciesFiles = [ "${pkgs.dove}/policies.json" ];
        extraPrefsFiles = [ "${pkgs.dove}/dove.cfg" ];
      };
    })
  ];
```
WARNING: by default phoenix config will delete browsing history when closing firefox (got to setting to re-enabled if needed)

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380398
base-commit: 6f09009bc87e6795eea0f5468775b341bae158f0

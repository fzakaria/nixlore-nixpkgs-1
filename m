From: "Ziqi-Yang" <Ziqi-Yang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] aider-chat: refactor (make it available as both a python package and an application)
Date: Sun, 12 Jan 2025 11:54:10 +0000
Message-ID: <373160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373160
X-GitHub-Login: Ziqi-Yang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make it available as both a python package and an application, so that user can install `aider-chat` as python package and easily use python development tools like `flake8` linter in aider-chat

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
```
1 package marked as broken and skipped:
gnuk

1 package blacklisted:
nixos-install-tools

1 package failed to build:
gmrender-resurrect

73 packages built:
ardopc armTrustedFirmwareTools disko exo exo.dist famistudio flrig fusee-launcher gnome-settings-daemon43 jtdx monitor mutter43 mutter43.debug mutter43.dev mutter43.devdoc mutter43.man newlib newlib-nano niri nixos-enter nixos-install openwebrx openwebrx.dist pantheon-tweaks pantheon.elementary-default-settings pantheon.elementary-dock pantheon.elementary-dock.dev pantheon.elementary-files pantheon.elementary-files.dev pantheon.elementary-greeter pantheon.elementary-gsettings-schemas pantheon.elementary-notifications pantheon.elementary-onboarding pantheon.elementary-session-settings pantheon.elementary-shortcut-overlay pantheon.gala pantheon.pantheon-agent-polkit pantheon.switchboard-plug-bluetooth pantheon.switchboard-plug-keyboard pantheon.switchboard-plug-mouse-touchpad pantheon.switchboard-plug-notifications pantheon.switchboard-plug-pantheon-shell pantheon.switchboard-plug-power pantheon.switchboard-plug-security-privacy pantheon.switchboard-with-plugs pantheon.wingpanel pantheon.wingpanel-applications-menu pantheon.wingpanel-indicator-a11y pantheon.wingpanel-indicator-bluetooth pantheon.wingpanel-indicator-datetime pantheon.wingpanel-indicator-keyboard pantheon.wingpanel-indicator-network pantheon.wingpanel-indicator-nightlight pantheon.wingpanel-indicator-notifications pantheon.wingpanel-indicator-power pantheon.wingpanel-indicator-sound pantheon.wingpanel-quick-settings pantheon.wingpanel-with-indicators pantheon.xdg-desktop-portal-pantheon rss-bridge rss-bridge-cli spike stardust-xr-kiara symcc tiled tiled.dev typos-lsp vcmi vscode-extensions.tekumara.typos-vscode wingpanel-indicator-ayatana wingpanel-indicator-namarupa wsjtx wsjt
```
but I believe the failed build of `gmrender-resurrect` is caused by itself or other things.

- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

@happysalada It would be appreciated that you could review this change in your suitable time.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373160
base-commit: 7401f56b0ef3ff2877514ecfbfbdca38a574f512

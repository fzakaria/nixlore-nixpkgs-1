From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chrome-remote-desktop: init at 120.0.6099.24
Date: Tue, 23 Jan 2024 19:08:07 +0000
Message-ID: <283285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283285
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixes: https://github.com/NixOS/nixpkgs/issues/34084.

Previous attempt: https://github.com/NixOS/nixpkgs/pull/157962

Based on this [gist](https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed) from @sepiabrown.

There are some differences between this approach and the previous attempt from @sepiabrown. This one will not use our own infrastructure to create a systemd service, instead relying on the files shipped upstream. So you can use `systemctl start chrome-remote-desktop@<user>.service` to start it for `user`.

Not working yet, the following issues needs to be fixed:
```console
# Trying to start directly or by the service
$ sudo systemctl start chrome-remote-desktop@thiagoko.service 
# Fails with the following error
Failed to load config: [Errno 2] No such file or directory: '/home/thiagoko/.config/chrome-remote-desktop/host#fa3e834c51b16b6f8dedf23cba86f50d.json'

# Trying to go to https://remotedesktop.google.com/headless to generate the <code> and manually register the host
$ DISPLAY= ./result/opt/google/chrome-remote-desktop/chrome-remote-desktop-host --code="<code>" --redirect-url="https://remotedesktop.google.com/_/oauthredirect" --name=sankyuu-nixos
[0123/190246.589371:ERROR:usage_stats_consent_linux.cc(37)] No host config file found.
[0123/190246.591763:INFO:remoting_me2me_host.cc(1999)] Starting host process: version 118.0.5993.9
[0123/190246.687651:ERROR:shared_x_display.cc(39)] Unable to open display
[0123/190246.687722:ERROR:remoting_me2me_host.cc(625)] Can't find host config at /home/thiagoko/.config/chrome-remote-desktop/host.json
```
The whole issue seems to be the `~/.config/chrome-remote-desktop/host#<hash>.json` configuration file, that I have zero ideas on how to generate. Would like some help here.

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/283285
base-commit: edcff388a08f24b62dd09a27e86eb0c4313eb798

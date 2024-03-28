From: "WhenFreedom" <WhenFreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Adding swhkd to nixpkgs and added WhenFreedom to maintainers.
Date: Thu, 28 Mar 2024 04:00:01 +0000
Message-ID: <299648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299648
X-GitHub-Login: WhenFreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
**Program**
swhkd.
**Homepage**
https://github.com/waycrate/swhkd
**Description**
swhkd is a program which is a port of sxhkd to Wayland.

## Things done
I have done a few tests of the program. The package compiles perfectly and runs on my system which is x86_64-linux.
**Problems**
The program requires to be run using pkexec. Due to NixOS's advanced system, I could not for the life of me figure out how to implement the policy file. During the build process, a script is executed which generates the policy file, but of course due to the nature of NixOS's system, even if the policy file is placed into the correct path, it won't work. I have spent hours of researching and trial and error, and to no avail.
I decided to just submit the package, because the program does in fact work.
I hope someone can enlighten me on how I might achieve to make the program work with pkexec.

**Tests**
I have in fact tested the program using a hacky method which is:
```bash
echo $$
pkttyagent --process <process-id>
```
To run the program, swhks must be run with:
```bash
swhks &
```
and swhkd on NixOS must be run with:
```bash
pkexec swhkd -c <path-to-swhkdrc>`
```
on the terminal with the same process ID entered into pkttyagent.
At least on my system, swhkd does not pick up the config, only when you point it to the config file it does.

Bare in mind, when the program is run, it will say "XDG_RUNTIME_DIR has not been set.", but program still works.

I made a test by entering a keybind "super + m" to open Firefox, and it worked amazingly.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/299648
base-commit: d952462c8bfede7e6e8e184151fdffb1938f0552

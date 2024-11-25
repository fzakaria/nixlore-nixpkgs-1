From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] nixos-rebuild-ng: implement `--target-host`
Date: Mon, 25 Nov 2024 20:09:44 +0000
Message-ID: <359097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR ended up bigger than I expected because it needed lots of changes to support remote builders. Why this took so much code? Well:
- Need to differentiate between the multiple possible Nix flags, e.g.: `--use-substitutes` is only for `nix-copy-closure` while `--include` is only for `nix-build`
- Need an abstraction to run command remotely, so now we have `process.run_wrapper`
- We need some things done completely different remotely, e.g.: get hostname

However since everything is here now, it should be easy to add `--build-host` next. But `--build-host` is sufficiently different that I want to do this in a separate PR, e.g.: we can't use `nix-build` and need to use `nix-copy-closure` and `nix-store -r` to  realise the store path.

~~This is basically a bug to bug implementation of the original. There is an issue with `--use-remote-sudo` asking for password twice that is also reproducible in the original. It can be fixed, however I don't think it is worth it considering that we eventually we will have `activate` script once it gets back into the tree, and once we have `activate` this issue goes away.~~

I changed the implementation of remote to not depend in `ssh -t` (pseudo TTY) anymore. This is a headache since it changes lots of behaviors inside SSH (for example, it redirects all the output to stdout), and it is also unreliable.

However, `sudo` depends in the TTY to ask for password, so now we have a flag `--ask-sudo-password` that will ask the password before running the tasks remotely. For local this doesn't change anything.

I am not sure if there is some concerns about security here: we are storing the password in memory and there is no good way in Python to remove it (like `memset` that I assume `sudo` uses here), so technically it will stay there until some program overwrites it. I don't think it is a huge concern though, people store secrets in environment variables all the time and this is probably easier to dump than memory. Also, if someone wants to grab your sudo password and have access to your computer to do so, they could run a keylogger and it would be much easier than dumping your memory. But if you are a reviewer and have some concerns here, please say so.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359097
base-commit: 87fc1dd618e1f0f778778f3d119f7a921f563e5f

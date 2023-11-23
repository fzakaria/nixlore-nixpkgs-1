From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Thu, 23 Nov 2023 23:13:51 +0000
Message-ID: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Closes https://github.com/NixOS/nixpkgs/issues/269212
Connected to https://github.com/NixOS/nixpkgs/issues/264904

Mostly based on the GUI-less solution ([link](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mo/mouse-actions/package.nix))

This PR adds 1 package: `mouse-actions-gui`
There is a GUI-less version called `mouse-actions`, but this package also has all of that functionality (can be run GUI-less).

The package is a `tauri` app:
I tried to use `buildRustPackage`, like I did for a previous `tauri` app, but for some reason `vite` wanted to connect to the development server even after building. (probably some environment variables I couldn't figure out)
Instead I used `cargo-tauri` to build it as an unwrapped `.deb` package. This actually also takes care of renaming the installed files and the installing of `.desktop` and icons files.

This was inspired by how the [`pot` package](https://github.com/NixOS/nixpkgs/blob/40de5938426b06886a2b441142031c29e0eb8dc1/pkgs/applications/misc/pot/default.nix#L121) did it

I added the necessary `udev` rules based off of the GUI-less solution (@rgri).
(You'll have to add the package to `services.udev.packages` in your configs for the rules to register)
Not exactly sure what the 2nd rule does, as it seems to work without it, but I'll also put it there for parity's sake.

I edited the `programs.mouse-actions` nixod module to be able to take in a different package.

I have also added a systemd service which can autorun the program on launch. It has to do some hacky solutions to use the user's PATH variable, but it works. It is locked behind the `.autorun` option.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269518
base-commit: d1fcce9168a93040c458fd855b090d342c7b48e4

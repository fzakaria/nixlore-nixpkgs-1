From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] mmdebstrap: init at 1.4.0
Date: Sun, 26 Nov 2023 10:24:05 +0000
Message-ID: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR adds `mmdebstrap`, an alternative to `debootstrap`, well, not quite.

Turned out, nobody actually uses `apt` on NixOS! How do you guys install packages then🤔 As a result, it is utterly broken in the current state, which is unfortunately, since `mmdebstrap` use it to resolve dependencies. Today is the time to give our legacy distro some love.

---

The first 3 commits fix existing implementation of `apt` package, so the key executables (`apt-get` and `apt-key`) can be properly used by other packages as `buildInputs`.

However, to actually use apt archives, you need to have the correct keyring that signed its content. The next 2 commits introduce a new package `debian-archive-keyring` and its build dependency `jetring`.

The end user's system still needs some additional configuration to make the keyring discoverable by `apt`. It also expects some default config folders to exist, otherwise it will generate some noise. Since those lives in `/etc`, a NixOS module is introduced in the next commit. The module allows us to support future keyring package easily, for example, one for Ubuntu.

Finally, the last commit introduces `mmdebstrap`.

---

Below are recording of me testing `apt` and `mmdebstrap`:

- `apt`: https://asciinema.org/a/78fzbseZx8McWTNkJ5pqO6Fi0
- `mmdebstrap`: https://asciinema.org/a/O7lwnKPeGxroHzCT2HKWKy4vK

Note: in the above recording, the rootless mode of `mmdebstrap` failed due to mismatched glibc version. I think this is due to my running system is (mostly) based on 23.05 but the master is on a different glibc. I could retest this when 23.11 is released. The root mode run fine, so I am not too worried about the rootless mode for now.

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/270095
base-commit: 0966640f5a48954381213d0de3f1db4db0c6431d

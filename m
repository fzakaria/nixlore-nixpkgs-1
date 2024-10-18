From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] angular-language-server: init at 18.2.0
Date: Fri, 18 Oct 2024 11:53:01 +0000
Message-ID: <349521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349521
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT:

Packaging the angular language server from source turns out to be tricky because it uses a combination of nodejs and bazel (and bazel is known to not play well together with nixpkgs https://github.com/NixOS/nixpkgs/issues/224446). The main problem is that bazel downloads a separate nodejs binary and then uses the pnpm lock file to transform all dependencies. Unfortunately, we cannot use that separate nodejs binary because it escapes the sandbox and probably will not even execute on nixos (e.g. nix-ld problem).

 I tried the following three approaches before I gave up and packged is as binary in https://github.com/NixOS/nixpkgs/pull/350257:

- https://github.com/NixOS/nixpkgs/pull/349521/commits/904f6667eb32381113bc007952659dc60f2dacce) was the start but I only realized afterwards that this only works without the sandbox on darwin.  On linux and darwin with the sandbox this fails because Bazel downloads its own nodejs binary which is not allowed in the buildPhase (no network access allowed).
- As a next step I tried to combine the yarn hooks with the buildBazelPackage function in https://github.com/NixOS/nixpkgs/pull/349521/commits/2e418c7d752e7e0938cc507599622e5b114c626f but that still failed because the downloaded nodejs binary still escapes the sandbox somehow. I then tried to manipulate the bazel files to inject the nix nodejs but then I got a bazel cycle dependency problem and since I am no bazel expert I stopped there.
- Finally, in https://github.com/NixOS/nixpkgs/pull/349521/commits/b1a395d84f0e1e6f99e3d2521ec9cdadbd8472ec I tried to replicate the esbuild bazel rules manually with the esbuild cli command but it still failed with some errors. I then gave up because this approach basically builds its own build script which will diverge in the future from upstream and does not seem maintainable to me. Besides you still need to be a bazel expert to continue transforming the upstream bazel build files to esbuild commands.

Continues on https://github.com/NixOS/nixpkgs/pull/343326.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/349521
base-commit: d9d2bfd583e2e5c4e10437c55ab159455b4f7ce1

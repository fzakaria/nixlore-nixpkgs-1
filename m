From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] terraspace: 2.2.8 -> 2.2.17
Date: Thu, 18 Jul 2024 22:44:49 +0000
Message-ID: <328279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328279
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`terraspace` pkg is currently broken for `aarch64-darwin` on `master`(ca15aff5f428ae9d6cd76f741068864d9e962e47) and `nixos-24.05`(53e81e790209e41f0c1efa9ff26ff2fd7ab35e27). It hasnt been updated in about a year.

Bumping to the latest release fixes the pkg.

I also had to bump the package using the following method due to some existing issues with `bundle lock` including
architecture specific pre-built ruby packages (`nokogiri` specifically). Relates to https://github.com/nix-community/bundix/issues/88:
```
$ rm pkgs/applications/networking/cluster/terraspace/Gemfile.lock
$ export BUNDLE_FORCE_RUBY_PLATFORM="true"
$ nix-shell maintainers/scripts/update.nix --argstr package terraspace
```
Reproducing the build failure on `aarch64-darwin`:
```
nix-repl> :lf .
warning: Git tree '/Users/robert.hernandez/workspace/cloudinfra' is dirty
Added 20 variables.

nix-repl> :b inputs.nixpkgs.legacyPackages.aarch64-darwin.terraspace
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: builder for '/nix/store/0jr1749dk5ddar9x2n69ysagdj068245-ruby3.1-nokogiri-1.15.3.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/h7xrhgdyy68lxxgybxjcnjg71r2xwqv9-libxml2-2.12.7-dev/include/libxml2/libxml/xmlerror.h:898:29: note: passing argument to parameter 'handler' here
       >                                  xmlStructuredErrorFunc handler);
       >                                                         ^
       > 2 errors generated.
       > make: *** [Makefile:247: html4_document.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/p69v1hf4ykqvaf92h1mb1jhxazv7cs70-ruby3.1-nokogiri-1.15.3/lib/ruby/gems/3.1.0/gems/nokogiri-1.15.3 for inspection.
       > Results logged to /nix/store/p69v1hf4ykqvaf92h1mb1jhxazv7cs70-ruby3.1-nokogiri-1.15.3/lib/ruby/gems/3.1.0/extensions/arm64-darwin-23/3.1.0/nokogiri-1.15.3/gem_make.out
       For full logs, run 'nix log /nix/store/0jr1749dk5ddar9x2n69ysagdj068245-ruby3.1-nokogiri-1.15.3.drv'.
error: 1 dependencies of derivation '/nix/store/kigmgvma1gic7jvngv1klim9g9jcl9p7-terraspace.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c77q25lil7cm9pf3bvf1g1yc97gbgmq3-terraspace-2.2.8.drv' failed to build
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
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
GitHub: https://github.com/NixOS/nixpkgs/pull/328279
base-commit: cfa5366588c940ab6ee3bee399b337175545c664

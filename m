From: "apgrucza" <apgrucza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] sonar-scanner-cli-minimal: init at 7.1.0.4889
Date: Wed, 21 May 2025 12:17:00 +0000
Message-ID: <409394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new package (`sonar-scanner-cli-minimal`) uses `jre_minimal` to achieve a size of 122.8 MiB (including dependencies) - about 12% the size of [sonar-scanner-cli](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/so/sonar-scanner-cli/package.nix), which is 965.0 MiB (sizes measured using `nix path-info -h --closure-size ./result`). I've used the approach described in [nixpkgs java docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/java.section.md).

`sonar-scanner-cli-minimal` includes only the Java modules required by the scanner. I tested by successfully running a scan on Python and Node source code, including running a custom [Sonar plugin](https://docs.sonarsource.com/sonarqube-server/latest/extension-guide/developing-a-plugin/plugin-basics/). It's possible that some Sonar plugins out there might require additional Java modules. In such cases, [sonar-scanner-cli](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/so/sonar-scanner-cli/package.nix) must be used instead (which includes the full JDK).

@peterromfeldhk this new package is mostly copied from [sonar-scanner-cli](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/so/sonar-scanner-cli/package.nix), including you as the maintainer. Please let me know if you think there are any issues with this approach.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/409394
base-commit: 7ba690f3089b0deb34491d459b6770193bd66630

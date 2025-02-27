From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] weka: enhance package
Date: Thu, 27 Feb 2025 18:51:31 +0000
Message-ID: <385618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385618
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR makes the following enhancements to the WEKA package.

- Adds .desktop entries to launch the application, and to open the documention via xdg-open.
- Adds `weka-java` script to provide access to WEKA cli.
- Adds `weka-home` script to write the path to WEKA share directory to stdout.
- Adds ability to set the max. memory allocation pool.

## weka-java

WEKA provides a command-line interface for many of its functions. For example, to convert a CSV file into the native format (ARFF) via the command-line, you'd need to execute something similar to this:

`java weka.core.converters.CSVLoader data.csv > data.arff`

In order to do this with the WEKA package, access to the JVM is needed. I added the script `weka-java` for this purpose. With the script, the command becomes:

`weka-java weka.core.converters.CSVLoader data.csv > data.arff`

Similarly, a command to execute a WEKA package, such as:

`java weka.Run -no-scan weka.classifiers.bayes.NaiveBayes`

becomes:

`weka-java weka.Run -no-scan weka.classifiers.bayes.NaiveBayes`

## weka-home

WEKA comes with a number of examples which can be used to practice with the software. Given that WEKA is installed in the Nix store, the path to the examples, and other WEKA files, is not fixed.

The script `weka-home` simply echoes the path to `$out/share/weka`. This can be used to easily gain access to WEKA's files:

`cd $(weka-home)`

## Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/385618
base-commit: c1247e1e3d2139b6b971d96f421002250400c381

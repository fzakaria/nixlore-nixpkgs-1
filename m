From: "batou069" <batou069@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] gemini-cli-nightly: init at 0.1.9-unstable-2025-07-08
Date: Tue, 08 Jul 2025 14:41:04 +0000
Message-ID: <423498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423498
X-GitHub-Login: batou069
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces the gemini-cli-nightly package.

The build process for the latest commits on the gemini-cli main branch has changed significantly from the last tagged release (v0.1.7), making a simple update of the existing gemini-cli package difficult. The new build process uses a stricter TypeScript compiler which requires explicit type declarations for all imported modules.

This package provides the necessary fixes to build the current main branch, which include:

    Patching the version numbers in the monorepo's package.json files.

    Creating a mock git-commit.ts and its corresponding type declaration file (git-commit.d.ts) during the build to satisfy the strict TypeScript compiler without needing git in the sandbox.

This allows users to install and test the latest development version.

Homepage: [https://github.com/google-gemini/gemini-cli](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2Fgoogle-gemini%2Fgemini-cli)
Things done


    Built on platform(s)

      [X]  x86_64-linux

      []  aarch64-linux

       [] x86_64-darwin

       [] aarch64-darwin

    For non-Linux: Is sandboxing enabled in nix.conf? (See [Nix manual](https://www.google.com/url?sa=E&q=https%3A%2F%2Fnixos.org%2Fmanual%2Fnix%2Fstable%2Fcommand-ref%2Fconf-file.html))

        sandbox = relaxed

        sandbox = true

    Tested, as applicable:

        [NixOS test(s)](https://www.google.com/url?sa=E&q=https%3A%2F%2Fnixos.org%2Fmanual%2Fnixos%2Funstable%2Findex.html%23sec-nixos-tests) (look inside [nixos/tests](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs%2Fblob%2Fmaster%2Fnixos%2Ftests))

        and/or [package tests](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs%2Fblob%2Fmaster%2Fpkgs%2FREADME.md%23package-tests)

        or, for functions and "core" functionality, tests in [lib/tests](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs%2Fblob%2Fmaster%2Flib%2Ftests) or [pkgs/test](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs%2Fblob%2Fmaster%2Fpkgs%2Ftest)

        made sure NixOS tests are [linked](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs%2Fblob%2Fmaster%2Fpkgs%2FREADME.md%23linking-nixos-module-tests-to-a-package) to the relevant packages

    Tested compilation of all packages that depend on this change using nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD". Note: all changes have to be committed, also see [nixpkgs-review usage](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2FMic92%2Fnixpkgs-review%23usage)

    Tested basic functionality of all binary files (usually in ./result/bin/)

    [Nixpkgs 25.11 Release Notes](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs%2Fblob%2Fmaster%2Fdoc%2Frelease-notes%2Frl-2511.section.md) (or backporting [25.05](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs%2Fblob%2Fmaster%2Fdoc%2Fmanual%2Frelease-notes%2Frl-2505.section.md) Nixpkgs Release notes)

        (Package updates) Added a release notes entry if the change is major or breaking

    [NixOS 25.11 Release Notes](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs%2Fblob%2Fmaster%2Fnixos%2Fdoc%2Fmanual%2Frelease-notes%2Frl-2511.section.md) (or backporting [25.05](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs%2Fblob%2Fmaster%2Fnixos%2Fdoc%2Fmanual%2Frelease-notes%2Frl-2505.section.md) NixOS Release notes)

        (Module updates) Added a release notes entry if the change is significant

        (Module addition) Added a release notes entry if adding a new NixOS module

    Fits [CONTRIBUTING.md](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs%2Fblob%2Fmaster%2FCONTRIBUTING.md), [pkgs/README.md](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs%2Fblob%2Fmaster%2Fpkgs%2FREADME.md), [maintainers/README.md](https://www.google.com/url?sa=E&q=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs%2Fblob%2Fmaster%2Fmaintainers%2FREADME.md) and other contributing documentation in corresponding paths.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/423498
base-commit: f8e3d1afbb3c784541aa1eab10db8deffb937e16

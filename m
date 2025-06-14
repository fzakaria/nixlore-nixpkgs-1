From: "allumik" <allumik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert --set to --prefix to enable custom R and Python locations
Date: Sat, 14 Jun 2025 12:00:29 +0000
Message-ID: <416670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416670
X-GitHub-Login: allumik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using renv or conda environments, it is recommended to specify custom locations to binaries with the QUARTO_[PYTHON|R] variables. Using --set does not allow for users to modify these environment variables while --prefix does. See also discussion at https://github.com/quarto-dev/quarto-cli/discussions/12506

This change was tested with a simple attribute override and build on a nixos-25.05 system, as the nixpkgs build of the master branch was failing to compile deno. Still, the package definition is the same on the master and nixos-25.05 branches. In addition, [due to the recent change to "--set"](https://github.com/NixOS/nixpkgs/commit/be499e8bbfa1f5f5a375ef74bccdeaf36b10c4fc) is breaking intended use of the quarto binary, this should be backported to nixos-25.05.
```nix
with pkgs;
let

# other stuff

  quartoRenvForCustom = rWrapper.override {
    packages = [ rPackages.rmarkdown ];
  };
  # 'python312' is assumed to be your specific Python environment (e.g., pkgs.python312)
  quartoPythonEnvForCustom = python312.withPackages (ps: with ps;
    [ jupyter ipython ]
  );

  # --- Define your custom Quarto package with an overridden preFixup phase ---
  quarto_custom = quarto.overrideAttrs (oldAttrs: {
    # Now, replace the preFixup script.
    preFixup = ''
      wrapProgram $out/bin/quarto \
        --set QUARTO_DENO ${lib.getExe deno} \
        --set QUARTO_PANDOC ${lib.getExe pandoc} \
        --set QUARTO_ESBUILD ${lib.getExe esbuild} \
        --set QUARTO_DART_SASS ${lib.getExe dart-sass} \
        --set QUARTO_TYPST ${lib.getExe typst} \
        ${lib.optionalString (rWrapper != null) "--prefix QUARTO_R : ${quartoRenvForCustom}/bin/R"} \
        ${lib.optionalString (python312 != null) "--prefix QUARTO_PYTHON : ${quartoPythonEnvForCustom}/bin/python3"}
    '';
  });

# other user packages defined here, eventually imported in home.nix 
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/416670
base-commit: 329fd2121fe48e2e6ce16fb018133a5c19e6d377

From: "narang99" <narang99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fix long error messages in nix-instantiate
Date: Sun, 12 Nov 2023 12:44:01 +0000
Message-ID: <267048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048
X-GitHub-Login: narang99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Passing nix-expression using CLI puts the whole nix-expression in the error message making it unnecessarily verbose
- We pass it using stdio now instead of directly passing the expression as arg, this simply prints the command that failed

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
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

## Steps done in testing
- `nix-build -A tests.nixpkgs-check-by-name` for building it after making the required edits
- First ran on a normal checkout of nixpkgs, output: `Validation successful` (run command: ./result/bin/nixpkgs-check-by-name .`)
- removed `default.nix` to trigger error and print the stack tracing
- got a stack trace without the expression
```
hariomnarang@QURELAP-148: ~/Desktop/nixpkgs hariom/257748/check-by-name-msg!
$ ./result/bin/nixpkgs-check-by-name .                                              [18:08:26]
error:
       … while calling anonymous lambda

         at «stdin»:9:1:

            8| # - is_derivation: The result of `lib.isDerivation <attr>`
            9| {
             | ^
           10|   attrsPath,

       error: getting status of '/Users/hariomnarang/Desktop/nixpkgs/default.nix': No such file or directory
I/O error:  Failed to run command "nix-instantiate" "--eval" "--json" "--strict" "--readonly-mode" "--restrict-eval" "--show-trace" "--arg" "attrsPath" "/private/var/folders/s0/xjqwn7_d6kg3y6dcjy2tzpn80000gp/T/.tmpKXlpN1" "-I" "/private/var/folders/s0/xjqwn7_d6kg3y6dcjy2tzpn80000gp/T/.tmpKXlpN1" "--arg" "nixpkgsPath" "/Users/hariomnarang/Desktop/nixpkgs" "-I" "/Users/hariomnarang/Desktop/nixpkgs" "-"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267048
base-commit: 2699f5c424b6700124831c429d6319fd4586e9ae

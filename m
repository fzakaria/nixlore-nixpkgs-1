From: "hexclover" <hexclover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Set pname, version and name correctly in buildFHSEnvBubblewrap
Date: Sat, 21 Oct 2023 10:05:58 +0000
Message-ID: <262506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506
X-GitHub-Login: hexclover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/262350.

## The Problem

As stated in the issue, some recent changes in `build-fhsenv-bubblewrap/default.nix` cause `appimageTools.wrapType2` --- which in turn calls `buildFHSEnvBubblewrap` --- to produce problematic derivations that have the same `pname` as `name`, i.e. have version strings in `pname`.
```nix
nix-repl> osu-lazer-bin.pname
"osu-lazer-bin-2023.511.0"

nix-repl> osu-lazer-bin.name  
"osu-lazer-bin-2023.511.0"

nix-repl> joplin-desktop.pname
"joplin-desktop-2.10.18"

nix-repl> joplin-desktop.name 
"joplin-desktop-2.10.18"
```
The reason is https://github.com/NixOS/nixpkgs/blob/dd0b941381efad86bd92efbdd4e9fb4c238f5c1c/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L34 incorrectly sets the variable `pname` to `args.name` if `args.name` is present.

## The Changes

1. This change sets the variables `pname`, `name` and `version` correctly.
   - `pname` is either taken from `args.pname` or obtained from `args.name` with `lib.getName`.
   - `version` is (1) `args.version` (perferred) , (2) `lib.getVersion args.name` if this is not `""`, or (3) `null` otherwise.
   - `versionStr` is `"-" + version` if `version` is not null, or `""` otherwise.
   - `name` is always formed by appending `versionStr` to `pname`.
2. Since `buildFHSEnvBubblewrap` would also link its output with `ln -s ${bin} $out/bin/${pname}` and some packages relied on this behavior, we change this line to `ln -s ${bin} $out/bin/${name}` so that existing packages are not broken.
3. In addition, an assertion is added to the beginning of the file to make sure at least one of `name` and `pname` is present in the arguments.

## Some Simple Tests

Here are some tests I have run in `nix repl` (would love to add them to `tests/` but some guidance is needed):
```nix
test = drv: { "pname" = drv.pname or "<no-pname>"; "name" = drv.name or "<no-name>"; "version" = drv.version or "<no-version>"; }
# These should succeed
test (buildFHSEnvBubblewrap { "pname" = "hello"; "version" = "1.2.3"; }) # { name = "hello-1.2.3"; pname = "hello"; version = "1.2.3"; }
test (buildFHSEnvBubblewrap { "name" = "hello-1.2.3"; }) # { name = "hello-1.2.3"; pname = "hello"; version = "1.2.3"; }
test (buildFHSEnvBubblewrap { "name" = "hello"; }) # { name = "hello"; pname = "hello"; version = null; }
test (buildFHSEnvBubblewrap { "pname" = "hello"; }) # { name = "hello"; pname = "hello"; version = null; }

# These should trigger assertion
test (buildFHSEnvBubblewrap { })
test (buildFHSEnvBubblewrap { "pname" = "hello"; "version" = "1.2.3"; "name" = "hello-1.2.3"; })
test (buildFHSEnvBubblewrap { "pname" = "hello"; "name" = "hello-1.2.3"; })
test (buildFHSEnvBubblewrap { "version" = "1.2.3"; "name" = "hello-1.2.3"; })
test (buildFHSEnvBubblewrap { "version" = "1.2.3"; })
```
Have manually tested that the derivations `osu-lazer-bin` and `joplin-desktop` have the correct `name` and `pname`, and can build & start properly after the change.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262506
base-commit: f9391924e24a69c1ef8d34b2a18934e197dbdb0e

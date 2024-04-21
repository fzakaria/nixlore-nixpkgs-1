From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.withPackages in nativeBuildInputs uses wrong architecture when cross-compiling
Date: Sun, 21 Apr 2024 23:13:46 +0000
Message-ID: <305858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305858
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When cross-compiling, `python3.withPackages` in `nativeBuildInputs` uses the target architecture instead of the build architecture. This causes an "Exec format error" when trying to run `python3` as part of the build.

This does not happen with the plain `python3` package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Save the following in `flake.nix`:
   ```nix
   {
     inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
     outputs = { self, nixpkgs, }:
       let pkgs = nixpkgs.legacyPackages.x86_64-linux;
       in {
         withPackages = pkgs.pkgsCross.aarch64-multiplatform.callPackage
           ({ python3, stdenv }: stdenv.mkDerivation {
             name = "withPackages";
             nativeBuildInputs = [ (python3.withPackages (_: [ ])) ];
             buildCommand = "python3 --version";
           })
           { };
         noWithPackages = pkgs.pkgsCross.aarch64-multiplatform.callPackage
           ({ python3, stdenv }: stdenv.mkDerivation {
             name = "noWithPackages";
             nativeBuildInputs = [ python3 ];
             buildCommand = "python3 --version";
           })
           { };
       };
   }
   ```
2. Run `nix build .#withPackages`
3. Note the build failure:
   ```text
   /nix/store/wng5pqkkqgggzrl2whp8dfk30isqc3mk-stdenv-linux/setup: line 1604: /nix/store/s0als3lkl3bbdaylcp6cl6n5ykzaw4bn-python3-aarch64-unknown-linux-gnu-3.11.9-env/bin/python3: cannot execute binary file: Exec format error
   ```
4. Run `nix build .#noWithPackages`
5. Note that the only error is to do with no output from the package (appending `&& mkdir $out && touch $out/hello` fixes this):
   ```text
   error: builder for '/nix/store/63mjhgh42cg3kr7gykvhslbhnxsxjm87-noWithPackages-aarch64-unknown-linux-gnu.drv' failed to produce output path for output 'out' at '/nix/store/63mjhgh42cg3kr7gykvhslbhnxsxjm87-noWithPackages-aarch64-unknown-linux-gnu.drv.chroot/nix/store/mfk5cc66la993q9qrmamxx1vmygxbph0-noWithPackages-aarch64-unknown-linux-gnu'
   ```
### Expected behavior
`python3.withPackages` should still result in the correct architecture being used.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
This is currently an issue which prevents Klipper from being cross-compiled:
```shell
$ nix build nixpkgs#pkgsCross.aarch64-multiplatform.klipper
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/3l1z7377ki3nzby21vz50h8c81n56pvs-source
source root is source/klippy
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'klippy.py')
substituteStream(): WARNING: pattern /usr/bin/env\ python2 doesn't match anything in file 'parsedump.py'
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
/nix/store/wng5pqkkqgggzrl2whp8dfk30isqc3mk-stdenv-linux/setup: line 114: /nix/store/zpfw2zykbsszh3v8f3x4rc6c8dwqcrg7-python3-aarch64-unknown-linux-gnu-3.11.9-env/bin/python: cannot execute binary file: Exec format error
/nix/store/wng5pqkkqgggzrl2whp8dfk30isqc3mk-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```
### Notify maintainers

@fridh

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(jack): `""`
 - nixpkgs: `/nix/store/fnnpwcix13x9qzx69yasfw31yjlinsbq-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305858

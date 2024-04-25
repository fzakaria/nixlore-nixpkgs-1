From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jetbrains: respect boot java runtime settings
Date: Thu, 25 Apr 2024 05:46:03 +0000
Message-ID: <306712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306712
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

All JetBrain IDEs support setting the boot-time Java runtime, which is helpful in some cases. For example, I had the issue of `error reading /nix/store/liz01j673lwb0wzkrykg39a7z388fy41-mps-2023.2/mps/lib/app.jar; Invalid CEN header (invalid zip64 extra data field size)` with an old version of JetBrains MPS. Similar issues have been [reported](https://youtrack.jetbrains.com/issue/MPS-36113) and the recommended solution at the time was to change the boot-time JDK.

This setting can be changed, for example, as described [here for MPS](https://www.jetbrains.com/help/mps/switching-boot-jdk.html), but also [similarly for other JetBrains IDEs](https://intellij-support.jetbrains.com/hc/en-us/articles/206544879-Selecting-the-JDK-version-the-IDE-will-run-under), by creating `*.jdk` files in `~/.config/JetBrains/*`. JetBrain's scripts will then load them for the boot time JDKs. For example, `~/.config/JetBrains/MPS2023.3/mps.jdk` is generated for MPS 2023.3 and `~/.config/JetBrains/IntelliJIdea2024.1/idea.jdk` is generated for IntelliJ Ultimate 2024.1.

Unfortunately, the current wrapper scripts ignore such settings and always enforce the Java runtime chosen at installation time.

This PR fixes the wrapper scripts so that they respect boot-time JDK settings. It achieves the goal by tweaking the procedure that sets environment variables. For example, while the two variables were set directly for MPS as below:
```
export MPS_JDK=${MPS_JDK-'/nix/store/a9hjq76qi7acm4pfi928ih7z70d5bndj-jetbrains-jdk-jcef-17.0.8-b1000.8/lib/openjdk'}
export MPS_VM_OPTIONS=${MPS_VM_OPTIONS-''}
```
They are now only set when boot-time JDKs are not set, as below:
```
CONFIG_HOME="${XDG_CONFIG_HOME-${HOME}/.config}/JetBrains/MPS2023.3"
if [[ ! -s "$CONFIG_HOME/mps.jdk" ]]; then
    export MPS_JDK=${MPS_JDK-'/nix/store/grdjncqiwimlbgpgxvbadbnrfvybvaz6-jetbrains-jdk-jcef-21.0.3-b465.3/lib/openjdk'}
fi
export MPS_VM_OPTIONS=${MPS_VM_OPTIONS-''}
VMOPTS_PATTERN="$CONFIG_HOME/*.vmoptions"
VMOPTS="$(echo $VMOPTS_PATTERN)"
if [[ -s "$VMOPTS" ]]; then
    export MPS_VM_OPTIONS="$MPS_VM_OPTIONS $(cat "$VMOPTS")"
fi
```
Loading of `*.jdk` files is then delegated to the corresponding upstream scripts. Note also that the `*.vmoptions` files are also treated specially.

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/306712
base-commit: 27f59a8038f4df59f08c650b7ac420ef454ec39b

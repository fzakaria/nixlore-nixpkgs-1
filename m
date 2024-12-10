From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] osu-lazer: add native Wayland option
Date: Tue, 10 Dec 2024 13:00:55 +0000
Message-ID: <363908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363908
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upstream does not default to native Wayland support, end-users are supposed to opt into using `SDL_VIDEODRIVER=wayland`. [1]

While the package still builds successfully with the previous `nativeWayland = false;` behaviour, it fails as follows with the new `nativeWayland = true;` option:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/k31v9rc86iqhbrgzkmnq6amihhxmf7ic-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configureNuget
@nix { "action": "setPhase", "phase": "configureNuget" }
The template "NuGet Config" was created successfully.

Processing post-creation actions...


Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing dotnetConfigureHook
Tool 'jetbrains.resharper.globaltools' (version '2023.3.3') was restored. Available commands: jb
Tool 'nvika' (version '3.0.0') was restored. Available commands: nvika
Tool 'codefilesanity' (version '0.0.37') was restored. Available commands: CodeFileSanity
Tool 'ppy.localisationanalyser.tools' (version '2024.802.0') was restored. Available commands: localisation

Restore was successful.
  Determining projects to restore...
  Restored /build/source/osu.Game/osu.Game.csproj (in 1.42 sec).
  Restored /build/source/osu.Game.Rulesets.Taiko/osu.Game.Rulesets.Taiko.csproj (in 1.42 sec).
  Restored /build/source/osu.Game.Rulesets.Mania/osu.Game.Rulesets.Mania.csproj (in 1.42 sec).
  Restored /build/source/osu.Desktop/osu.Desktop.csproj (in 1.42 sec).
  Restored /build/source/osu.Game.Rulesets.Catch/osu.Game.Rulesets.Catch.csproj (in 1.42 sec).
  Restored /build/source/osu.Game.Rulesets.Osu/osu.Game.Rulesets.Osu.csproj (in 1.42 sec).
  Restored /build/source/osu.Game.Tournament/osu.Game.Tournament.csproj (in 1.42 sec).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing dotnetBuildHook
  osu.Game -> /build/source/osu.Game/bin/Release/net8.0/osu.Game.dll
  osu.Game.Rulesets.Taiko -> /build/source/osu.Game.Rulesets.Taiko/bin/Release/net8.0/osu.Game.Rulesets.Taiko.dll
  osu.Game.Rulesets.Catch -> /build/source/osu.Game.Rulesets.Catch/bin/Release/net8.0/osu.Game.Rulesets.Catch.dll
  osu.Game.Rulesets.Mania -> /build/source/osu.Game.Rulesets.Mania/bin/Release/net8.0/osu.Game.Rulesets.Mania.dll
  osu.Game.Tournament -> /build/source/osu.Game.Tournament/bin/Release/net8.0/osu.Game.Tournament.dll
  osu.Game.Rulesets.Osu -> /build/source/osu.Game.Rulesets.Osu/bin/Release/net8.0/osu.Game.Rulesets.Osu.dll
  osu.Desktop -> /build/source/osu.Desktop/bin/Release/net8.0/linux-x64/osu!.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:28.11
Finished dotnetBuildHook
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing dotnetInstallHook
  osu.Desktop -> /nix/store/yxyd5d2zpcmi10xsgryf13lc5my1pb3v-osu-lazer-2024.1115.3/lib/osu-lazer/
Copying '/nix/store/wzv97nsl9215dns8kp5mz519lrpk9agp-osu.desktop/share/applications/osu.desktop' into '/nix/store/yxyd5d2zpcmi10xsgryf13lc5my1pb3v-osu-lazer-2024.1115.3/share/applications'
Finished dotnetInstallHook
Running phase: dotnetFixupHook
@nix { "action": "setPhase", "phase": "dotnetFixupHook" }
installed wrapper to /nix/store/yxyd5d2zpcmi10xsgryf13lc5my1pb3v-osu-lazer-2024.1115.3/bin/osu!
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }

Builder called die: makeWrapper doesn't understand the arg OSU_EXTERNAL_UPDATE_PROVIDER
Backtrace:
185 makeShellWrapper /nix/store/bs5spxg8s8mawd0zpqlyzv41m7xm43h4-make-shell-wrapper-hook/nix-support/setup-hook
224 wrapProgramShell /nix/store/bs5spxg8s8mawd0zpqlyzv41m7xm43h4-make-shell-wrapper-hook/nix-support/setup-hook
212 wrapProgram /nix/store/bs5spxg8s8mawd0zpqlyzv41m7xm43h4-make-shell-wrapper-hook/nix-support/setup-hook
1716 runPhase /nix/store/spb2bpcnw0gbbr4x94cq8xs9n72hipwj-stdenv-linux/setup
1755 genericBuild /nix/store/spb2bpcnw0gbbr4x94cq8xs9n72hipwj-stdenv-linux/setup
4 main /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
```
As I am not using this package, I hope someone else can resolve this double `--set` misuse in [`wrapProgram`](https://github.com/NixOS/nixpkgs/blob/0acd6eb6eec33ed798551cdb41dbd929f720c080/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh).

[1]: https://github.com/ppy/osu/discussions/22651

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/363908
base-commit: fe78af832d7d246eba37c6cd3473d38afe088e48

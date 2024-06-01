From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildDotnetModule: split fetch-deps script to new file
Date: Sat, 01 Jun 2024 09:11:10 +0000
Message-ID: <316362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316362
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the minimal change to put the script in a new file. It does not fix the resulting ShellCheck warnings (which would have been present in the previous version; I've just exposed them).

## Description of changes

So that we can run tooling (primarily ShellCheck) against the shell script, I've pulled it out into a new file.

The changes I've made to the Nix file are compliant with `nixfmt`.

Testing: I took [a random one of my projects](https://github.com/Smaug123/WoofWare.Myriad/blob/04ecbe60023c528506ac26c134d52efc4e14a8ee/flake.nix#L48-L57). This is the diff that results between the two scripts on that project. The resulting script correctly generates a lockfile. Lines with `<` are in the new version; lines with `>` are before this change.
```
< #! /nix/store/spyn2n8l9ca1pkqn20l40l424xmqwda4-bash-5.2p26/bin/bash
< # shellcheck shell=bash
---
> #!/nix/store/spyn2n8l9ca1pkqn20l40l424xmqwda4-bash-5.2p26/bin/bash
5c4
< export PATH="/nix/store/pldbvp0p2z2pa76h17g797vvk201155r-coreutils-9.5/bin:/nix/store/spyn2n8l9ca1pkqn20l40l424xmqwda4-bash-5.2p26/bin:/nix/store/nfsin5ji34p53977fpkn68zkavrxah7y-dotnet-sdk-8.0.301/bin:/nix/store/pwwk6vzi1jczh6hcbn6gc348148hyjlq-nuget-to-nix/bin"
---
> export PATH="/nix/store/pldbvp0p2z2pa76h17g797vvk201155r-coreutils-9.5/bin:/nix/store/spyn2n8l9ca1pkqn20l40l424xmqwda4-bash-5.2p26/bin:/nix/store/nfsin5ji34p53977fpkn68zkavrxah7y-dotnet-sdk-8.0.301/bin:/nix/store/kzjfv0cjdiyxbvfbnl33wlvjd8rj2azw-nuget-to-nix/bin"
75c74
< storeSrc="/nix/store/2icddcz9vlyaqrwmjlibggdbqbgzl9kv-WoofWare.Myriad.Plugins-source"
---
> storeSrc="/nix/store/m9jnvfj6f8wvdq2mc8ghs66ip2bh1ydd-WoofWare.Myriad.Plugins-source"
83c82
< "/nix/store/nfsin5ji34p53977fpkn68zkavrxah7y-dotnet-sdk-8.0.301/bin/dotnet" tool restore
---
> /nix/store/nfsin5ji34p53977fpkn68zkavrxah7y-dotnet-sdk-8.0.301/bin/dotnet tool restore
86,88c85
< runtimeIds=('osx-arm64' 'linux-arm64' 'osx-x64' 'linux-x64')
<
< for rid in "${runtimeIds[@]}"; do
---
> for rid in "osx-arm64" "linux-arm64" "osx-x64" "linux-x64"; do
102c99
< excluded_sources=( '/nix/store/82z2qmr1lcds3vlh1ypa2dkhxmzxx10g-dotnet-sdk-8.0.301-deps-nuget-deps' )
---
> excluded_sources="/nix/store/82z2qmr1lcds3vlh1ypa2dkhxmzxx10g-dotnet-sdk-8.0.301-deps-nuget-deps"
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/316362
base-commit: 1a7b2519f7815974675f37a584791b79cdeee5eb

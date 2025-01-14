From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscodium: fix bundle resources being modified on darwin
Date: Tue, 14 Jan 2025 04:44:33 +0000
Message-ID: <373630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373630
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #320494 by applying the same fix as in `vscode` to `vscodium` as well.

## Things done

Tested bundle resources aren't modified anymore:
```
❯ nix build .#vscodium

❯ codesign -dvv result/Applications/VSCodium.app
Executable=/nix/store/ayymbdi0vgizlcks8v7lik5jfybkl86p-vscodium-1.96.2.24355/Applications/VSCodium.app/Contents/MacOS/Electron
Identifier=com.vscodium
Format=app bundle with Mach-O thin (arm64)
CodeDirectory v=20500 size=760 flags=0x10000(runtime) hashes=13+7 location=embedded
Signature size=9052
Authority=Developer ID Application: Baptiste Augrain (VC39D2VNQ7)
Authority=Developer ID Certification Authority
Authority=Apple Root CA
Timestamp=20 Dec 2024 at 22:26:52
Notarization Ticket=stapled
Info.plist entries=35
TeamIdentifier=VC39D2VNQ7
Runtime Version=14.0.0
Sealed Resources version=2 rules=13 files=2098
Internal requirements count=1 size=172

❯ codesign -vv result/Applications/VSCodium.app
result/Applications/VSCodium.app: valid on disk
result/Applications/VSCodium.app: satisfies its Designated Requirement
```
- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/373630
base-commit: 735592fa8883033e723511313fa20554c931bc5a

From: "TomatoCream" <TomatoCream@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Update aeron and aeron-cpp to latest
Date: Sat, 18 Jan 2025 15:17:34 +0000
Message-ID: <374826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374826
X-GitHub-Login: TomatoCream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update aeron to 1.47.0 and aeron-cpp with build system improvements
- Upgrade aeron from 1.44.1 to 1.47.0
- Switch aeron-cpp build system from Make to Ninja for better build performance
- Update SBE dependency from 1.31.1 to 1.34.1
- Make JDK configurable (default to JDK17) for both packages
Changelog: https://github.com/real-logic/aeron/releases

## Things done
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - No NixOS tests available for these packages
  - Basic package tests pass
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - Verified aeron media driver starts correctly
  - Verified aeron sample applications run
  - Verified aeron-cpp builds and links correctly
- [x] 25.05 Release Notes
  - [x] (Package updates) No release notes entry needed as changes are not breaking
  - [x] (Module updates) N/A
  - [x] (Module addition) N/A
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

The JDK change is backward compatible as it maintains the same major version features, just makes it configurable with a sensible default. The switch to Ninja build system for aeron-cpp should provide faster builds without affecting the end result.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/374826
base-commit: 70ea2a504c961b6e5b6c91fd38e310f205a7a94f

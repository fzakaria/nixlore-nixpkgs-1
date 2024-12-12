From: "mlh-csis" <mlh-csis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] m1-terraform-provider-helper: init at 0.9.0
Date: Thu, 12 Dec 2024 14:14:03 +0000
Message-ID: <364608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364608
X-GitHub-Login: mlh-csis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introducing m1-terraform-provider-helper package, which helps build older terraform providers for Apple Silicon. This tool is particularly useful for developers using M1/M2 Macs who are stuck with terraform providers that don't have native ARM builds.

This program needs `git` and `go` installed since it checks out and compiles providers with them, but they are not detected as runtime dependencies as they are not linked directly.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin

- For non-Linux: Is sandboxing enabled in `nix.conf`?
  - [x] `sandbox = false` 
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`

- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - Verified that the tool successfully builds terraform providers
  - Tested the built providers with terraform
  - The package now runs the functional testsuite too.

- [25.05 Release Notes]
  - [x] (Package updates) N/A - This is a new package
  - [ ] (Module updates) N/A
  - [ ] (Module addition) N/A

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/364608
base-commit: 287fd17090bba8072025cf5a5240d876c5fa25e8

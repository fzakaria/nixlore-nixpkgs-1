From: "hashaam-011" <hashaam-011@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/zitadel: support pre-existing database/role, fix #393873fix #393873
Date: Sat, 12 Apr 2025 23:30:08 +0000
Message-ID: <398233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398233
X-GitHub-Login: hashaam-011
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR modifies the existing Zitadel module (`nixos/modules/services/web-apps/zitadel.nix`) to use pre-existing PostgreSQL databases and roles created via `services.postgresql.ensureDatabases` and `ensureUsers`, removing the need for admin credentials during initialization. It switches from `start-from-init` to `start-from-setup` when admin credentials are not provided, while maintaining compatibility by using `start-from-init` if admin credentials are present.

A release note has been added to `nixos/doc/manual/release-notes/rl-2511.md`.

A test has been added in `nixos/tests/zitadel.nix` to verify the service (though I couldn’t fully test due to the missing `zitadel` package).

Note: I couldn't fully test the service because the `zitadel` package was not found in my environment. I verified the configuration builds correctly with `nix-build` in WSL. If the package exists in a different branch or needs to be added, please let me know.

Resolves #393873

#### Tested using sandboxing
- [ ] Tested using sandboxing (nix.useSandbox on NixOS, or option `sandbox` in `nix.conf` on non-NixOS linux)
- Note: I’m using WSL, and sandboxing isn’t enabled by default. I couldn’t enable it due to WSL limitations.

#### Built on platform(s)
- [x] NixOS (via nix-build in WSL)
- [ ] macOS
- [ ] other Linux distributions

#### Tested via one or more NixOS test(s) if existing and applicable
- [x] Added a new test in `nixos/tests/zitadel.nix` (though execution couldn’t be tested due to missing package)

#### Tested compilation of all pkgs that depend on this change
- [x] No dependent packages (this is a modification to an existing module)

#### Tested execution of all binary files
- [ ] Tested execution (couldn’t test due to missing `zitadel` package)

#### Meets Nixpkgs contribution standards
- [x] Meets Nixpkgs contribution standards

---
GitHub: https://github.com/NixOS/nixpkgs/pull/398233
base-commit: accf4b87454266d6e2a2def7c5d1b359b85bdb09

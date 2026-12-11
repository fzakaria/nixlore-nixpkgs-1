From: "PatrickShaw" <PatrickShaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] playwright-driver: expose chromium executablePath
Date: Fri, 11 Dec 2026 16:37:16 +0000
Message-ID: <600899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600899
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211163716.fys3Aiazd2EeR4XVeLL8lDzEhPSKaaGooYqqKhTl-ac@z>

Alternative to #572572

Been trying to find a means to install Chrome for a MCP called chrome-devtools-mcp via Nix on Darwin. Normal google-chrome does not work in my particular case (_must_ be the testing bundle ID). `playwright-driver` already has the right executables inside its packages, they're just a little hard to get at.

This adds an `executablePath` variable to upstream so downstream consumers don't have to worry about the internals of the package to figure out where the binary path lies for each system architecture. More details about the exact use case are detailed at: https://github.com/NixOS/nixpkgs/pull/572572#issuecomment-7596227339

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (Sort of: I'm relying on the fact that i've used the same paths from #572572 but didn't actually test this specific PR)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600899
base-commit: 07341aee3027fbb95cd4704ab60f06a5a9a02276

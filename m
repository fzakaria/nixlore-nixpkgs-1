From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/mautrix: unify bridge modules
Date: Sun, 01 Nov 2026 14:10:05 +0000
Message-ID: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101141005.xEO_K9a_QCl6nrnroSv1cSsEybTLZQ6s-xWYMw4r3nA@z>

This PR shares configuration, secret substitution, and application-service registration across the Discord, Meta, Signal, Telegram, and WhatsApp bridges. It keeps the existing services.mautrix-* option paths and one module per bridge.

The bridges now listen on loopback by default. A separate, network-isolated service generates each registration. Synapse can read the registration without gaining access to the bridge’s private state, and the bridge daemon cannot edit the published registration. Environment files are loaded only by the registration service unless native environment overrides are enabled explicitly.

Upgrade notes: Telegram switches from Python 0.15.3 to Go 26.11. To keep an existing Python bridge database, migrate it with an intermediate Go release such as 26.09 before starting 26.11. Existing encrypted Meta instances must keep their current pickle key. See the NixOS release notes for changes to listener defaults, custom data directories, and registration paths.

Validation: All six x86_64-linux NixOS VM tests passed: Discord, Meta SQLite, Meta PostgreSQL, Signal, Telegram, and WhatsApp. The tests cover two bridges sharing a Synapse instance, registration access controls, token rotation, and recovery from registration failure. The Telegram unit tests, package version check, and NixOS HTML manual build also passed. The VM tests exercise the Matrix side; they do not test live accounts on external networks or a full migration of a production Python database.

Supersedes #510662
Fixes #338249

> This is a WIP, but all reviews and tests in real-world infrastructures are welcome.
This has been in production since 01/11/26 on my personal server.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581772
base-commit: 5bf9411e01ffb43af0a3a38d6bfdf9be2805cf42

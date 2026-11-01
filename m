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
Message-ID: <20261101141005.PdPAtTIiqwP-5E6Wakujm1rirdPS-IWNx55zolJEsNg@z>

This PR is the first of two mautrix changes:

1. Unify the shared configuration of Discord, Meta, Signal, Telegram, and WhatsApp while preserving the existing `services.mautrix-*` option paths and data directories.
2. Replace the Python mautrix-telegram bridge with the Go implementation, first at 26.09 and then at 26.11. Go 26.09 can migrate the Python database, while 26.11 cannot.

Registration services, systemd settings, database defaults, and listener defaults remain as before, except where the Telegram Go schema requires changes. Existing environment files and registration files continue to be handled by the modules.

Validation:
- The x86_64-linux NixOS VM tests for `mautrix-telegram`, `mautrix-discord`, `mautrix-meta-sqlite`, and `mautrix-meta-postgres` pass.
- The Telegram offline unit tests and package version check pass.
- The NixOS HTML manual builds.
- A SQLite migration test from the Python schema to Go 26.09 and then to Go 26.11 preserves the portal and message mapping. This is a synthetic migration test, not a migration of a production database.
- The Telegram VM test exercises only the Matrix side and does not require a Telegram account.

Additional registration isolation and systemd hardening are split into a follow-up PR on `mautrix-refactor-hardening`.

Supersedes #510662
Fixes #338249

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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

From: "neilotoole" <neilotoole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sq: enable SQLite build tags and only build the sq binary
Date: Sat, 05 Dec 2026 05:59:18 +0000
Message-ID: <597814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597814
X-GitHub-Login: neilotoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205055918.vQXWpq9Jw9BK7Y-xQQsMbD-ThYdJ22W5heSObUEyFI4@z>

The `sq` package is not current with the main `sq` stuff. (FYI, I'm the `sq` owner/maintainer, I didn't do the original addition for `sq`).

Two fixes to the `sq` package:

- Only build the `sq` binary. Without `subPackages`, `buildGoModule` also installs three internal dev tools from the sq repo (`fixgoto`, `genxlsx` and `portsakila`) into `bin/`.
- Build with the SQLite build tags that upstream uses for its release builds and lists in its install docs. Without them, the SQLite bundled by go-sqlite3 has no FTS5, no math functions and no stat4:
```text
sq: SQL stmt against @s3 failed: CREATE VIRTUAL TABLE docs USING fts5(body): no such module: fts5
sq: SQL query against @s3 failed: SELECT sqrt(2) AS r, pi() AS p: no such function: sqrt
```
`vendorHash` is unchanged. On aarch64-linux, upstream's feature check script (`scripts/compat/features.sh`) goes from 41/48 passing to 48/48.

Again, I'm the upstream sq maintainer. Upstream tracking issue: https://github.com/neilotoole/sq/issues/1511

cc @iamanaws

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597814
base-commit: 5f9d1f822b7bc6a69943f2de75118a7ca4aa5e17

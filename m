From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-26.11] oelint-adv: 9.14.1 -> 9.14.2
Date: Fri, 11 Dec 2026 21:23:38 +0000
Message-ID: <601029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601029
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #600892 to `release-26.11`. The automatic backport failed.

Conflict resolution:
- `python3Packages.oelint-data`: `release-26.11` has 1.6.1, not 1.6.2 (the 1.6.1 -> 1.6.2 bump was not backported). I took the 1.7.0 version and hash from master and changed the commit title to `1.6.1 -> 1.7.0`. The `-x` trailers are kept.
- `oelint-adv`: applied without conflict.
- `python3Packages.oelint-parser` is 8.13.2 on `release-26.11`, the same as master. It satisfies the `oelint-parser ~= 8.12` requirement of oelint-adv 9.14.2, so no bump is necessary.

Changelogs:
- oelint-adv: https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.14.2
- oelint-data 1.6.2: https://github.com/priv-kweihmann/oelint-data/releases/tag/1.6.2
- oelint-data 1.7.0: https://github.com/priv-kweihmann/oelint-data/releases/tag/1.7.0

This PR was prepared with AI assistance (Claude Code). I reviewed the changes and the test results. Tested on x86_64-linux only.

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601029
base-commit: bee9e826e782dd07ec6f0ecb92422c7e995f8918

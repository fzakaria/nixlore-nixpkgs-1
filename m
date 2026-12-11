From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] sccache: 0.19.0 -> 0.21.0, enable tests, modernize
Date: Fri, 11 Dec 2026 23:23:17 +0000
Message-ID: <601084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601084
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211232317.ZYMU-hmwJzZj6VRf536gvkehY640NvpmkfM7XdJl89s@z>

Changelogs:
* https://github.com/mozilla/sccache/releases/tag/v0.20.0
* https://github.com/mozilla/sccache/releases/tag/v0.20.1
* https://github.com/mozilla/sccache/releases/tag/v0.21.0

Besides the update:

* Enable the test suite, which includes three patches for fixes I submitted upstream ([mozilla/sccache#3111](https://github.com/mozilla/sccache/pull/3111), [mozilla/sccache#3112](https://github.com/mozilla/sccache/pull/3112)), [mozilla/sccache#3112](https://github.com/mozilla/sccache/pull/3113))
* Drop `dist-client` from `buildFeatures`, the default features already include it
* Restrict `distributed = true` to the platforms `sccache-dist` builds on (x86_64 and aarch64 Linux, FreeBSD). It previously failed with a `compile_error!` elsewhere

Other notes:

* Upstream asks packagers to build with PGO (https://github.com/mozilla/sccache/blob/v0.21.0/docs/PGO.md), but I left it out because it makes the build non-reproducible
* `distributed = true` builds both binaries in one build with `dist-server` added to the default features. Upstream instead builds `sccache-dist` alone with `--no-default-features --features dist-server`. This would be a breaking change affecting `sccache.override { distributed = true; }`, so I left it out as well.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601084
base-commit: e3ab1d0dda1cfc0e38681f8a5bdb55bd812626f4

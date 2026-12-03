From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/limine: add installDeviceTree option
Date: Thu, 03 Dec 2026 09:45:18 +0000
Message-ID: <597007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597007
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203094518.Imgv1o7YMrTJRLSLD0FJIfVa8HsWBcFNFZOq8hjbJrM@z>

Resolves #596803

Adds `boot.loader.limine.installDeviceTree`, mirroring `boot.loader.systemd-boot.installDeviceTree` (defaults to true when `hardware.deviceTree.enable` is set and `hardware.deviceTree.name` is non-null).

Each generation records its DTB in the `org.nixos.limine` bootspec extension so generations and specialisations boot with their own blob, while existing systemd-boot generations keep theirs from `org.nixos.systemd-boot`. Both the py installer and limine-install-ng copy DTBs to `/limine/dtbs` and checksum them.

Installer fixes:

* Name installed files after their full path to prevent DTB collisions across kernel updates (kernels and initrds keep their existing names to avoid re-copying).
* Re-copy non-store files when they change, and fix the py installer writing a duplicate initrd secrets archive that prevented rotated secrets from reaching the ESP (covered by a new `initrdSecrets` test).
* Fail installation on destination name collisions instead of silently overwriting files.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597007
base-commit: a7cd05e34c120dd98ffa1e07e44fd1694d29068b

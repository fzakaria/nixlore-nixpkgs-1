From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.dj-rest-auth: fix build
Date: Mon, 14 Apr 2025 10:55:46 +0000
Message-ID: <398537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398537
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a patch to make the build compatible with `djangorestframework-simplejwt-5.5` (introduced by #395156).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)

- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

## `nixpkgs-review` result

### `x86_64-linux`

  :x: 27 packages failed to build:

- netbox
- netbox_4_1
- peering-manager
- python312Packages.netbox-attachments
- python312Packages.netbox-bgp
- python312Packages.netbox-contract
- python312Packages.netbox-documents
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-qrcode
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-routing
- python312Packages.netbox-topology-views
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- weblate
- python313Packages.netbox-plugin-prometheus-sd
- peering-manager.passthru.tests.peering-manager
- netbox.passthru.tests.netbox
- netbox_4_1.passthru.tests.netbox
- weblate.passthru.tests.weblate

  :white_check_mark: 7 packages built:

- python312Packages.dj-rest-auth
- python312Packages.drf-spectacular
- python312Packages.drf-standardized-errors
- python313Packages.dj-rest-auth
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- authentik

---
GitHub: https://github.com/NixOS/nixpkgs/pull/398537
base-commit: 1a11438b83b5694ed1a4e2b950ed7c111f6fe1cf

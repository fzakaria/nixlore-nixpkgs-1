From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Sat, 11 Jul 2026 21:34:55 +0000
Message-ID: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260711213455.KShSYUIUQHBNwL8FMKyiuA4yCJ1QUtPMJ9iObSv9vkM@z>

Unprivileges system-specific snippets in current modular services, so as to show by example how other consuming systems might use them.
Makes explicit that current config is for system-level services - see #524517.

Change assisted by claude.

This PR addresses issues around the current `(options ? systemd)`:

- in practice it glosses over superficial differences between e.g. NixOS [`systemd.services.<name>.environment`](https://search.nixos.org/options?channel=unstable&query=systemd.services.%3Cname%3E.environment&type=options#show=option%253Asystemd.services.%253Cname%253E.environment) vs Home Manager [`systemd.user.services.<name>.Service.Environment`](https://home-manager-options.extranix.com/?query=systemd.user.services.%3Cname%3E&release=release-26.05) (which ostensibly both used systemd), on top of further combinations: NixNG supports multiple service managers, and arguably each could facilitate system-level vs global user-level vs user-specific user-level services as well. this would make for conditionals structures having to somehow distinguish between a bunch of different cases.
- challenges around metadata, to offer environment-specific discoverability such that [NixOS Search](https://search.nixos.org/) could in the future per modular service show you for each environment whether it is supported, unsupported, or simply untested. these challenges are aggravated under the explosion of potential environments, as per the above point.
- brings discussions on which consumers deserve to be acknowledged in the monorepo
- it feels like a layer violation to me to have the `pkgs` space need knowledge of consumers -- including 'user-specific user-level systemd service for NixOS', as NixOS might be in the privileged position of incidentally being colocated in the nixpkgs repo, tho privileging it over other consumers might make for this weird double standard that'd be unfortunate even just for documentation purposes (having to explain why some consumers might get an easier way to do things than others)
- if other consumers have downstream repos, then i think keeping things in sync becomes a nightmare: if a repo like finix might have breaking changes every now and then, what would then happen to its service implementations in nixpkgs modular services? it would then need to pick a revision range of finit to target, and suddenly the version ranges of finix and nixpkgs that would actually be compatible would become restricted as well.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540863
base-commit: b36248b5559682e134bd229b69e6af9832e450eb

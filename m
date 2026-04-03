From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] contracts: init
Date: Fri, 03 Apr 2026 16:53:27 +0000
Message-ID: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260403165327.qBdtuwdZTFPixe5kZdlRVn-HJIXUg-GBCR-fjBcuuoY@z>

Implements contracts (https://github.com/NixOS/rfcs/pull/189). This work builds on the work of @ibizaman (and [earlier work](https://github.com/fricklerhandwerk/module-interfaces) by @fricklerhandwerk).

Closes https://github.com/NixOS/rfcs/pull/189.

For more information, see the [manual chapter](https://github.com/KiaraGrouwstra/nixpkgs/blob/contracts-automated/nixos/doc/manual/development/contracts.md) or the [options reference](https://kiaragrouwstra.github.io/contracts/options.html#opt-contractTypes).

Supersedes: https://github.com/NixOS/nixpkgs/pull/432529, https://github.com/NixOS/nixpkgs/pull/485453, https://github.com/NixOS/nixpkgs/pull/495303, https://github.com/NixOS/nixpkgs/pull/500287.

Disclaimer: I used a coding agent to get the work to this state.

## Use cases

- [abstract over alternative providers](https://shb.skarabox.com/contracts.html#contracts-why), whether between:
    - implementations (e.g. sops vs age for secrets)
    - NixOS-based vs external instances of the same service (where for the NixOS-based one we could automate configuring it as per consumer needs)
- make consumer-side logic more upstreamable by decoupling it from downstream use

## Contents

A contract lets a consumer request a resource, for example a secret file, without a dependency on one specific provider. The consumer sends a `request`, and the provider sends back a `response`.

- `lib.contracts`: the contract types of nixpkgs. This PR adds one contract type, `fileSecrets` (`request`: `mode`, `owner`, `group`; `response`: `path`). Each contract type has `meta` and an `interface` module. It also has `mkContract` (the option type for a consumer), `mkProviderType` (the option type for a provider) and `requestAliases` (to rename `request` options).
- `lib.contract.module`: the routing module. It can be imported into each module system. For each contract type it has these options:
  - `contracts.<type>.want`: the requests of the consumers, at `want.<consumer>.<option>`, nested to any depth.
  - `contracts.<type>.providers.<name>`: where to find the provider option of each provider: `module` (the options of the provider) and `contract` (the path of the provider option in `module`, by default the name of the contract type). With `module`, a tool can also find the other options of the provider, for example to make a configuration form.
  - `contracts.<type>.defaultProvider` or `contracts.<type>.defaultProviderName`: the provider that gets the requests.
  - `contracts.<type>.instances`: the provider of each request. This replaces `defaultProvider` for one request.
  - `contracts.<type>.providerRequests`: the requests that each provider must fulfill.
  - `contracts.<type>.results`: the `request` and the `response` of each entry in `want`.
- `nixos/modules/contracts`: imports the routing module into NixOS.
- `nixos/modules/testing/hardcoded-secret.nix`: a `fileSecrets` provider for tests. It is not safe for production.
- `services.stash`: the first consumer. Its secret options accept a path or a contract. Contracts are opt-in: the user sets the `response` from `results`.
- `lib.types.nestedAttrsOf` and nested helpers in `lib.attrsets`, for the nested `want` entries.
- A manual chapter, module tests in `lib/tests/modules.sh`, and NixOS tests in `nixosTests.contracts`. One module test shows contracts across two nodes.

## Differences from the RFC

1. **Topology: point-to-point vs aggregated:** In the RFC, each consumer links directly to one provider (`consumer.provider = config.services.restic...`), and the provider links back to the consumer (`provider.consumer = config.services.nextcloud...`). Here, consumers send their requests to `contracts.<type>.want`, and providers register in `contracts.<type>.providers`. `defaultProvider` selects the provider for all requests, and `instances` can select a different provider for one request. Thus the links go in one direction only, and the "dual link" problem of the RFC does not occur.
1. **Not only NixOS:** The RFC is for NixOS only. `lib/contracts/module.nix` does not use NixOS options, so that other systems can use contracts, for example home-manager, nix-darwin or NixBSD.
1. **Contract types separate from contracts:** The RFC declares contracts in `contracts.<name>` with `deferredModule` types. Here, the contract types (`contractTypes`) are separate from the requests (`contracts`). The contract types of nixpkgs are in `lib.contracts`, thus documentation builds in the sandbox can use them. Projects outside nixpkgs can add contract types in `config.contractTypes` (without this documentation).
1. **Naming: input/output vs request/response:** The RFC uses `input` and `output`. This PR uses `request` and `response`. These names show the direction: a consumer requests, and a provider responds. `request` is also the name in [SelfHostBlocks](https://github.com/ibizaman/selfhostblocks).

## Tests to run on changes

- `bash lib/tests/modules.sh`
- `nix-build -A nixosTests.contracts`
- `nix-build -A stash.passthru.tests.stash`
- `nix-build nixos/release.nix -A manualHTML.x86_64-linux`

## Next steps

These changes are not breaking, thus they can come after this PR:

- [x] more real-life experience with the implementation - functionality here has been tested at [fediversity](https://git.fediversity.eu/fediversity/fediversity/)
- [ ] [modular services](https://nixos.org/manual/nixos/stable/#modular-services) support, with the same API as NixOS modules. This also helps to port NixOS modules that have more than one service (https://github.com/NixOS/nixpkgs/pull/490688).
- [ ] [optional feature support in a contract](https://github.com/KiaraGrouwstra/nixpkgs/compare/contracts-automated...KiaraGrouwstra:nixpkgs:contracts-tags), as suggested [on discourse](https://discourse.nixos.org/t/pre-rfc-decouple-services-using-structured-typing/58257/43) (I am not sure about this yet)
- [ ] support for more systems ([home-manager](https://github.com/nix-community/home-manager/compare/master...KiaraGrouwstra:home-manager:contracts), ...)
- [ ] more contract types (for example this [draft](https://github.com/KiaraGrouwstra/nixpkgs/compare/contracts-automated...contracts-new-types))

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

Assisted-by: Claude:claude-opus-5-5

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506343
base-commit: b12de79c64c80c01b0c2c812a8b14b13d3518559

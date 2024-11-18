From: "dnwe" <dnwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ibmcloud-cli: 2.27.0 -> 2.30.0
Date: Mon, 18 Nov 2024 23:16:24 +0000
Message-ID: <357112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357112
X-GitHub-Login: dnwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updating ibmcloud-cli to the latest available [v2.30](https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.30.0) release, which encompasses the following releases (link to changelogs):

| RELEASE URL | DATE |
| ----------------------------------------------------------------------- | -------------------- |
| https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.30.0 | 2024-11-06T21:43:28Z |
| https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.29.0 | 2024-10-18T14:29:01Z |
| https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.28.2 | 2024-10-08T02:03:17Z |
| https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.28.1 | 2024-10-01T18:34:59Z |
| https://github.com/IBM-Cloud/ibm-cloud-cli-release/releases/tag/v2.28.0 | 2024-09-17T20:01:19Z |

## v2.30.0 changelog

### New Commands

- `assist` ask IBM Cloud AI assistant a question. More details [here](https://cloud.ibm.com/docs/overview?topic=overview-ask-ai-assistant#ai-assistant-cli)

### Commands Changed

- `iam access-group-template-version-delete` supports deleting by template name in addition to ID
- All `iam` `template` and `assignment` commands return the entire JSON response

## Other Changes

- Tracing header is added to outbound requests of the CLI to facilitate end-to-end call tracing for IBM services

## v2.29.0 changelog

Command list help is organized by function.

## v2.28.2 changelog

No functional changes from the prior release. This release adds Windows versions missing from 2.28.1.

## v2.28.1 changelog

Windows versions are not updated in this release.

### Bug Fixes

- `iam service-api-key-update` was not properly handling the `-n` parameter as of release 2.28.0. Restoring the correct functionality

## v2.28.0 changelog

### Commands Changed

- `catalog pricing` improves help text, adds support for global deployment pricing, and adds tier pricing information to output
- `iam access-group-policy-create` now accepts `--service-group-id IAM` to allow creating a policy for this service group (this is the only possible service group at this time)
- `iam account-settings-update` adds `--unset-allowed-ip-addresses` to clear the allowed IP addresses for an account
- `iam authorization-policy-assignment` and `authorization-policy-template` enterprise commands are added
- `resource service-instance` details the onetime credential setting for the instance
- `resource instances` command is added to list all instances irrespective of type
- `resource service-instance-create` may enforce `--service-endpoints` as a required parameter depending on the service definition
- `resource service-instance-create` warns a user when selecting a public endpoint
- `resource service-instance-create` adds `--onetime-credentials` to direct that the service credentials be returned but not stored in IBM Cloud
- `resource service-instances` adds `--all-pages` to allow attempting to query all service instances
- `resource service-key` details the onetime credential setting for the key
- `resource tag-attach` adds `--update` to update specified tags
- `target` adds `--choose-account | -ca` to improve switching accounts at the command line
- `--version | -v` improves the version format with the Copyright on a 2nd line

### Bug Fixes

- `resource service-key-create` handles valid CRN or None as input for role and correctly enforces default role when Service ID is specified
- various commands correct an error in the help output when arguments are also specified (ex: `iam access-group-policy-create`)

## Other Changes

- Upgrades Golang to 1.22.7
- Upgrades Dev plug-in to 3.2.1
- Cloud Foundry Notices are removed from all installers

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/357112
base-commit: 96b329f8050d026fa3490d21af1b5c58cf13b384

From: "dcasier" <dcasier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] nixos/pdns-recursor: generate configuration in YAML
Date: Wed, 29 Jan 2025 19:58:59 +0000
Message-ID: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The change allows pdns-recursor.settings to be defined in a format similar to the official YAML configuration.

The old options have been carried over, but in the YAML structure.

The configuration is entirely in pdns-recursor.settings and can be extended (YAML freeformType).

The mkRenamedOptionModule are defined, however, the user will have to review what is defined in "settings"

## pdns-recursor notes

> Starting with version 5.0.0, Recursor supports a new YAML syntax for configuration files as described here. If both recursor.conf and recursor.yml files are found in the configuration directory the YAML file is used. A configuration using the old style syntax can be converted to a YAML configuration using the instructions in [Conversion of old-style settings to YAML format](https://docs.powerdns.com/recursor/appendices/yamlconversion.html).

> Release 5.0.0 will install a default old-style recursor.conf file.

> Starting with version 5.1.0, in the absence of a recursor.yml file, an existing recursor.conf will be processed as YAML, if that fails, it will be processed as old-style configuration. Packages will stop installing a old-style recursor.conf file and start installing a default recursor.conf file containing YAML syntax.

> With the release of 5.2.0, the default will be to expect a YAML configuration file and reading of old-style recursor.conf files will have to be enabled specifically by providing a command line option --enable-old-settings.

> In a future release support for the “old-style” recursor.conf settings file will be dropped.

## Things done

- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [X] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/377801
base-commit: 548ac5ddd382002e9e38ab0d557479dc82e8bbf8

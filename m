From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ldap: avoid top-level `with` expression
Date: Wed, 17 Jul 2024 18:34:12 +0000
Message-ID: <327992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327992
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #208242 

## Motivation

Top-level `with` turns off any sort of typo detection at parse time; the file must be actually evaluated to find out whether there's an error.

## Description of changes

- [x] Inherit `mkIf`, `mkOption`, `types` and a couple others from `lib` as they are used pervasively
- [x] Otherwise, where something was used from `lib`, add `lib.`
- [x] Where something was used from `pkgs`, add `pkgs.`

## Things done

- [x] Tested with `nix-build -A nixosTests.lldap -A nixosTests.openldap -A nixosTests.sssd-ldap`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327992
base-commit: e22bde60c6bc05853b35a80991eb8e61002a9a11

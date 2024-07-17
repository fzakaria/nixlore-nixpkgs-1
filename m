From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/swap: avoid top-level `with` expressions
Date: Wed, 17 Jul 2024 18:20:27 +0000
Message-ID: <327991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327991
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #208242 

## Motivation

Top-level `with` turns off any sort of typo detection at parse time; the file must be actually evaluated to find out whether there's an error.
## Description of changes

- [x] Inherit `mkIf`, `mkOption`, and `types` from `lib` as they are used pervasively
- [x] Otherwise, where something was used from `lib`, add `lib.`
- [x] Where something was used from `utils`, add `utils.`

## Things done

- [x] Tested with `nix-build -A nixosTests.swap-partition`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327991
base-commit: f7e16c04252f130eb5a1318d7a0ff9d0fe67bfac

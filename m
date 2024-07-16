From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/users-groups: avoid top level `with lib`; use `lib` before `builtins`
Date: Tue, 16 Jul 2024 22:45:11 +0000
Message-ID: <327757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327757
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #208242 

## Motivation

Top-level `with` turns off any sort of typo detection at parse time; the file must be actually evaluated to find out whether there's an error.

## Description of changes

- [x] Pulled in every symbol used in this file from `lib` in an `inherit` statement
- [x] If a symbol could come from `lib` but was used from `builtins`, switch to `lib`

## Things done

- [x] Tested with `nix-build -A nixosTests.installer.simple`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327757
base-commit: 98537d08c3ba69509345021d11d6bca49ad82296

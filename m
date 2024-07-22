From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] {gradle.fetchDeps,shattered-pixel-dungeon}: fix eval on Nix 2.3.18
Date: Mon, 22 Jul 2024 18:07:08 +0000
Message-ID: <329212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329212
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

I discovered this problem developing tests for `nixpkgs-check-by-name` in nixos/nixpkgs-check-by-name#79. Nix 2.3.18 is `nixVersions.minimum`.

The changes were introduced in #272380. CC @chayleaf.

## Description of changes

- [x] Use `./. + "relative path"` instead of constructing a path with newer Nix syntax.
- [x] Use `lib.compareLists` instead of comparing lists directly.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [x] Nix 2.3.18 (`nixVersions.minimum`)
  - [x] Nix 2.23.2 (`nixVersions.latest`)
  - [x] Nix 2.18.5 (`nixVersions.stable`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/329212
base-commit: 27ab0078d8c9578583f6891ca506fb8c1e13b37c

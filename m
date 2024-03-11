From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: move the list of supportedSystems from `pkgs/top-level/release.nix` to `lib/systems/doubles.nix`
Date: Mon, 11 Mar 2024 18:21:00 +0000
Message-ID: <295083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295083
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This allows flakes which depend on `nixpkgs` to reference this list from `nixpkgs.lib.systems.doubles.builtOnNixosHydra`, which is a long name but very true. These are the doubles that are built on [Hydra](https://hydra.nixos.org/)!

See also:
- https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md
- https://github.com/NixOS/rfcs/pull/112 (closed)
- https://github.com/NixOS/nixpkgs/pull/143732 (stalled)
- https://github.com/nix-systems/default

## Things done

- [x] Ran `nix-build pkgs/top-level/release.nix -A coreutils.x86_64-linux` to see that `release.nix` worked
- [x] Ran `nix-instantiate --strict --eval -A lib.systems.doubles.builtOnNixosHydra` to see the list.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/295083
base-commit: 236fdd549f0ec83afbe263e76c6fd6253057ab62

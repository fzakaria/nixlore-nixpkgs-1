From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: avoid top-level `with ...;` in lib/kernel.nix
Date: Mon, 11 Mar 2024 15:10:01 +0000
Message-ID: <295007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295007
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

What it says on the tin. Uses the refactor strategy that looks for the uses of names [coming from `lib`.](https://gist.github.com/philiptaron/04326000d5ff20cb72c2805efd09701c)

## Things done

- [x] Tested, as applicable:
  - [x] `nix-instantiate --strict --eval lib/tests/misc.nix`
  - [x] `nix-instantiate --json --eval --expr "let lib = import ./lib; in builtins.attrNames (import ./lib/kernel.nix { inherit lib; })"`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/295007
base-commit: 587a40f999028a5b236c0963f0cca20bdb8e0c9d

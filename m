From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.trivial: use explicit attrsets instead of an implicitly recursive attrset
Date: Tue, 12 Mar 2024 18:18:58 +0000
Message-ID: <295383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295383
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is a pure refactor. There is no functional change. The documentation (with `nixdoc`) is the same, if re-arranged slightly (the order the names are mentioned in the attrset is the order that `nixdoc` uses).

By virtue of being in a `let` block, we can just access names instead of going through `lib.trivial`.

I brought in the names from `lib.strings`, `lib.lists`, and `lib.sources` instead of pulling them from `builtins` wherever possible, following @infinisil's advice.

## Things done

- [x] Tested, as applicable:
  - [x] `nix-instantiate --strict --eval lib/tests/misc.nix`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/295383
base-commit: 3cba398919fe437241002db2c147e811d9f42a50

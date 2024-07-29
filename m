From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs-manual: use injected revision only
Date: Mon, 29 Jul 2024 18:45:16 +0000
Message-ID: <330915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330915
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for change

`nixpkgs-manual` is [listed as a rebuild](https://github.com/NixOS/nixpkgs/pull/311459#issuecomment-2254523011) on every single PR since I introduced it to the top-level packages in #311459. 

## Description of change

The existing derivation used `lib.trivial.revisionWithDefault` in its build phase. Due to that, the derivation will change with every Git commit, which then causes the manual to be rebuilt on every single PR or commit.

Using `nixpkgs.rev` (or the dummy value "master" if it's not present) means that the manual will contain the revision if built on Hydra, but will not otherwise.

Why?

1. https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-configuration shows that `pkgs/top-level/release.nix` is passed the `nixpkgs` attrset, which is a "Git checkout".
2. Git checkouts come from [`builtins.fetchGit`](https://nix.dev/manual/nix/2.18/language/builtins#builtins-fetchGit) and include the `rev` attribute.
3. The `rev` attribute is what `lib.trivial.revisionWithDefault` would have returned.

So, using `nixpkgs.rev or "master"` exclusively will cause the rebuilds on every commit to cease, but will allow "official" nixpkgs manual built on Hydra to continue to reference a specific commit.

The line this PR replaces was introduced in be4d19ff1a9a327ae805fdb344470ed6450256fc by @pennae (#239636).

https://github.com/NixOS/nixpkgs/blob/be4d19ff1a9a327ae805fdb344470ed6450256fc/doc/default.nix#L80

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested the look and feel of the Nixpkgs manual.
- [x] Made another commit and saw zero rebuilds.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330915
base-commit: 179867eb14cfe33d75ab3b4f42f93c2b142aa551

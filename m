From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [staging-next] avoid borg evaluation warning "cargoSha256 is deprecated"
Date: Tue, 23 Jul 2024 15:37:40 +0000
Message-ID: <329435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329435
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Borg currently fails with this error on staging-next (https://github.com/NixOS/nixpkgs/pull/328673):

https://gist.github.com/GrahamcOfBorg/ce67b0d241bb104ef30d11a8a6a58bf0
```
nix-env did not evaluate cleanly:
 ["trace: evaluation warning: cargoSha256 is deprecated. Please use cargoHash with SRI hash instead",
"trace: evaluation warning: cargoSha256 is deprecated. Please use cargoHash with SRI hash instead",
"trace: evaluation warning: cargoSha256 is deprecated. Please use cargoHash with SRI hash instead",
"trace: evaluation warning: cargoSha256 is deprecated. Please use cargoHash with SRI hash instead",
"trace: evaluation warning: cargoSha256 is deprecated. Please use cargoHash with SRI hash instead",
"trace: evaluation warning: cargoSha256 is deprecated. Please use cargoHash with SRI hash instead",
"trace: evaluation warning: cargoSha256 is deprecated. Please use cargoHash with SRI hash instead",
"trace: evaluation warning: cargoSha256 is deprecated. Please use cargoHash with SRI hash instead"]
```
These were the only two occurrences I found, let's see if there's others hiding.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/329435
base-commit: d284ef371ef0ad8e60c6c69ca3b1b06b06432b00

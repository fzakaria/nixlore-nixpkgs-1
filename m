From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] postgresqlTestHook: shutdown on failure
Date: Fri, 14 Mar 2025 20:58:11 +0000
Message-ID: <389938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389938
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This improves postgresqlTestHook in two aspects:~~
- ~~One is, that postgresql doesn't need to be added manually to every
nativeCheckInputs list anymore.~~
- ~~The other is, that all those tests now run with a specially pinned
PostgreSQL version, which can be updated independently via staging.~~

~~This allows us to ship updates to PostgreSQL faster by going to master
directly. In the normal case, the latest version and the test version
evaluate to the exact same derivation, so no duplicate builds. Only
while a minor update for the test version is going through staging, the
two versions differ temporarily.~~

Change of plans: Only some small improvements to `postgresqlTestHook` left.

## Things done

Hopefully the number of rebuilds is low enough for master :thinking: 

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/389938
base-commit: 0deef54a2dc4917dc019eb61501045663a4c972a

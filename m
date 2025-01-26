From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Sun, 26 Jan 2025 14:34:22 +0000
Message-ID: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was merged in #303849 and reverted in #376899, because of https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2614240177.

Turns out the nixos/nixpkgs module still wasn't happy with what I tried in eec21001b0f7961cb84fe40512e8238ec3effb87. Thus, I removed that commit out of the reapplication and am trying again:

- The first commit prepares the nixos/nixpkgs module for composability of nixpkgs.
- The second commit reapplies #303849 minus the above mentioned commit.
- The third commit adds some assertions to guard against the underlying problem, described below.

The composability of nixpkgs depends on not passing elaborated systems into `localSystem` and `crossSystem`. Once you pass in an elaborated system, you can't use any of the package sets like `pkgsStatic` anymore. This is due to how `lib.systems.elaborate` works - it can't handle arbitrary fields properly when overriding and will return garbage, i.e. certain fields out of sync. For example, you can quickly end up with `libc == musl`, but `isMusl == false` etc.

My first attempt on the nixos side was to store the original arguments for localSystem/crossSystem etc. and pass those on. After investigating more, however, I think a cleaner approach is to just not elaborate the systems via `apply` for the nixos module anymore. The module had self-contradictory statements in this regard:

https://github.com/NixOS/nixpkgs/blob/f706899481a5de7979b69f840ec2eb16e813cb82/nixos/modules/misc/nixpkgs.nix#L202-L204

and

https://github.com/NixOS/nixpkgs/blob/f706899481a5de7979b69f840ec2eb16e813cb82/nixos/modules/misc/nixpkgs.nix#L310-L313

In the first commit here, I am getting rid of the elaboration, making it easier to pass those values on to new incarnations of nixos without accidentally passing on elaborated systems.

I would appreciate a review of the nixos/nixpkgs module side. Also touching the nixpkgs/read-only module, which @roberth introduced.

## Things done

Couldn't figure out how to run e.g. all tests from nixos/release-small locally.

How do I do that?

- Built on platform(s)
  - [ ] x86_64-linux 
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376988
base-commit: 7ad7702fa8b0d409aaf83eba8be1479b97823cdc

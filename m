From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/avahi: fix mDNS name resolution
Date: Thu, 18 Jan 2024 16:55:10 +0000
Message-ID: <281819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281819
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying Avahi program was updated in 23.11, but it changed the names of "mdns_minimal" to "mdns4_minimal" and "mdns6_minimal". This is fixed in unstable, but for 23.11 it means there is a regression since DNS name resolution for mDNS hosts (e.g., foo.local) won't work any more.

This changeset fixes the issue by using the new configuration syntax.

Resolves issue #281445

## Description of changes

When nssmdns is enabled, use mdns4_minimal and mdns6_minimal in nsswitch.conf. The configuration syntax has been redesigned in the master branch for the next release, but this will work for 23.11 for now.

Even though mdns6_minimal is included in nsswitch.conf, it will work fine (be ignored) on systems that have disabled IPv6 (I tested this).

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [X] Tested that "ping otherhost.local" works after applying this patch.
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281819
base-commit: a1aa4980b64eb5fbfa652da57ed4de92e92be630

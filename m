From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cargoHash` might be different on linux and darwin systems
Date: Tue, 30 Apr 2024 20:44:25 +0000
Message-ID: <308089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308089
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `cargoHash` might be different on linux and darwin systems.  I know that [kanata], [atuin] and [trunk-ng] have this problem.  There are [more affected packages][more].

This problem seems to be caused by the [case sensitivity][cause] of file systems.

Enabling `useFetchCargoVendor` solves this.

[kanata]: https://github.com/NixOS/nixpkgs/pull/306546
[atuin]: https://github.com/NixOS/nixpkgs/pull/224411
[trunk-ng]: https://github.com/NixOS/nixpkgs/pull/276488
[cause]: https://github.com/NixOS/nixpkgs/pull/306546#discussion_r1584771680
[more]: https://github.com/NixOS/nixpkgs/pull/306546#discussion_r1584378508

### Additional context
- `buildGoModule` solves [a similar problem][go] using `proxyVendor`.
- related upstream issues:
  - https://github.com/rust-lang/cargo/issues/13722
  - https://github.com/rust-lang/cargo/issues/14020
- workarounds in Nixpkgs
  - [kanata](https://github.com/NixOS/nixpkgs/blob/e4ca168c1baaaf05f3ad338d3826bab16d4f6c40/pkgs/tools/system/kanata/default.nix#L25-L44): not needed any more after [switching](https://github.com/NixOS/nixpkgs/commit/93f86b0dfebe49aadce23835ebd1448db9346f7f) to `useFetchCargoVendor`
  - [samply](https://github.com/NixOS/nixpkgs/blob/4877ea239f4d02410c3516101faf35a81af0c30e/pkgs/development/tools/misc/samply/default.nix#L21-L42)
  - [slippy](https://github.com/NixOS/nixpkgs/blob/4877ea239f4d02410c3516101faf35a81af0c30e/pkgs/applications/misc/slippy/default.nix#L25-L44): not needed any more after [switching](https://github.com/NixOS/nixpkgs/commit/100e36aa2f71dade7c02960eed64c1e5b9ff8c3c) to `useFetchCargoVendor`
  - [atuin](https://github.com/NixOS/nixpkgs/blob/53d915d81fd74d2ae8bd3eebcaa03958d684afba/pkgs/by-name/at/atuin/package.nix#L26-L50): not needed any more after [switching](https://github.com/NixOS/nixpkgs/commit/668b7e734d6373350de1466fe9e6272f2ab94391) to `useFetchCargoVendor`

[go]: https://github.com/NixOS/nixpkgs/issues/129730

### Notify maintainers

@NixOS/rust

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308089

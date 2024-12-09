From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nuget-to-nix` fails only via `fetch-deps` on certain .NET project
Date: Mon, 09 Dec 2024 08:25:11 +0000
Message-ID: <363497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363497
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

From https://github.com/NixOS/nixpkgs/pull/337548#discussion_r1874346139: Running `nuget-to-nix` the old manual way works for this project, but not via `fetch-deps`.

[sample output when invoked as `./result`](https://gist.github.com/YoshiRulz/238884e8a9fecc7da06db881d9bbdfaf)

## Steps To Reproduce

Steps to reproduce the behavior:

1. Checkout https://github.com/diadatp/nixpkgs/commit/24c766462e3c3b4ff6b49523d0a9b4dadcaf2117 (packages https://github.com/AssetRipper/AssetRipper)
2. `nix-build --pure -A assetripper.fetch-deps && ./result`

## Expected behavior

"Succesfully wrote lockfile to .../pkgs/by-name/as/assetripper/deps.nix"

## Additional context

This seems to be a regression. At 0e5b1ff245cd4b03363a7bf093a094de0de1fc13 or e7fb591c9263c26b4a805c7c98e9c109cff83a88, it fails, but at 346e862689ec4942ce4fe4c4352564e8724d7ebf (`e7fb591c9^`) and earlier it succeeds. (If you copy the expression from the commit linked above, it will need changing slightly as it relies on newer features.)

## Metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05beta403.67a8b308bae9`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.2`
- channels(root): `"nixos-24.05"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@corngood

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363497

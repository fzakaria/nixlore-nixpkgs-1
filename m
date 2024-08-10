From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos-rebuild: Support `system.nix` by default
Date: Sat, 10 Aug 2024 22:40:20 +0000
Message-ID: <333788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333788
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

(in addition to various minor improvements)

Previously, `nixos-rebuild -A foo` would build the `default.nix` in the current directory, while `nixos-rebuild` without `-A` would not use file-based building at all.

This difference compared to what `nix-build` would do is confusing. Furthermore, using `default.nix` is not great, because there's many of those files all around, and they're almost never for NixOS.

This PR fixes those two issues by:
- Removing support for using `default.nix` as a default when using `--attr`, **this is a breaking change**, but support for this has not made it to a stable branch
- Using the `<nixos-system>` entry in NIX_PATH as the default if it exists
- Otherwise, use the `system.nix` file in the current directory or any of its parents, if it exists, as a default
- Otherwise, use `/etc/nixos/system.nix` as a default

While `system.nix` could be conflated with the `system` Nixpkgs argument, there's no practical way for this to cause problems, because `system` is never specified in a file.

Having this finally allows using `nixos-rebuild` without any arguments and without any `NIX_PATH` entries, effectively a way to declaratively use NixOS without `nix-channel`!

I think it's important to get this for the next release, so that we don't bake in stability for the `default.nix` behavior.

Unfortunately I'm a bit low on time, but if @amozeo (who pioneered the file-based building with https://github.com/NixOS/nixpkgs/pull/320462) could take this PR to its conclusion I'd be very grateful!

## Things done
- [ ] Tests
- [ ] Documentation

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/333788
base-commit: 6564ac0e411226493604200843f77df8f6dad6cd

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nix-daemon: go via the Nix daemon even as `root`
Date: Tue, 10 Jun 2025 21:51:07 +0000
Message-ID: <415701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415701
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS module for the Nix daemon now defaults to using `NIX_REMOTE=daemon`
for all users by setting `environment.sessionVariables.NIX_REMOTE = "daemon";`.

This ensures that all user-initiated Nix operations go through the `nix-daemon`
even when run interactively as the root user.

Most users does not know about the single user mode anymore and it is *de*creasingly supported. With things like cgroups, running without mediation via the nix-daemon is increasingly harder and should be reserved to specialized tools that understands how to create the right environment to run the Nix tools that would perform direct store access.

Manual overrides are still possible by simply setting `nix.envVars.NIX_REMOTE = "";` or by unsetting it in your interactive environment.

Do note that doing `sudo nixos-rebuild` will exactly fall under this
scenario, i.e. the Nix invocations will perform direct store access
instead of using the Nix daemon. After this change, this will not be the
case anymore.

## Things done

- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)): `nixosTests.misc`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [x] (Module updates) Added a release notes entry if the change is significant
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/415701
base-commit: e4d367e8cb63da96ac301d8f9cbed7b96ff6bb73

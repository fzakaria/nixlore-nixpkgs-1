From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] various: remove useless callPackage
Date: Wed, 18 Jun 2025 12:07:55 +0000
Message-ID: <417818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417818
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pattern of `callPackage ({ }: ...) { };` is quite pointless - or I'm missing its purpose.

The only remotely useful case is where you have an expression calling `callPackage` on multiple functions, some of which might need arguments and some don't. This happens for example in `pkgs/development/cuda-modules/generic-builders/manifest.nix` or `pkgs/development/compilers/flutter/artifacts/prepare-artifacts.nix`.

For this reason, I couldn't add an error thrown to `callPackge` directly.

Maybe we can instead add a linting rule to `nixpkgs-vet`, where patterns that `callPackage` on a specific file or an inlined function, must have arguments? This would still allow importing variable-defined files/functions without arguments in edge-cases.

*Background: I'm trying to find the position of a package via `callPackage`, which could be much more precise than the current approach in `meta.position`. But this only works for functions with arguments. I could special case the position-code, but I figured that this more likely than not something that people run into accidentally and not on purpose.*

## Things done

Should not cause rebuilds.

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/417818
base-commit: 2ed8cd393566ef7bc18575b39689ac519d03a892

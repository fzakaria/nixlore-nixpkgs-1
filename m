From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc15: fix cross compiler builds
Date: Thu, 03 Jul 2025 10:43:42 +0000
Message-ID: <422046.r2982678343@nixpkgs.nixlore.dev>
In-Reply-To: <422046@nixpkgs.nixlore.dev>
References: <422046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422046#pullrequestreview-2982678343
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR refines the patch application logic to skip `libstdc++-target.patch` for GCC 15 and newer, as it’s no longer needed for cross-compiler builds.

- Add `!atLeast15` guard so the patch only applies on GCC versions older than 15 when cross-building.
- Preserve original cross-build detection via `!lib.systems.equals targetPlatform hostPlatform`.

Comments suppressed due to low confidence (2)
**pkgs/development/compilers/gcc/patches/default.nix:65**
* [nitpick] Add a brief comment explaining that `libstdc++-target.patch` is no longer required starting with GCC 15 to help future maintainers understand the version guard.
```
[ ]
```
**pkgs/development/compilers/gcc/patches/default.nix:67**
* Verify that `atLeast15` is defined and correctly reflects GCC 15+, otherwise this change could introduce an undefined variable error during evaluation.
```
++ optional (!lib.systems.equals targetPlatform hostPlatform && !atLeast15) ./libstdc++-target.patch
```

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Sat, 25 Jan 2025 20:58:32 +0000
Message-ID: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replaces all remaining uses of `substituteAll` (the nix function) with `replaceVars` and `replaceVarsWith` for #237216.

The commit was created by:
- Running my [ast-grep based replacer](https://github.com/technowledgy/refactor-tractor/blob/main/rules/no-substitute-all-nix.yml) for substituteAll -> replaceVars.
- Fix everything that couldn't be done automatically.

Tested with:
- [`lint-replace-vars`](https://github.com/technowledgy/refactor-tractor/blob/main/rules/no-broken-replace-vars.yml) and
- [`build-replace-vars`](https://github.com/technowledgy/refactor-tractor/blob/main/scripts/build-replace-vars.nu)

The idea behind this approach to testing is described in https://github.com/technowledgy/refactor-tractor?tab=readme-ov-file#build-replace-vars.

## How to review?

Hop on the [refactor tractor](https://github.com/technowledgy/refactor-tractor):
- checkout this branch locally
- clone the refactor-tractor repo and enter its devshell
- run `build-replace-vars <path-to-checked-out-nixpkgs>`
- run `lint-replace-vars <path-to-checked-out-nixpkgs>`

Right now, there will be two build failures for lua, which are being fixed in #376792 and IIRC three linter errors, which have been fixed in #376728, but haven't made their way into this PR, yet.

If you want to see what's happening for the build command, do `NU_LOG_LEVEL=debug build-replace-vars ...` instead and see the expressions we're building fly by.

Instead of reviewing all the changes made in this PR, you could also re-run the `no-substitute-all <nixpkgs-path>` command from that repo on the base commit of this branch - and then compare the result of that to the HEAD of this branch. This would show the manual changes I made on top, a lot less to look at. On the flip-side - you'd probably have to dig into the ast-grep rules a bit as well ;)

## Things done

- Built on platform(s)
  - [x] x86_64-linux (via tools mentioned above)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376800
base-commit: dfd366680e5dbfb97c454ae6b07fca3737a5bc7e

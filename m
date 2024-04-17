From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make `npm`/`yarn` hooks not depend on `nix`
Date: Wed, 17 Apr 2024 12:50:30 +0000
Message-ID: <304779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304779
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might not be a bug, but there is no "packaging improvement request" issue category, AFAIK. So I am filing this as a bug.

I recently noticed that I was often rebuilding electron from source, despite not overriding anything "electron-related" in my config and tracking `nixos-unstable` which should have electron already pre-built.

After some investigation, I was able to narrow it down to the following dependency chains:

- `electron` -> `electron-unwrapped` -> `prefetch-yarn-deps` -> `nix`
- `electron` -> `electron-unwrapped` -> `npm-config-hook` -> `prefetch-npm-deps` -> `nix`

I am overriding `nix` in my config, so that explains the rebuild. However, it's not immediately clear to me, why do the `prefetch-*` scripts have to depend on `nix`. A cursory glance at their code suggests that they use [`nix-hash`](https://github.com/NixOS/nixpkgs/blob/2e359fb3162c85095409071d131e08252d91a14f/pkgs/build-support/node/fetch-yarn-deps/index.js#L194) and [`nix hash`](https://github.com/NixOS/nixpkgs/blob/2e359fb3162c85095409071d131e08252d91a14f/pkgs/build-support/node/fetch-npm-deps/src/main.rs#L269) to compute the NAR hash of a path. `prefetch-yarn-deps` also depends on `nix` via `nix-prefetch-git` [used here](https://github.com/NixOS/nixpkgs/blob/2e359fb3162c85095409071d131e08252d91a14f/pkgs/build-support/node/fetch-yarn-deps/index.js#L52).

Unless I am misunderstanding something, the fact that these hooks depend on `nix` means that large parts (all?) of the js/node/npm/yarn/etc ecosystem will be getting rebuilt from scratch if the user wants to override/patch their `nix` version (despite the fact that there is no actual runtime dependency on `nix`). I think, that we should consider removing this dependency on `nix` if possible.

1) Unless I am misreading the code, it seems to me that the code paths that call `nix` are actually only used in update scripts and during interactive use. For example, `electron` [only uses the `fixup-yarn-lock` script](https://github.com/NixOS/nixpkgs/blob/2e359fb3162c85095409071d131e08252d91a14f/pkgs/development/tools/electron/common.nix#L115C7-L115C22) from `prefetch-yarn-deps` that doesn't seem to require `nix`. Similarly, `npm-config-hook` only uses `prefetch-npm-deps` with the [`--map-cache` and `--fixup-lockfile` options](https://github.com/NixOS/nixpkgs/blob/2e359fb3162c85095409071d131e08252d91a14f/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh#L69) which also don't appear to actually use `nix`.

    - Is it possible to split the `prefetch-*` packages so that the `fixup` logic used during builds is in a separate package that doesn't depend on `nix`?

    - Alternatively, the explicit dependency on `nix` can be removed, and the scripts can instead search for the `nix` binary on `PATH` only when it is actually needed (yeah, this might be a little bit impure, but it shouldn't really matter in this case, because `nix` is only used for hash computations here).

2) Even if I missed some cases where `prefetch-yarn-deps` and `prefetch-npm-deps` actually do use `nix` during the build process, it might be desirable to decouple these scripts from the full `nix` binary and instead use a standalone implementation of the required hashing algorithm (AFAIK, NAR hashing is extremely unlikely to change in the future, so we don't have to worry about future nix versions hashing things differently).

### Notify maintainers

electron: @yu-re-ka

prefetch-npm-deps: @lilyinstarlight @winterqt

prefetch-yarn-deps: **??? doesn't have any listed maintainers ???**

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304779

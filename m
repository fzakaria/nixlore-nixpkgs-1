From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.postgrest (darwin)
Date: Sun, 06 Jul 2025 10:57:23 +0000
Message-ID: <422911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422911
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

```
nix-build -A pkgsStatic.postgrest --argstr system aarch64-darwin
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Building library for postgrest-13.0.0..
[ 1 of 47] Compiling Paths_postgrest  ( dist/build/autogen/Paths_postgrest.hs, dist/build/Paths_postgrest.o )
[ 2 of 47] Compiling PostgREST.Auth.Types ( src/PostgREST/Auth/Types.hs, dist/build/PostgREST/Auth/Types.o )
[ 3 of 47] Compiling PostgREST.Config.JSPath ( src/PostgREST/Config/JSPath.hs, dist/build/PostgREST/Config/JSPath.o )
[ 4 of 47] Compiling PostgREST.Config.PgVersion ( src/PostgREST/Config/PgVersion.hs, dist/build/PostgREST/Config/PgVersion.o )
[ 5 of 47] Compiling PostgREST.Config.Database ( src/PostgREST/Config/Database.hs, dist/build/PostgREST/Config/Database.o )
/nix/store/2ypjzbj8w6dr62v8cax99shcbss7fsqj-stdenv-darwin/setup: line 1771: 41179 Segmentation fault: 11  ./Setup build

[... alternatively sometimes the following ... ]

Building library for postgrest-13.0.0..
[ 1 of 47] Compiling Paths_postgrest  ( dist/build/autogen/Paths_postgrest.hs, dist/build/Paths_postgrest.o )
[ 2 of 47] Compiling PostgREST.Auth.Types ( src/PostgREST/Auth/Types.hs, dist/build/PostgREST/Auth/Types.o )
[ 3 of 47] Compiling PostgREST.Config.JSPath ( src/PostgREST/Config/JSPath.hs, dist/build/PostgREST/Config/JSPath.o )
[ 4 of 47] Compiling PostgREST.Config.PgVersion ( src/PostgREST/Config/PgVersion.hs, dist/build/PostgREST/Config/PgVersion.o )
[ 5 of 47] Compiling PostgREST.Config.Database ( src/PostgREST/Config/Database.hs, dist/build/PostgREST/Config/Database.o )
ghc: internal error: ocGetNames_MachO: no segment load command
    (GHC version 9.4.8 for aarch64_apple_darwin)
    Please report this as a GHC bug:  https://www.haskell.org/ghc/reportabug
/nix/store/2ypjzbj8w6dr62v8cax99shcbss7fsqj-stdenv-darwin/setup: line 1771: 41817 Abort trap: 6           ./Setup build
```

### Additional context

This should happen on current `staging` as well, but more stuff to build there.

There is #52439, which seems related, but given the age and lack of activity since 2019, it might also not be (anymore).

### System metadata

Darwin community builder

### Notify maintainers

@NixOS/haskell 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422911

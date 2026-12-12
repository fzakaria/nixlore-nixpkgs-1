From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openjdk8: build from source
Date: Sat, 12 Dec 2026 14:56:32 +0000
Message-ID: <601386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601386
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212145632.6AgEpfdbVNpeXHd1n5107zpjeTUQ30c9gyC4l8k9abA@z>

Bootstraps OpenJDK 8. Referenced from the [Guix bootstrap of the JDK](https://codeberg.org/guix/guix/src/commit/fccd7554669ed49178948c75b9e5bbdc8d7265ad/gnu/packages/java-bootstrap.scm). There are many reasons as to why this could be needed. Refer to #314873.

Many things must be checked. I will edit this comment on every update. Reviews are appreciated.

## Current state

On `x86_64-linux`:

- Jikes builds and runs
- Classpath builds
- JamVM builds
- Icedtea builds
- JDK8 builds and runs
  ```sh
  ./result/bin/javac -version
  javac 1.8.0_514
  ```
- The current JDKs are untouched at the time of writing, and the build is not exposed to the package list (so OfBorg doesn't need to evaluate every package that will be rebuilt until we deem the PR good enough).
- `jikes`, `classpath`, `jamvm` and `icedtea` are built against their latest version, so they could be exposed to the packages list.

Build with `nix-build -- -A javaPackages.compiler.openjdk-source-bootstrap.all` (linkFarm for all added packages).
A cache is available at `https://app.cachix.org/cache/airone01`. Pubkey `airone01.cachix.org-1:+HKTZmTKthiKMNQzABHWDSMEUFC233bbkKmrjh8C6sc=`

## Question marks

If you have time, I require your advice and help on these points:

- [ ] Eclipse mirror: `https://archive.eclipse.org/` might need an entry in `mirrors.nix`
- [ ] Multi-stage: I have set up multiple scopes using `lib.makeScope`, but they're not very useful ATM. I have no idea on how to organize it.
- [ ] File organization: does it make sense?
- [ ] Deprecated software/sources: Multiple software packages used during this bootstrap are EOL, require patches, or compilation with `-Werror`. I have no solution. This is also what's done in Guix.
- [ ] Package names: I named the packages after their respective software. Should they have a `-bootstrap` suffix?
- [ ] The stupid hack at line 55 of `icedtea-7.nix`
- [ ] Maintainers: Wrote `maintainers = [];` in pretty much every package
- [ ] Licenses: double-checking doesn't hurt
- [ ] Platforms: all builds on `x86_64-linux`, but we need the `meta.platforms` entries to make sense.
- [ ] Commits: how should they be separated? One big commit?
- [ ] Should this be marked as a major package update to be included in the NixOS release notes?

## Links

- The [Bootstrappable article](https://www.bootstrappable.org/projects/java.html) on the JDK
- The [Guix JDK bootstrap](https://codeberg.org/guix/guix/src/commit/fccd7554669ed49178948c75b9e5bbdc8d7265ad/gnu/packages/java-bootstrap.scm)
- #313216
- Closes #314873
- Partly closes #353512

CC @bendlas who started a [similar bootstrap](https://github.com/bendlas/nixpkgs/blob/main/pkgs/development/compilers/openjdk/bootstrap-libre/default.nix) in 2024 If I'm not mistaken.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601386
base-commit: cbd8baf14435e788b7a4f427132b9f90b8ede8d4

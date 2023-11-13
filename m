From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: {target->host}Platform non-compiler-ish packages
Date: Mon, 13 Nov 2023 15:03:40 +0000
Message-ID: <267229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267229
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes no rebuilds; eval (at least for the hydra jobset) is unaffected.

## Description of changes

`stdenv.targetPlatform` really shouldn't be used by software that doesn't read, write, or manipulate executables.

I reviewed all uses of `targetPlatform` outside of `pkgs/development/compilers` and `pkgs/stdenv`, and replaced those which weren't involved in something which fits these criteria.  Nearly all of them appear to have arisen from confusion about the meaning of `host` and `target`.

## Findings

Here are the categories covering all the legitimate uses of `stdenv.targetPlatform` that I was able to find:

- assemblers and compilers (but not interpreters or JITs) which emit machine code
- debuggers and fuzzers (`host!=target` useful only if `host.canExecute target`)
- tools for manipulating executables (`bintools`, `patchelf`)
- emulators that need target binaries/firmware/bootloaders at emulator build time
- awkward exceptions:
  - `gobject-introspection` (technically a compiler, but does not emit machine code)
  - software which uses target-platform paths at build time
    - `pkg-config` (probably the only legit example)
    - `s6-rc-compile`, `s6-linux-init` (I may try to upstream a fix for this)
    - a few poorly-designed build managers


After this PR, there are only 65 files in `pkgs` but outside of `pkgs/development/compilers` which mention `targetPlatform`.  Filtering out `pkgs/development/tools/build-managers/`, `pkgs/top-level/`, `pkgs/stdenv`, and `pkgs/build-support` brings the number down to 35.

## Motivation

This PR is part of work towards a theory that the vast majority of nixpkgs ought to be oblivious to `targetPlatform`, and that we will all be happier that way.

- https://github.com/NixOS/nixpkgs/issues/263640

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267229
base-commit: f67b20cad6691a5844016876fb4e77082ad7ff34

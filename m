From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsi686Linux.nix
Date: Sun, 27 Apr 2025 11:29:08 +0000
Message-ID: <402257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402257
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Create a file named `default.nix` that contains this Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "580506c68f1c61c6c93092609347376f598e1dc4";
      nixpkgsTarball = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "03z8rc74xqjdym2aycs3a8hi9c3p11qsv2ampscg71lzzxxf035i";
      };
      pkgs = import nixpkgsTarball { };
    in
    pkgs.pkgsi686Linux.nix
    ```
2. Change directory into the directory that contains `default.nix` by running this command:

    ```
    cd <path-to-dir-that-contains-default.nix>
    ```
3. Try to build `pkgsi686Linux.nix` by running this command:

    ```
    nix-build
    ```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8xa381bm93jpp7nxpvk7h02c446g5k01-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/wd90idj2ffmv4ixdnjmcf7xm8z6yhm4w-0001-Revert-Actually-ignore-system-user-registries-during.patch
patching file src/libflake/flake/flakeref.cc
patching file tests/functional/flakes/flakes.sh
patching script interpreter paths in tests
tests/functional/suggestions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/fetchurl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/fetchPath.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/remote-store.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/recursive.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/bash-profile.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/zstd.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/nix_path.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/db-migration.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/fetchGitVerification.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/binary-cache-build-remote.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/config.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/timeout.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/gc-concurrent.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/build-remote-trustless-should-fail-0.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/substitute-with-invalid-ca.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/install-darwin.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/sh"
tests/functional/misc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/filter-source.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/fetchTree-file.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/fmt.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/placeholders.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/chroot-store.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/why-depends.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/fetchGitSubmodules.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/nix-channel.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/nested-sandboxing.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/output-normalization.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/build-remote-input-addressed.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/nar-access.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/readfile-context.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/fmt.simple.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/gc-auto.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/shell.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/check-reqs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/signing.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/hash-path.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/build-remote-trustless-should-pass-1.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/multiple-outputs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/build-remote-trustless-should-pass-3.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/brotli.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/read-only-store.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/fetchGit.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/gc-non-blocking.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/impure-derivations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/fetchMercurial.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/nix-daemon-untrusting.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/sh"
tests/functional/hash-convert.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/help.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/local-overlay-store/build-inner.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/local-overlay-store/optimise-inner.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/local-overlay-store/check-post-init-inner.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/local-overlay-store/remount.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/sh"
tests/functional/local-overlay-store/verify-inner.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/local-overlay-store/redundant-add-inner.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/local-overlay-store/add-lower-inner.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/local-overlay-store/stale-file-handle-inner.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/impure-eval.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/nix-copy-ssh.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/nix-collect-garbage-d.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/compression-levels.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/completions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/test-infra.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/eval-store.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/selfref-gc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/build-remote-trustless-should-pass-2.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/toString-path.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/path-info.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/debugger.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/user-envs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/ssh-relay.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/logging.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/referrers.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/nix-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/repair.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/store-info.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/repl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/legacy-ssh-store.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/extra-sandbox-profile.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/nix-copy-ssh-ng.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/build-dry.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/push-to-store-old.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/sh"
tests/functional/import-from-derivation.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/pass-as-file.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/export-graph.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/fixed.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/git-hashing/fixed.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/git-hashing/simple.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/nix-shell.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/tarball.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/linux-sandbox.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/build-remote-content-addressed-fixed.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/lang.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/restricted.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/check-refs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/eval.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/compute-levels.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/build-remote-with-mounted-ssh-ng.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/experimental-features.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/dependencies.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/dump-db.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/check.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/user-envs-migration.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/structured-attrs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/post-hook.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/function-trace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/path-from-hash-part.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/config.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/mercurial.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/absolute-attr-paths.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/inputs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/develop.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/flakes.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/prefetch.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/flake-in-submodule.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/search-root.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/show.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/bundle.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/unlocked-override.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/follow-paths.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/check.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/build-paths.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/eval-cache.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/absolute-paths.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/circular.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/flakes/edit.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/pure-eval.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/fetchGitRefs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/build-remote-content-addressed-floating.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/derivation-advanced-attributes.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/build-remote-trustless-should-pass-0.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/plugins.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/impure-env.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/fetchClosure.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/push-to-store.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/sh"
tests/functional/simple.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/gc-runtime.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/derivation-json.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/export.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/nars.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/test-libstoreconsumer.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/add.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/search.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/gc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/optimise-store.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/ca/recursive.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/ca/build-with-garbage-path.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/ca/nix-run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/ca/selfref-gc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/ca/nix-shell.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/ca/post-hook.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/ca/nix-copy.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/ca/derivation-advanced-attributes.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/ca/concurrent-builds.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/ca/gc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/binary-cache.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/build-delete.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/nix-profile.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/secure-drv-outputs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/supplementary-groups.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
tests/functional/characterisation-test-infra.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/k6260bsvzn7n0nsfyjqwn4jndgv063wf-bash-5.2p37/bin/bash"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/l9p7pbcigi86ksmvnhrl2qfjja6nd3yf-nix-2.28.2 --libdir=/nix/store/l9p7pbcigi86ksmvnhrl2qfjja6nd3yf-nix-2.28.2/lib --libexecdir=/nix/store/l9p7pbcigi86ksmvnhrl2qfjja6nd3yf-nix-2.28.2/libexec --bindir=/nix/store/l9p7pbcigi86ksmvnhrl2qfjja6nd3yf-nix-2.28.2/bin --sbindir=/nix/store/l9p7pbcigi86ksmvnhrl2qfjja6nd3yf-nix-2.28.2/sbin --includedir=/nix/store/vlfw71263i099r0miqw25fm5zhfsjlm9-nix-2.28.2-dev/include --mandir=/nix/store/65yjwgkvbsjhqa0vz0hd7sj3hx3wsmpa-nix-2.28.2-man/share/man --infodir=/nix/store/l9p7pbcigi86ksmvnhrl2qfjja6nd3yf-nix-2.28.2/share/info --localedir=/nix/store/l9p7pbcigi86ksmvnhrl2qfjja6nd3yf-nix-2.28.2/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dunit-tests=true -Dbindings=false -Dlibstore:store-dir=/nix/store -Dlibstore:localstatedir=/nix/var -Dlibstore:sysconfdir=/etc -Dlibutil:cpuid=disabled -Dlibstore:seccomp-sandboxing=enabled -Dlibstore:embedded-sandbox-shell=false -Ddoc-gen=true -Dlibstore:sandbox-shell=/nix/store/g7x1a4f7cyxic2s99bkdq2p70wv1n9qy-busybox-1.36.1/bin/busybox
The Meson build system
Version: 1.7.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
WARNING: Project does not target a minimum version but uses feature introduced in '1.1': meson.options file. Use meson_options.txt instead
Project name: nix-dev-shell
Project version: 2.28.2
C++ compiler for the host machine: g++ (gcc 14.2.1 "g++ (GCC) 14.2.1 20250322")
C++ linker for the host machine: g++ ld.bfd 2.44
Host machine cpu family: x86
Host machine cpu: i686

Executing subproject libutil 

libutil| Project name: nix-util
libutil| Project version: 2.28.2
libutil| C++ compiler for the host machine: g++ (gcc 14.2.1 "g++ (GCC) 14.2.1 20250322")
libutil| C++ linker for the host machine: g++ ld.bfd 2.44
libutil| Checking for function "posix_fallocate" : YES
libutil| Found pkg-config: YES (/nix/store/8zplvfpfd4kiq84m4ah7j765xxp4lb13-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
libutil| Found CMake: /nix/store/c42964k31qd0xnj5dg72bd4p005w9i1m-cmake-3.31.6/bin/cmake (3.31.6)
libutil| Run-time dependency libblake3 found: NO (tried cmake)

src/libutil/meson.build:51:9: ERROR: Dependency lookup for libblake3 with method 'pkgconfig' failed: Could not generate cflags for libblake3:
Package tbb was not found in the pkg-config search path.
Perhaps you should add the directory containing `tbb.pc'
to the PKG_CONFIG_PATH environment variable
Package 'tbb', required by 'libblake3', not found


A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
### Additional context

Hydra does not try to build `pkgsi686Linux.nix`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.25, NixOS, 25.05 (Warbler), 25.05.git.d429072d9677`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/mbnyglmcig5bj7nsad0armxbrc89j5sa-nixos-24.11/nixos`

### Notify maintainers

- @lovesegfault
- @Artturin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402257

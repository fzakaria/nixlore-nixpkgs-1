From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `runPhase` subshell and exit status
Date: Mon, 09 Nov 2026 20:58:57 +0000
Message-ID: <363423.r5832626638@nixpkgs.nixlore.dev>
In-Reply-To: <363423@nixpkgs.nixlore.dev>
References: <363423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363423#pullrequestreview-5832626638
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm getting to this pretty late, but in the interim, I got a bit better at bash.

Running the phase in a subshell causes two problems, sadly. One breaks regular builds; the other means the dev-shell use case this PR targets *still* doesn't work.

#### Problem 1: Phases can no longer pass state to later phases

The change made in this PR, `( set -e; eval "${!curPhase:-$curPhase}" )`, runs every phase in a child process, so the following are lost when it finishes:
- variable assignments
- `export` of environment variables
- `cd` to another directory

`genericBuild` calls `runPhase` for every phase, so this affects `nix build`, not only dev shells.

I rebased onto current `staging`, then ran the code below inside `nix develop nixpkgs#hello` with this PR's `runPhase`.
```console
$ runPhase unpackPhase; echo "rc=$? pwd=$PWD sourceRoot=${sourceRoot-<unset>}"
Running phase: unpackPhase
unpacking source archive /nix/store/…-hello-2.12.3.tar.gz
source root is hello-2.12.3
rc=0 pwd=/tmp/nix-shell.8DPm2I/tmp.eFa7izVEzN sourceRoot=<unset>
```
See how `unpackPhase` sets `sourceRoot` inside the subshell, so `runPhase`'s `cd -- "${sourceRoot:-.}"` falls back to `.`, and every later phase runs in the wrong directory. That makes `configurePhase` returned 0 without creating a `Makefile`, and `buildPhase` then fails entirely.

The same thing happens to anything a hook sets up for a later phase.
```console
$ preBuild='export FROM_PREBUILD=1; makeFlags+=(EXTRA=1)'
$ runPhase buildPhase; echo "FROM_PREBUILD=${FROM_PREBUILD-<lost>} makeFlags=${makeFlags[*]-<empty>}"
FROM_PREBUILD=<lost> makeFlags=<empty>
```
This is the `cmakeFlags` problem mentioned in the PR description writ large. Hooks across the tree, including setup hooks, rely on this pattern (`appendToVar`, `prependToVar`, `addToSearchPath`, `export HOME=$TMPDIR`, and `cd build` in configure phases, among others).

Running phases in a subshell also changes what `exit` does. A phase containing `exit 3` now ends **only the subshell**... and the build carries on with the next phase.
```console
$ installPhase='echo leaving; exit 3'
$ runPhase installPhase; echo "shell still alive, rc=$?"
leaving
shell still alive, rc=3
```
In a dev shell, which doesn't use `set -e`, this means the next phase still runs. Semantics are sadly broken.

#### Problem 2: `set -e` inside the subshell has no effect when the call is in a condition

Bash disables `errexit` for any command run as part of an `&&`/`||` list, an `if`/`while` condition, or after `!`, and that includes compound commands and subshells. A `set -e` inside them does nothing until the whole command has finished (for more on this, see `set -e` in bash(1)).

So the examples in the PR description behave like this:
```console
$ buildPhase='echo step1; false; echo step2'
$ runPhase buildPhase && echo "reported success" || echo "reported failure"
Running phase: buildPhase
step1
step2
reported success
```
Only a call outside any condition gets the new behavior:
```console
$ runPhase buildPhase; echo "rc=$?"
Running phase: buildPhase
step1
rc=1
```
The ERR-trap version from #330751 has the same limitation, because bash suppresses the ERR trap in the same situations where it ignores `set -e`.

-----

I don't see a way forward with this approach, sadly. Maybe you have something you can drive towards that doesn't have these issues.

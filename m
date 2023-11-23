From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 23 Nov 2023 02:45:05 +0000
Message-ID: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Description

aka ["eval checks go brrrr"](https://github.com/NixOS/nixpkgs/pull/269403)

Please review the commits individually.  Produced as part of the non-Hydra tooling used to validate

- https://github.com/NixOS/nixpkgs/pull/268097


#### Description of changes

This PR adds `release-attrpaths-superset.nix`, which walks the entire nixpkgs tree and emits a superset of all release attrnames in only 44 seconds on a 3ghz CPU, using less than 5 gbytes of memory.  By comparison, on the same CPU the `nix-env -qaP` hack used by ofborg on every PR submission requires waiting **25 minutes** and peaks at 58 gbytes, even with checkMeta turned off.  Full details below.  This is:

- 33x faster (or 2.9% of the elapsed time)
- 12.5x less memory (or 8.0% of the peak memory usage)

If all you need is the attrnames -- for example to launch a mass rebuild -- then you're done.  If you want to replace the ofborg `outpaths.nix` step, see the follow-up PR:

- https://github.com/NixOS/nixpkgs/pull/269403

#### Validation

To confirm that the `release-attrpaths-superset.nix` really are a superset of the slower method, run

```
nix-build pkgs/test/release/release-attrpaths-superset.nix -A failures
```

#### Additional CT ([Continuous Testing](https://en.wikipedia.org/wiki/Continuous_testing)) check

This PR adds `recurseForRelease=false` where necessary within nixpkgs in order to make this possible -- it screens out infinite recursions and several non-`tryEval`-catchable failures (for example, [passing a mistyped argument to a builtin](https://nixos.org/manual/nix/unstable/language/builtins#builtins-tryEval), which is an uncatchable error) and infinite recursions.

Finding all the places where it was necessary to add this was a lot of tedious work, so to make sure that work is not undone, `lib/tests/release.nix` now verifies that `release-attrpaths-superset.nix` evaluates successfully.

Although it doesn't really fit in `lib/tests`, there isn't anywhere else it can be placed and still be run by ofborg on every commit.  If some other such place materializes in the future I would be happy to relocate it, but since ofborg is out-of-tree this PR should not block on that happening.



#### Fixes

- https://github.com/NixOS/nixpkgs/issues/269357

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269356
base-commit: d384270823d34858e9e42ae26fee3ab48bd951a6

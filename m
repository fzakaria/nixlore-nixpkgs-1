From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hedgedoc (when patched in patchPhase)
Date: Fri, 14 Jun 2024 16:38:46 +0000
Message-ID: <319853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319853
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Override the `prePatch` of hedgedoc, tampering with the source in any way
2. Observe the build fail with a cryptic error

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/0248gl6ndv8r5z6mnwf4d9cijbxks00a-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set cacheFolder to '/nix/store/2z1phs80yh7bxaavhd6003c7g2cz4v8y-hedgedoc-1.9.9-offline-cache'
➤ YN0000: ┌ Resolution step
➤ YN0060: │ HedgeDoc@workspace:. provides sequelize (p91ea1) with version 5.22.5, which doesn't satisfy what connect-session-sequelize requests
➤ YN0000: │ Some peer dependencies are incorrectly met; run yarn explain peer-requirements <hash> for details, where <hash> is the six-letter p-prefixed code
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0000: └ Completed in 0s 339ms
➤ YN0000: ┌ Link step
➤ YN0007: │ bufferutil@npm:4.0.7 must be built because it never has been before or the last one failed
➤ YN0007: │ utf-8-validate@npm:6.0.3 must be built because it never has been before or the last one failed
➤ YN0007: │ sqlite3@npm:5.1.6 [77177] must be built because it never has been before or the last one failed
➤ YN0007: │ core-js@npm:2.6.12 must be built because it never has been before or the last one failed
➤ YN0007: │ esbuild@npm:0.17.19 must be built because it never has been before or the last one failed
➤ YN0009: │ core-js@npm:2.6.12 couldn't be built successfully (exit code 1, logs can be found here: /build/xfs-ca6b2f0e/build.log)
➤ YN0009: │ bufferutil@npm:4.0.7 couldn't be built successfully (exit code 1, logs can be found here: /build/xfs-e0cb7e6e/build.log)
➤ YN0009: │ utf-8-validate@npm:6.0.3 couldn't be built successfully (exit code 1, logs can be found here: /build/xfs-51b4a0dd/build.log)
➤ YN0009: │ sqlite3@npm:5.1.6 [77177] couldn't be built successfully (exit code 1, logs can be found here: /build/xfs-1d407b59/build.log)
➤ YN0000: └ Completed in 10s 267ms
➤ YN0000: Failed with errors in 10s 997ms
➤ YN0000: ┌ Resolution step
➤ YN0060: │ HedgeDoc@workspace:. provides sequelize (p91ea1) with version 5.22.5, which doesn't satisfy what connect-session-sequelize requests
➤ YN0000: │ Some peer dependencies are incorrectly met; run yarn explain peer-requirements <hash> for details, where <hash> is the six-letter p-prefixed code
➤ YN0000: └ Completed in 0s 231ms
➤ YN0000: ┌ Fetch step
➤ YN0000: └ Completed in 0s 321ms
➤ YN0000: ┌ Link step
➤ YN0007: │ sqlite3@npm:5.1.6 [77177] must be built because it never has been before or the last one failed
➤ YN0007: │ core-js@npm:2.6.12 must be built because it never has been before or the last one failed
➤ YN0009: │ core-js@npm:2.6.12 couldn't be built successfully (exit code 1, logs can be found here: /build/xfs-bf17d537/build.log)
➤ YN0009: │ sqlite3@npm:5.1.6 [77177] couldn't be built successfully (exit code 1, logs can be found here: /build/xfs-8271998f/build.log)
➤ YN0000: └ Completed in 0s 542ms
➤ YN0000: Failed with errors in 1s 183ms
```
### Additional context

This was bisected... to a glibc update! ec0b22aff020270725745a3c4fdbdcd98b08976d

Suspicions of the Yarn cache being outdated arose; I tried to rebuild it, but instead was faced with another failure: https://gist.github.com/vikanezrimaya/5cef028e4054aad69e9e66b4b3998bca

I suspect the Yarn cache is stuck on some sort of old state, and rebuilding it is not possible, making the entire package effectively __irreproducible__.

This behavior can be replicated on latest 23.11, 24.05 and also unstable.

### Notify maintainers

cc @SuperSandro2000

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319853

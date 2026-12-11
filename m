From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] renode: add aarch64-darwin support
Date: Fri, 11 Dec 2026 18:17:58 +0000
Message-ID: <600942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600942
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds the from-source `renode` on macOS (aarch64-darwin). Supersedes the macOS part of #494023, which repackaged the prebuilt `.dmg` for `renode-bin`.

## Summary

```diff
 nativeBuildInputs
-  gcc
+  stdenv.cc            # buildDotnetModule is stdenvNoCC; tlib needs a C compiler on every platform

 llvmDisasLib
-  libllvm-disas[-aarch64].so
+  libllvm-disas[-aarch64]${sharedLibrary}   # .dylib on darwin (still installed as .so, like build.sh)

 runtimeDeps, wrapper GIO/LD_LIBRARY_PATH/LOCALE_ARCHIVE
+  Linux only

 postInstall   # the Nix store on darwin is case-insensitive
+  rm renode               # dev launcher pointing at output/bin/Release; would replace the `Renode` apphost
+  merge source lib/ into IronPython's Lib/   # no overlapping names
 postFixup
-  mv bin/Renode bin/renode
+  mv bin/Renode bin/renode.tmp; mv bin/renode.tmp bin/renode

 meta.platforms
+  aarch64-darwin
```

## Evidence

- **Before:** `renode` not available on aarch64-darwin (`meta.platforms` Linux only).
  **After (aarch64-darwin):**
  ```
  $ renode --version
  Renode v1.17.1
    build: 1.17.1+gite91f8232b77f0b73d8f0804da6d2b231be4af046
    runtime: .NET 10.0.15

  $ renode --disable-gui --console -e "include @scripts/single-node/sifive_fe310.resc; start; sleep 3; quit"
  uart0: ***** BOOTING ZEPHYR OS v1.10.0-rc1 *****
  uart0: shell>

  $ renode-test lib/renode/tests/platforms/STM32F4_Discovery.robot
  Suite STM32F4_Discovery.robot finished successfully in 289.1 seconds.
  Tests finished successfully :)
  ```
- **x86_64-linux:** builds; `renode --version` and the FE310 Zephyr boot still work.

Not tested: aarch64-linux, x86_64-darwin (not added to platforms), GUI on macOS.

## Merge Danger

**Door:** two-way

**Blast Radius:** small

Linux output changes: the broken source `renode` dev launcher is no longer installed under `lib/renode/` (`bin/renode` is unaffected), and `gcc` becomes `stdenv.cc` (same derivation on Linux). Rebuilds `renode` on all platforms.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600942
base-commit: 5ac5efa1188a0d16325e7af4b1abd3541b5eb033

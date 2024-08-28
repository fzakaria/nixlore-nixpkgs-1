From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.ghcjs.haskell: entropy package throws error
Date: Wed, 28 Aug 2024 18:33:46 +0000
Message-ID: <337996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337996
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This [commit](https://github.com/NixOS/nixpkgs/pull/335932/commits/0aa968f1b699bcd5e92651f90743b79238987ee3) adds the `entropy` package to the ghcjs package set in this [PR](https://github.com/NixOS/nixpkgs/pull/335932). `entropy` finishes building, but the build log displays:

```
entropy> No uhc found
entropy> Running phase: buildPhase
entropy> testRDRAND-301/testRDRAND.c:6:24: error:
entropy>      error: invalid output constraint '=qm' in asm
entropy>         6 |      : "=r" (therand), "=qm" (err));
entropy>           |                        ^
entropy>   |
entropy> 6 |      : "=r" (therand), "=qm" (err));
entropy>   |                        ^
entropy> 1 error generated.
entropy> `emcc' failed in phase `C Compiler'. (Exit code: 1)
entropy> Result of RDRAND Test: False
entropy> Result of libc getrandom() Test: True
```

What's going on? Well `emscripten` has failed to  compile [this](https://github.com/haskell/entropy/blob/5d0c71ef2b95b2f6314fbb6a24be7bb39dba99bb/Setup.hs#L40) function in `entropy`'s `Setup.hs` file. Why has emscripten failed here? Because emscripten [does not support inline assembly](https://github.com/emscripten-core/emscripten/issues/3118) only portable C/C++. 

What to do? I believe this is an upstream issue. `entropy` needs to be patched to use a JS random number generator since `rdrand` is not portable. That is the correct fix, alternatively, the `checkRDRAND` function could be changed to trivially pass on unsupported targets such as JS and WASM.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337996

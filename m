From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Sat, 12 Oct 2024 07:11:01 +0000
Message-ID: <346043.c2408430327@nixpkgs.nixlore.dev>
In-Reply-To: <346043@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#issuecomment-2408430327
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect t says 25c6fe1dc384173795d50ddbe701f0d87d5049b1 `llvmPackages.clang: backport __ENVIRONMENT_OS_VERSION_MIN_REQUIRED__` broke `clang_14.cc` build on `staging` on `x86_64-linux` as:

```
$ nix build --no-link -f. clang_14.cc
error: builder for '/nix/store/9aklxfj9rsc34418gfmxxpzb4fcmp3dg-clang-14.0.6.drv' failed with exit code 1;
       last 22 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/r02379a3vyg5xglar63yp9fcdzd4cvm1-clang-src-14.0.6
       > source root is clang-src-14.0.6/clang
       > Running phase: patchPhase
       > applying patch /nix/store/34zhl915l308dpa7v2786z3xgbvy6398-purity.patch
       > patching file lib/Driver/ToolChains/Gnu.cpp
       > Hunk #1 succeeded at 476 with fuzz 1 (offset -11 lines).
       > applying patch /nix/store/51pdm529pwf226n1lx9avyv7d4q0nr7d-gnu-install-dirs.patch
       > patching file cmake/modules/AddClang.cmake
       > patching file lib/Headers/CMakeLists.txt
       > patching file tools/libclang/CMakeLists.txt
       > applying patch /nix/store/gxqzh9x4wmiv4jpbvla3z7i26zkkacqd-add-nostdlibinc-flag.patch
       > patching file lib/Driver/Driver.cpp
       > Hunk #1 succeeded at 482 (offset -9 lines).
       > applying patch /nix/store/sgl630y6qizj593as1p6bl6xl2ilggnn-clang-11-15-LLVMgold-path.patch
       > patching file lib/Driver/ToolChains/CommonArgs.cpp
       > Hunk #1 succeeded at 502 (offset 93 lines).
       > applying patch /nix/store/v2n224xy16i8g27xgy5vmgsfzz5ia528-clang-darwin-Use-consistent-version-define-stringifying-logic.patch
       > patching file lib/Basic/Targets/OSTargets.cpp
       > Hunk #1 FAILED at 67.
       > Hunk #2 FAILED at 116.
       > 2 out of 2 hunks FAILED -- saving rejects to file lib/Basic/Targets/OSTargets.cpp.rej
       For full logs, run 'nix log /nix/store/9aklxfj9rsc34418gfmxxpzb4fcmp3dg-clang-14.0.6.drv'.
```

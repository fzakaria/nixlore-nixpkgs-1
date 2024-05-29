From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 29 May 2024 21:25:19 +0000
Message-ID: <311836.c2138289435@nixpkgs.nixlore.dev>
In-Reply-To: <311836@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#issuecomment-2138289435
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry but this seems to break `clang-18.1.6` on linux:

```
❯ nix log /nix/store/synw5z7kjmp7gmg4knh4ikaffprbzr3m-clang-18.1.6.drv^\*
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/pkdznhza3cbgdixj2czjw6qi3v8wfpir-clang-src-18.1.6
source root is clang-src-18.1.6/clang
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/4qh1l55wx654v0ls51dg1wdi5xy93w9b-purity.patch
patching file lib/Driver/ToolChains/Gnu.cpp
applying patch /nix/store/fk8qk07cl9m7wkjb0xc0hphbh3vrxfqh-gnu-install-dirs.patch
patching file cmake/modules/AddClang.cmake
patching file lib/Headers/CMakeLists.txt
Hunk #1 succeeded at 498 (offset 25 lines).
patching file tools/libclang/CMakeLists.txt
Hunk #1 succeeded at 246 (offset 12 lines).
patching file tools/scan-build-py/CMakeLists.txt
applying patch /nix/store/gxqzh9x4wmiv4jpbvla3z7i26zkkacqd-add-nostdlibinc-flag.patch
patching file lib/Driver/Driver.cpp
Hunk #1 succeeded at 499 (offset 8 lines).
applying patch /nix/store/ycw68pzfjx00fm99rqlvfnn7hssnzakc-48c1364200b5649dda2f9ccbe382b0bd908b99de.patch
patching file lib/Driver/ToolChains/OpenBSD.cpp
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file lib/Driver/ToolChains/OpenBSD.cpp.rej
```

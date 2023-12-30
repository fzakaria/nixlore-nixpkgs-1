From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp
Date: Sat, 30 Dec 2023 07:20:21 +0000
Message-ID: <272569.c1872472607@nixpkgs.nixlore.dev>
In-Reply-To: <272569@nixpkgs.nixlore.dev>
References: <272569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272569#issuecomment-1872472607
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to adapt https://github.com/ggerganov/llama.cpp/blob/master/.devops/nix/package.nix, but I get the following build error:

```
[61/101] Linking C executable bin/test-c
FAILED: bin/test-c
: && /nix/store/36cm1ws5sikci8wl4swyfgbk1vr2ydyg-gcc-wrapper-11.4.0/bin/gcc -O3 -DNDEBUG  tests/CMakeFiles/test-c.dir/test-c.c>
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: warning: libcuda.so.1, needed by libllama.so, not found (try>
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: libllama.so: undefined reference to `cuMemCreate'
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: libllama.so: undefined reference to `cuMemAddressReserve'
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: libllama.so: undefined reference to `cuMemSetAccess'
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: libllama.so: undefined reference to `cuDeviceGet'
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: libllama.so: undefined reference to `cuGetErrorString'
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: libllama.so: undefined reference to `cuDeviceGetAttribute'
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: libllama.so: undefined reference to `cuMemMap'
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: libllama.so: undefined reference to `cuMemRelease'
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: libllama.so: undefined reference to `cuMemGetAllocationGranu>
collect2: error: ld returned 1 exit status
```

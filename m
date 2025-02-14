From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCC OpenMP miscompilation that seems to happen only with nixpkgs's g++
Date: Fri, 14 Feb 2025 03:49:36 +0000
Message-ID: <381941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381941
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an apparent GCC codegen bug when OpenMP is active. It seems to happen only with nixpkgs's g++ `12.3.0` compiler, but not with Ubuntu 24.05's `g++-12 (Ubuntu 12.3.0-17ubuntu1) 12.3.0`.

**That is problematic, because it means nixpkgs's GCC may be generally bugged!**

I made a minimal, pinned repro:

* https://github.com/nh2/gcc-openmp-loop-bug-repro-2025 (commit `e2c2f85e` as I file this bug)


## Help needed

* In order to take this upstream to GCC, it would be great to reproduce this bug with a g++ 12.3.0 **on some other Linux distro**.
* Could somebody **analyse the assembly** to see what exactly goes wrong? It might give a hint. (I already have some guesses in the `README`).
* Does nixpkgs patch its GCC, OpenMP, or glibc in some way that might cause this problem, or meddle with some default flags?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381941

From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix building with llvm
Date: Thu, 25 Jul 2024 20:46:44 +0000
Message-ID: <329995.c2251367237@nixpkgs.nixlore.dev>
In-Reply-To: <329995@nixpkgs.nixlore.dev>
References: <329995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329995#issuecomment-2251367237
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New issue found with x86_64, works on aarch64 though:
```
valgrind-x86_64-unknown-linux-gnu-3.23.0> x86_64-unknown-linux-gnu-ld: error: relocation R_X86_64_64 cannot be used against local symbol; recompile with -fPIC
valgrind-x86_64-unknown-linux-gnu-3.23.0> >>> defined in int3-amd64.o
valgrind-x86_64-unknown-linux-gnu-3.23.0> >>> referenced by int3-amd64.c:34 (/build/valgrind-3.23.0/memcheck/tests/amd64-linux/int3-amd64.c:34)
valgrind-x86_64-unknown-linux-gnu-3.23.0> >>>               int3-amd64.o:(main)
valgrind-x86_64-unknown-linux-gnu-3.23.0> clang: error: linker command failed with exit code 1 (use -v to see invocation
```

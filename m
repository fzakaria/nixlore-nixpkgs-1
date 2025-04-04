From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix reproducibility issues
Date: Fri, 04 Apr 2025 09:58:36 +0000
Message-ID: <393724.c2778158960@nixpkgs.nixlore.dev>
In-Reply-To: <393724@nixpkgs.nixlore.dev>
References: <393724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393724#issuecomment-2778158960
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this broke cross-compilation (to riscv64 at least):
```
% nix-build . -A pkgsCross.riscv64.jemalloc
this derivation will be built:
  /nix/store/bja0s88fhjcync8i64h963h6ipr78pnv-jemalloc-riscv64-unknown-linux-gnu-5.3.0.drv
cannot build on 'ssh://localhost': error: cannot connect to 'localhost': error: unable to execute 'bash': No such file or directory
building '/nix/store/bja0s88fhjcync8i64h963h6ipr78pnv-jemalloc-riscv64-unknown-linux-gnu-5.3.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/dzgj09lz92hzwiljwklalnb4yclyj304-source
source root is source
Running phase: patchPhase
applying patch /nix/store/hxr7c8rsi7kibcrafaw5x1dhii2gad00-d00ecee6a8dfa90afcb1bbc0858985c17bef6559.patch
patching file Makefile.in
applying patch /nix/store/14c9bph8llf451qlm4g848s4m171b72p-4422f88d17404944a312825a1aec96cd9dc6c165.patch
patching file Makefile.in
Hunk #1 succeeded at 515 (offset -7 lines).
applying patch /nix/store/z10nkfvwm0608ppi90ww8bhykkrlf5bn-o3-to-o2.patch
patching file configure.ac
Hunk #1 succeeded at 1227 (offset -145 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
Running phase: configurePhase
autoconf
./configure --enable-autogen
checking for xsltproc... false
checking for gcc... riscv64-unknown-linux-gnu-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... configure: error: in '/build/source':
configure: error: cannot run C compiled programs.
If you meant to cross compile, use '--host'.
See 'config.log' for more details
Error 0 in ./configure
```
Reverting d45431efa78eefb1a3bee986386e9dbf0c5f6fc2 and d895f1b957b69e21dfaa89c6e16d7d4036c6ca43 fixes the issue

From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix building with llvm
Date: Fri, 02 Aug 2024 18:59:58 +0000
Message-ID: <329995.c2265969514@nixpkgs.nixlore.dev>
In-Reply-To: <329995@nixpkgs.nixlore.dev>
References: <329995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329995#issuecomment-2265969514
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now valgrind is failing because of this:
```
done
aarch64-unknown-linux-gnu-clang -m64 -O2 -g -Wall -Wmissing-prototypes -Wshadow -Wpointer-arith -Wstrict-prototypes -Wmissing-declarations -Wcast-align -Wcast-qual -Wwrite-strings -Wempty-body -Wformat -Wformat-security -Wignored-qualifiers -Wenum-conversion -finline-functions -fno-stack-protector -fno-strict-aliasing -fno-builtin -Wno-cast-align -Wno-self-assign -Wno-tautological-compare  -O -g -fno-omit-frame-pointer -fno-strict-aliasing -fpic -fno-builtin  -O2  -nodefaultlibs -shared -Wl,-z,interpose,-z,initfirst  -m64 -Wl,--whole-archive ../coregrind/libreplacemalloc_toolpreload-arm64-linux.a -Wl,--no-whole-archive  -o vgpreload_memcheck-arm64-linux.so vgpreload_memcheck_arm64_linux_so-mc_replace_strmem.o  
../coregrind/link_tool_exe_linux 0x58000000 aarch64-unknown-linux-gnu-clang     -o memcheck-arm64-linux  -m64 -O2 -g -Wall -Wmissing-prototypes -Wshadow -Wpointer-arith -Wstrict-prototypes -Wmissing-declarations -Wcast-align -Wcast-qual -Wwrite-strings -Wempty-body -Wformat -Wformat-security -Wignored-qualifiers -Wenum-conversion -finline-functions -fno-stack-protector -fno-strict-aliasing -fno-builtin -Wno-cast-align -Wno-self-assign -Wno-tautological-compare  -O2 -static -nodefaultlibs -nostartfiles -u _start  -m64 memcheck_arm64_linux-mc_leakcheck.o memcheck_arm64_linux-mc_malloc_wrappers.o memcheck_arm64_linux-mc_main.o memcheck_arm64_linux-mc_main_asm.o memcheck_arm64_linux-mc_translate.o memcheck_arm64_linux-mc_machine.o memcheck_arm64_linux-mc_errors.o ../coregrind/libcoregrind-arm64-linux.a ../VEX/libvex-arm64-linux.a -lgcc  ../coregrind/libgcc-sup-arm64-linux.a 
aarch64-unknown-linux-gnu-ld: error: undefined symbol: getauxval
>>> referenced by aarch64.c.o:(init_have_lse_atomics) in archive /nix/store/lfypx41m7m76fxmcazy4fvh9d6pqja48-compiler-rt-libc-aarch64-unknown-linux-gnu-18.1.8/lib/libgcc.a
>>> referenced by aarch64.c.o:(__init_cpu_features) in archive /nix/store/lfypx41m7m76fxmcazy4fvh9d6pqja48-compiler-rt-libc-aarch64-unknown-linux-gnu-18.1.8/lib/libgcc.a
>>> referenced by aarch64.c.o:(__init_cpu_features) in archive /nix/store/lfypx41m7m76fxmcazy4fvh9d6pqja48-compiler-rt-libc-aarch64-unknown-linux-gnu-18.1.8/lib/libgcc.a
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:1155: memcheck-arm64-linux] Error 1
```

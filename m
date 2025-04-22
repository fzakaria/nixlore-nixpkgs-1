From: "pcc" <pcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: stop passing --with-ld when cross compiling
Date: Tue, 22 Apr 2025 20:06:24 +0000
Message-ID: <400734.c2822360333@nixpkgs.nixlore.dev>
In-Reply-To: <400734@nixpkgs.nixlore.dev>
References: <400734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400734#issuecomment-2822360333
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes some build failures in rustc and python, will need to be fixed
```
       > error: linking with `/nix/store/5h9kdgskija8ywh9ns4ppsiw03nn0i37-riscv64-unknown-linux-gnu-gcc-wrapper-14.2.1.20250322/
bin/riscv64-unknown-linux-gnu-cc` failed: exit status: 1
       >   |
       >   = note:  "/nix/store/5h9kdgskija8ywh9ns4ppsiw03nn0i37-riscv64-unknown-linux-gnu-gcc-wrapper-14.2.1.20250322/bin/riscv
64-unknown-linux-gnu-cc" "-Wl,--version-script=/build/rustclcU4f4/list" "-Wl,--no-undefined-version" "/build/rustclcU4f4/symbols
.o" "<10 object files omitted>" "<sysroot>-std/riscv64gc-unknown-linux-gnu/release/deps/std-3b8173506a178add.c6pay6bdgmx5087mbyx
zkpnwd.rcgu.rmeta" "<1 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/rustc-1.86.0-src/build/aarch64-unknown-li
nux-gnu/stage1-std/riscv64gc-unknown-linux-gnu/release/deps/{libpanic_unwind-42e6d64f97121b91.rlib,libobject-8412a257614bdb77.rl
ib,libmemchr-8e0172225714eb43.rlib,libaddr2line-f185b2f1c49634c0.rlib,libgimli-c106403c3924c239.rlib,librustc_demangle-018dff3c6
59a372a.rlib,libstd_detect-c3cc750216d4df5a.rlib,libhashbrown-fcf29ec5b3d68b69.rlib,librustc_std_workspace_alloc-c25db315821fd41
3.rlib,libminiz_oxide-137b08f6932b52be.rlib,libadler2-e5352d63b9c66083.rlib,libunwind-7ab4b70283c65038.rlib,libcfg_if-b44f20e73e
0b9504.rlib,liblibc-85e8ec90b6379391.rlib,liballoc-0eb8e08e12474821.rlib,librustc_std_workspace_core-3ef30d61741dc754.rlib,libco
re-dd4c083535af2fd2.rlib,libcompiler_builtins-ea6041baa08380d4.rlib}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread"
 "-lm" "-ldl" "-lc" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>-std/riscv64gc-unknown-linux-gnu/release/build/comp
iler_builtins-5ee7c4f4b2317ff2/out" "-L" "<sysroot>/lib/rustlib/riscv64gc-unknown-linux-gnu/lib" "-o" "<sysroot>-std/riscv64gc-u
nknown-linux-gnu/release/deps/libstd-3b8173506a178add.so" "-shared" "-Wl,-soname=libstd-3b8173506a178add.so" "-Wl,-z,relro,-z,no
w" "-Wl,-O1" "-nodefaultlibs" "-Wl,-z,origin" "-Wl,-rpath,$ORIGIN/../lib"
       >   = note: some arguments are omitted. use `--verbose` to show all linker arguments
       >   = note: collect2: fatal error: cannot find 'ld'
       >           compilation terminated.
```
and
```
error: builder for '/nix/store/dv8fqzfm6y36sw8ii1liaqpg68nkhj8v-python3-riscv64-unknown-linux-gnu-3.12.9-env.drv' failed with ex
it code 1;
       last 3 log lines:
       > created 241 symlinks in user environment
       > collect2: fatal error: cannot find 'ld'
       > compilation terminated.
```

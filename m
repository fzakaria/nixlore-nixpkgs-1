From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: fix `sixel` feature support
Date: Thu, 22 May 2025 18:06:38 +0000
Message-ID: <409823.c2902117432@nixpkgs.nixlore.dev>
In-Reply-To: <409823@nixpkgs.nixlore.dev>
References: <409823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409823#issuecomment-2902117432
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on `x86_64-darwin` with:
```
error: linking with `/nix/store/cm1kj0v0xpsql7fww3hv7f3z930k2fnw-clang-wrapper-19.1.7/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/cm1kj0v0xpsql7fww3hv7f3z930k2fnw-clang-wrapper-19.1.7/bin/cc" "/private/tmp/nix-build-presenterm-0.14.0.drv-0/rustcrcYudH/symbols.o" "<4 object files omitted>" "<sysroot>/lib/rustlib/x86_64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,libcfg_if-*,liblibc-*,liballoc-*,librustc_std_workspace_core-*,libcore-*,libcompiler_builtins-*}.rlib" "-lSystem" "-lc" "-lm" "-arch" "x86_64" "-mmacosx-version-min=11.3.0" "-o" "/private/tmp/nix-build-presenterm-0.14.0.drv-0/source/target/release/build/libc-a87fd84e2b5eab44/build_script_build-a87fd84e2b5eab44" "-Wl,-dead_strip" "-nodefaultlibs"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/h3l7ssjfkka49ranmi023xbsb24x2s1s-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 273: 47612 Segmentation fault: 11  /nix/store/ynr834xys8hi30qp4phbahg8c5ddkkfz-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
          clang: error: linker command failed with exit code 139 (use -v to see invocation)

```

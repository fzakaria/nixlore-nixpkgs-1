From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecc-rs: use `set` instead of `prefix` in wrapper
Date: Mon, 10 Mar 2025 19:35:14 +0000
Message-ID: <388749.c2711631106@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749#issuecomment-2711631106
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but if I remove the `-i` flag, the issue in #388518 arises again
>
> the `clang-wrapped` reads the `NIX_HARDENING_ENABLE` env var (`env -u NIX_HARDENING_ENABLE ./result/bin/ecc-rs a.bpf.c` works fine). It either should be unset by the `wrapProgram` or the `clang-unwrapped` should be used instead.

Using unwrapped clang will cause it cannot found linux bpf headers.
```
> ./result/bin/ecc-rs ./a.c -v
DEBUG [ecc_rs::bpf_compiler] Compiling..
INFO [ecc_rs::bpf_compiler] Compiling bpf object...
DEBUG [ecc_rs::bpf_compiler] Compiling bpf object: output: "./a.bpf.o", source: "./a.c"
DEBUG [ecc_rs::config] $ clang -v -E - </dev/null 2>&1 | sed -n '/<...> search starts here:/,/End of search list./{ s| \(/.*\)|-idirafter \1|p }'
     
DEBUG [ecc_rs::config] 
DEBUG [ecc_rs::bpf_compiler] Sys include: []
DEBUG [ecc_rs::helper] Target architecture: x86
DEBUG [ecc_rs::helper] Target architecture: x86
INFO [ecc_rs::bpf_compiler] $ "clang" CommandArgs { inner: ["-g", "-O2", "-target", "bpf", "-Wno-unknown-attributes", "-D__TARGET_ARCH_x86", "-I/tmp/.tmpBPGfQN/include", "-I/tmp/.tmpBPGfQN/include/vmlinux/x86", "-I/home/riro/Src/nixpkgs/pkgs/by-name/ec/ecc", "-c", "./a.c", "-o", "./a.bpf.o"] }
INFO [ecc_rs::bpf_compiler] 
ERROR [ecc_rs::bpf_compiler] ./a.c:3:10: fatal error: 'linux/bpf.h' file not found
    3 | #include <linux/bpf.h>
      |          ^~~~~~~~~~~~~
1 error generated.

Error: Failed to compile

Caused by:
    Failed to run clang(exit code = Some(1))
```
I'll try disabling specific hardening that you could test if it works, thanks

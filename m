From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.kexec-tools
Date: Fri, 07 Jun 2024 06:44:11 +0000
Message-ID: <317526.c2154196063@nixpkgs.nixlore.dev>
In-Reply-To: <317526@nixpkgs.nixlore.dev>
References: <317526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317526#issuecomment-2154196063
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to use `--keep-failed` and run the failed command with `-v`:
```
clang version 17.0.6
Target: aarch64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/0krr0hxfrh9fzl5c9w1lvy22p6fa1xw7-clang-17.0.6/bin
 "/nix/store/g7p2kxa3909bzj2vnbpzszyz2qhr1hg0-aarch64-unknown-linux-gnu-clang-wrapper-17.0.6/bin/aarch64-unknown-linux-gnu-ld" -EL --hash-style=gnu --eh-frame-hdr -m aarch64linux -o purgatory/purgatory.ro.sym -L/nix/store/rc85r09xkl92pga3cq5fgm2nr76llfg4-libcxx-aarch64-unknown-linux-gnu-17.0.6/lib -L/nix/store/2aqakjqjfj5kw644kkmyf3l30hk0x0rf-libunwind-aarch64-unknown-linux-gnu-17.0.6/lib -L/nix/store/dxwzgmb67wslibsidbhr77vf60n5mfpf-zlib-aarch64-unknown-linux-gnu-1.3.1/lib -L/nix/store/v0rr57xna17a8vn6fwsfz0c20n62cydy-glibc-aarch64-unknown-linux-gnu-2.39-52/lib -L/nix/store/ry9ak1v7al43mscn3l7p54v8r5yfj9xa-clang-17.0.6-lib/aarch64-unknown-linux-gnu/lib -L/nix/store/2aqakjqjfj5kw644kkmyf3l30hk0x0rf-libunwind-aarch64-unknown-linux-gnu-17.0.6/lib -dynamic-linker=/nix/store/v0rr57xna17a8vn6fwsfz0c20n62cydy-glibc-aarch64-unknown-linux-gnu-2.39-52/lib/ld-linux-aarch64.so.1 --no-undefined -e purgatory_start -r -Map=purgatory/purgatory.map purgatory/purgatory.o purgatory/printf.o purgatory/string.o purgatory/arch/arm64/entry.o purgatory/arch/arm64/purgatory-arm64.o purgatory/sha256.o -lunwind -rpath /nix/store/j4n12jw7dkpmxm0v75pzxi0iiqy9z4di-kexec-tools-aarch64-unknown-linux-gnu-2.0.28/lib
 ```

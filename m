From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd 18 is missing an include directory that is supposed to be installed
Date: Sun, 03 Nov 2024 18:13:06 +0000
Message-ID: <351962.c2453516795@nixpkgs.nixlore.dev>
In-Reply-To: <351962@nixpkgs.nixlore.dev>
References: <351962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351962#issuecomment-2453516795
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you removed @clang@/resource-root/include, then clangd would have no way about knowing about the directory which contains the necessary includes.

This is understandable, so maybe we should start with the other bug I linked, the reason why I had to remove the paths.

> Your bug as it stands leaves it not very clear what the underlying problem is. Please include exact details on what you are running, reproduction steps, and what errors you see.

I described that in the clangd bug I linked in the first post, copy-pasting here (but the bug contains additional information in the discussion, so I recommend reading it):

clangd 17 extracts the following include paths:
```
$ clangd --log=verbose --query-driver="/nix/store/*/bin/arm-none-eabi-*" --check=main.c 2>&1 | head -n27
I[22:37:53.007] clangd version 17.0.6
I[22:37:53.007] Features: linux
I[22:37:53.007] PID: 2376768
I[22:37:53.007] Working directory: /home/lu/dev/refloat/src
I[22:37:53.007] argv[0]: /nix/store/s834q3rdkn7zrfp9rh3b6cm8nb4mhs21-clang-tools-17.0.6/bin/clangd
I[22:37:53.007] argv[1]: --log=verbose
I[22:37:53.007] argv[2]: --query-driver=/nix/store/*/bin/arm-none-eabi-*
I[22:37:53.007] argv[3]: --check=main.c
V[22:37:53.007] User config file is /home/lu/.config/clangd/config.yaml
I[22:37:53.007] Entering check mode (no LSP server)
I[22:37:53.007] Testing on source file /home/lu/dev/refloat/src/main.c
V[22:37:53.007] config note at /home/lu/dev/.clangd:1:0: Parsing config fragment
V[22:37:53.007] config note at /home/lu/dev/.clangd:1:0: Parsed 1 fragments from file
V[22:37:53.007] Config fragment: compiling /home/lu/dev/.clangd:1 -> 0x00000000347DB980 (trusted=false)
V[22:37:53.007] config note at /home/lu/dev/refloat/.clangd:1:0: Parsing config fragment
V[22:37:53.007] config note at /home/lu/dev/refloat/.clangd:1:0: Parsed 1 fragments from file
V[22:37:53.007] Config fragment: compiling /home/lu/dev/refloat/.clangd:1 -> 0x00000000347DABB0 (trusted=false)
I[22:37:53.007] Loading compilation database...
I[22:37:53.008] Loaded compilation database from /home/lu/dev/refloat/compile_commands.json
V[22:37:53.008] Broadcasting compilation database from /home/lu/dev/refloat
V[22:37:53.016] System include extraction: target extracted: "arm-none-eabi"
V[22:37:53.016] System include extraction: adding  /nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/include
V[22:37:53.016] System include extraction: adding  /nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/include-fixed
V[22:37:53.016] System include extraction: adding  /nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/../../../../arm-none-eabi/include
I[22:37:53.016] System includes extractor: successfully executed /nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/arm-none-eabi-gcc
        got includes: "/nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/include, /nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/include-fixed, /nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/../../../../arm-none-eabi/include"
        got target: "arm-none-eabi"
```
clangd 18 output:
```
$ clangd --log=verbose --query-driver="/nix/store/*/bin/arm-none-eabi-*" --check=main.c 2>&1 | head -n29
I[22:37:00.933] clangd version 18.1.8
I[22:37:00.933] Features: linux
I[22:37:00.933] PID: 2370322
I[22:37:00.934] Working directory: /home/lu/dev/refloat/src
I[22:37:00.934] argv[0]: /nix/store/58rcyvc7j0b6cgbkdzd1p67qfhlbzrfc-clang-tools-18.1.8/bin/clangd
I[22:37:00.934] argv[1]: --log=verbose
I[22:37:00.934] argv[2]: --query-driver=/nix/store/*/bin/arm-none-eabi-*
I[22:37:00.934] argv[3]: --check=main.c
V[22:37:00.934] User config file is /home/lu/.config/clangd/config.yaml
I[22:37:00.934] Entering check mode (no LSP server)
I[22:37:00.934] Testing on source file /home/lu/dev/refloat/src/main.c
V[22:37:00.934] config note at /home/lu/dev/.clangd:1:0: Parsing config fragment
V[22:37:00.934] config note at /home/lu/dev/.clangd:1:0: Parsed 1 fragments from file
V[22:37:00.934] Config fragment: compiling /home/lu/dev/.clangd:1 -> 0x000000000DE68B80 (trusted=false)
V[22:37:00.934] config note at /home/lu/dev/refloat/.clangd:1:0: Parsing config fragment
V[22:37:00.934] config note at /home/lu/dev/refloat/.clangd:1:0: Parsed 1 fragments from file
V[22:37:00.934] Config fragment: compiling /home/lu/dev/refloat/.clangd:1 -> 0x000000000DE67DB0 (trusted=false)
V[22:37:00.934] Config fragment: compiling <unknown>:0 -> 0x000000000DE67E50 (trusted=false)
I[22:37:00.934] Loading compilation database...
I[22:37:00.935] Loaded compilation database from /home/lu/dev/refloat/compile_commands.json
V[22:37:00.935] Broadcasting compilation database from /home/lu/dev/refloat
V[22:37:00.943] System include extraction: target extracted: "arm-none-eabi"
V[22:37:00.943] System include extraction: adding  /nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/include
V[22:37:00.943] System include extraction: adding  /nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/include-fixed
V[22:37:00.943] System include extraction: adding  /nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/../../../../arm-none-eabi/include
V[22:37:00.945] System includes extractor: builtin headers /nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/include excluded
I[22:37:00.945] System includes extractor: successfully executed /nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/arm-none-eabi-gcc
        got includes: "/nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/include-fixed, /nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/../../../../arm-none-eabi/include"
        got target: "arm-none-eabi"
```
Note the include path `/nix/store/9z0l7wpqx3fqybmyp9gjvihw756dg5fi-gcc-arm-embedded-13.2.rel1/bin/../lib/gcc/arm-none-eabi/13.2.1/include` is stated as excluded by `clangd` 18. But I am missing the include path, I get errors when it's excluded (`stdbool.h` in particular is missing).
[end of copy-paste]

Now it's obvious `clangd` excludes the path because it tries to replace it with its own path, `/nix/store/maa8li4ybxv6hb2k23n4akqdk609fh1r-clang-18.1.8/lib/clang/18/include`. But that path doesn't exist. Again, might be because I stripped the wrapper, which is what https://github.com/NixOS/nixpkgs/issues/348791 is about.

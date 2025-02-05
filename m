From: "dko1905" <dko1905@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-xtensa-lx106-embedded-8: init
Date: Wed, 05 Feb 2025 14:01:17 +0000
Message-ID: <375185.c2636934844@nixpkgs.nixlore.dev>
In-Reply-To: <375185@nixpkgs.nixlore.dev>
References: <375185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375185#issuecomment-2636934844
X-GitHub-Login: dko1905
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very sorry for the late reply.

I built your compiler chain package without error but I have linking errors when using it in a project.

1. Your package renames the compiler from `xtensa-lx106-elf-gcc` to `xtensa-lx106-none-elf-gcc`, which breaks hardcoded makefiles. This i fixed by adding symlinks between the two names.
2. Big/Little endian errors:
```
/nix/store/sqqhzzqqbyalak00m19jifynw3n7qrgf-xtensa-lx106-none-elf-binutils-2.43.1/bin/xtensa-lx106-none-elf-ld: /home/daniel/dev/dko1905/small-projects/esp8266-rs-01/target/xtensa-esp8266-none-elf/debug/deps/libcompiler_builtins-d44f36104dce244e.rlib(compiler_builtins-d44f36104dce244e.compiler_builtins.4d493ad48b2e691c-cgu.00.rcgu.o):
 compiled for a little endian system and target is big endian
/nix/store/sqqhzzqqbyalak00m19jifynw3n7qrgf-xtensa-lx106-none-elf-binutils-2.43.1/bin/xtensa-lx106-none-elf-ld:
 failed to merge target specific data of file /home/daniel/dev/dko1905/small-projects/esp8266-rs-01/target/xtensa-esp8266-none-elf/debug/deps/libcompiler_builtins-d44f36104dce244e.rlib(compiler_builtins-d44f36104dce244e.compiler_builtins.4d493ad48b2e691c-cgu.00.rcgu.o)
/nix/store/sqqhzzqqbyalak00m19jifynw3n7qrgf-xtensa-lx106-none-elf-binutils-2.43.1/bin/xtensa-lx106-none-elf-ld:
 cross-endian linking for /tmp/rustcYQcp86/symbols.o not supported
```

I noticed, you have a `xtensale` in `parse.nix`, but I don't know how to use it.

From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 21 Apr 2024 07:26:09 +0000
Message-ID: <294504.c2067939088@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2067939088
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I re-organized the `--gc-sections` argument in a fixup commit - can you try again?

This is weird:
```
$ nix build -f . libpq -L --keep-failed

...
configure:4006: checking for C compiler version
configure:4015: clang --version >&5
clang version 16.0.6
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/3yc3bkckj1yhjb1ippfdisl7bk0ml226-clang-16.0.6/bin
configure:4026: $? = 0
configure:4015: clang -v >&5
clang version 16.0.6
Target: aarch64-apple-darwin23.4.0
Thread model: posix
InstalledDir: /nix/store/3yc3bkckj1yhjb1ippfdisl7bk0ml226-clang-16.0.6/bin
configure:4026: $? = 0
configure:4015: clang -V >&5
clang-16: error: unsupported option '-V -U_FORTIFY_SOURCE'
clang-16: error: no input files
configure:4026: $? = 1
configure:4015: clang -qversion >&5
clang-16: error: unknown argument '-qversion'; did you mean '--version'?
clang-16: error: no input files
configure:4026: $? = 1
configure:4046: checking whether the C compiler works
configure:4068: clang -fdata-sections -ffunction-sections -flto   conftest.c  >&5
ld: warning: ignoring file /private/tmp/nix-build-postgresql-16.2.drv-1/conftest-351a8e.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x8C 0x08 0x00 0x00 )
Undefined symbols for architecture arm64:
  "_main", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
configure:4072: $? = 1
configure:4110: result: no
```

~~Changing `CFLAGS` to `NIX_CFLAGS` makes it build at least, but it fails due to a cyclic dependency between `lib` and `dev`. Reverting the change to `--gc-sections` doesn't make a difference either.~~

Nevermind, it should be `NIX_CFLAGS_COMPILE`. It fails the same way.

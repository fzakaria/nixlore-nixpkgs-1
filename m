From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box64: 0.2.8 -> 0.3.0
Date: Tue, 16 Jul 2024 15:34:59 +0000
Message-ID: <326034.c2231248825@nixpkgs.nixlore.dev>
In-Reply-To: <326034@nixpkgs.nixlore.dev>
References: <326034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326034#issuecomment-2231248825
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old vs new output on `rkboot`:
```
Running phase: buildPhase                                                               Running phase: buildPhase
Dynarec for ARM64, with extension: ASIMD AES CRC32 PMULL SHA1 SHA2sh: lscpu: not foun   Dynarec for ARM64, with extension: ASIMD AES CRC32 PMULL SHA1 SHA2sh: lscpu: not foun
sh: lscpu: not found                                                                    sh: lscpu: not found
 PageSize:4096 Running on Unknown CPU with 6 Cores                                       PageSize:4096 Running on Unknown CPU with 6 Cores
Will use Hardware counter measured at 24.0 MHz emulating 3.0 GHz                        Will use Hardware counter measured at 24.0 MHz emulating 3.0 GHz
Params database has 14 entries                                                          Params database has 14 entries
Box64 with Dynarec v0.2.8 nogit built on Jan  1 1980 00:00:00                         | Box64 with Dynarec v0.3.0 nogit built on Jan  1 1980 00:00:00
BOX64: Detected 48bits at least of address space                                        BOX64: Detected 48bits at least of address space
Counted 80 Env var                                                                      Counted 80 Env var
BOX64 LIB PATH: ./:lib/:lib64/:x86_64/:bin64/:libs64/                                   BOX64 LIB PATH: ./:lib/:lib64/:x86_64/:bin64/:libs64/
BOX64 BIN PATH: ./:bin/:/nix/store/5rfs2mv7aw8yfg0l013lzz2q7zc4ycsf-patchelf-0.15.0/b   BOX64 BIN PATH: ./:bin/:/nix/store/5rfs2mv7aw8yfg0l013lzz2q7zc4ycsf-patchelf-0.15.0/b
Looking for ./tools/boot_merger                                                         Looking for ./tools/boot_merger
argv[1]="./RKBOOT/PX30MINIALL.ini"                                                      argv[1]="./RKBOOT/PX30MINIALL.ini"
Rename process to "boot_merger"                                                         Rename process to "boot_merger"
Redirecting overridden malloc from symtab function for /build/source/tools/boot_merge   Redirecting overridden malloc from symtab function for /build/source/tools/boot_merge
sh: lscpu: not found                                                                    sh: lscpu: not found
warning, call to unsupported arch_prctl(0x3001, 0xfffff79fe860)                       | warning, call to unsupported arch_prctl(0x3001, 0xfffff79fe850)
********boot_merger ver 1.34********                                                    ********boot_merger ver 1.34********
Info:Pack loader ok.                                                                  | NAME
                                                                                      >         boot_merger - Generating loader tool
                                                                                      > SYNOPSIS
                                                                                      >         boot_merger pack [...]
                                                                                      >         boot_merger unpack [...]
                                                                                      >         boot_merger idb [...]
                                                                                      > DESCRIPTION
                                                                                      >         This tool can support to pack and unpack format of rk loader
                                                                                      >         you can input boot_merger pack to get more help of pack
                                                                                      >         you can input boot_merger unpack to get more help of unpack
                                                                                      >         you can input boot_merger idb to get more help of idb
```

Looks like it somehow doesn't see the argv anymore? Would like to bisect this for an upstream report. Will also test on a graphical application later today.

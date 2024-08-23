From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic: 0.7.0-unstable-2024-08-10 -> 0.8.0
Date: Fri, 23 Aug 2024 22:10:57 +0000
Message-ID: <336799.c2307871764@nixpkgs.nixlore.dev>
In-Reply-To: <336799@nixpkgs.nixlore.dev>
References: <336799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336799#issuecomment-2307871764
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error:

```
rustic> Executing cargoBuildHook
rustic> ++ env CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu HOST_CC=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc HOST_CXX=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ cargo build -j 4 --target x86_64-unknown-linux-gnu --offline --profile release --no-default-features --features=tui,webdav
rustic> warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
rustic> note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
rustic> warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
rustic> note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
rustic> error: failed to acquire package cache lock
rustic> 
rustic> Caused by:
rustic>   failed to open: /proc/homeless-shelter/.cargo/.package-cache
rustic> 
rustic> Caused by:
rustic>   failed to create directory `/proc/homeless-shelter/.cargo`
rustic> 
rustic> Caused by:
rustic>   No such file or directory (os error 2)
```

This is true on `x86_64-linux` as well as `aarch64-linux` (binfmt emulation).

With the given snippet from my previous comment, rust will update the lockfiles self reference in the local cache and happily proceed.

Stale self-references in the lock file have been an annoyance in the past across different packages I had to deal with.

For reference:

```
$ nix --version
nix (Nix) 2.25.0pre20240820_af26fe3
```

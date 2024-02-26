From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] libgit2: drop all old versions
Date: Mon, 26 Feb 2024 23:30:54 +0000
Message-ID: <288149.c1965514755@nixpkgs.nixlore.dev>
In-Reply-To: <288149@nixpkgs.nixlore.dev>
References: <288149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288149#issuecomment-1965514755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because cargo-audit isn't using libgit2 anymore since rustsec version 0.28.0 https://github.com/rustsec/rustsec/blob/main/rustsec/CHANGELOG.md#:~:text=switched%20from%20libgit2%20to%20gitoxide%20as%20the%20git%20implementation.%20(%23925 (we are using 0.28.3, see compile log of cargo-audit) and isn't linked against it on master either

``` 
 ➜ ldd ./result/bin/cargo-audit
        linux-vdso.so.1 (0x00007ffdaebd1000)
        libssl.so.3 => /nix/store/qkfcr92mk15h8hmwzds3g5gkx0vm5l26-openssl-3.0.13/lib/libssl.so.3 (0x00007fce76ede000)
        libcrypto.so.3 => /nix/store/qkfcr92mk15h8hmwzds3g5gkx0vm5l26-openssl-3.0.13/lib/libcrypto.so.3 (0x00007fce76a5f000)
        libz.so.1 => /nix/store/bnqa606cwwff6ja8l6gz7milm7ajd1zi-zlib-1.3.1/lib/libz.so.1 (0x00007fce76a41000)
        libgcc_s.so.1 => /nix/store/9r8z1qr5jhv90fl2457qqml7qgk88fd6-gcc-13.2.0-lib/lib/libgcc_s.so.1 (0x00007fce76a1c000)
        libm.so.6 => /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/lib/libm.so.6 (0x00007fce7693a000)
        libc.so.6 => /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/lib/libc.so.6 (0x00007fce7674f000)
        /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/lib/ld-linux-x86-64.so.2 => /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/lib64/ld-linux-x86-64.so.2 (0x00007fce77f84000)
        libdl.so.2 => /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/lib/libdl.so.2 (0x00007fce7674a000)
        libpthread.so.0 => /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/lib/libpthread.so.0 (0x00007fce76745000)
```

From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SCALE: init at 1.0.0.0
Date: Wed, 17 Jul 2024 15:50:42 +0000
Message-ID: <327950.c2233645975@nixpkgs.nixlore.dev>
In-Reply-To: <327950@nixpkgs.nixlore.dev>
References: <327950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327950#issuecomment-2233645975
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some comments:
- Binaries at least run, but I haven't tested functionality yet
- Haven't thought how this would be used in actual use cases
- Would this need to be flagged as unfree?

Overall: help appreciated.

So far closest to testing this has been this:
```
[scale-docs/examples/src/basic]$ nvcc -I${rocm-llvm-runtimes}/include/c++/v1 -I${glibc}/include -L${gcclib}/lib basic.cu`
/nix/store/7v7g86ml0ri171gfcrs1d442px5bi1p3-binutils-2.41/bin/ld: cannot find Scrt1.o: No such file or directory
/nix/store/7v7g86ml0ri171gfcrs1d442px5bi1p3-binutils-2.41/bin/ld: cannot find crti.o: No such file or directory
/nix/store/7v7g86ml0ri171gfcrs1d442px5bi1p3-binutils-2.41/bin/ld: cannot find crtbeginS.o: No such file or directory
nvcc: error: linker command failed with exit code 1 (use -v to see invocation)
```

- `-L${gcclib}/lib` fixes `-lstdc++` requirement
- `-I${glibc}/include` fixes `fatal error: 'features.h' file not found`
- `-I${rocm-llvm-runtimes}/include/c++/v1` fixes `'cstddef' file not found`

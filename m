From: "IlyaNiklyaev" <IlyaNiklyaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: don't use system rm and mktemp
Date: Fri, 10 May 2024 20:16:01 +0000
Message-ID: <310195.c2105215370@nixpkgs.nixlore.dev>
In-Reply-To: <310195@nixpkgs.nixlore.dev>
References: <310195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310195#issuecomment-2105215370
X-GitHub-Login: IlyaNiklyaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to @matshch 

> `@ofborg build tests.cc-wrapper`


Unfortunately, 3 of 4 manually requested ofborg tests are timed out like this
```
error: building of '/nix/store/37959r0s9d82nybjkdkkvlbsc81qj6j8-llvm-16.0.6.drv^dev' from .drv file timed out after 3600 seconds
```

and `aarch64-darwin` failed like this
```
/nix/store/hy03dm13jn7dca4g4fcv78l9iv8jl2n6-binutils-2.41/bin/ld: /nix/store/qpg3kph93shxaxdsqm22xd4y46z058az-glibc-2.39-52-static/lib/libc.a(abort.o): in function `abort':
(.text.unlikely+0x4c): undefined reference to `__aarch64_cas4_acq'
```

The last one is kinda suspicious.

From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ocamlPackages.eio_posix
Date: Fri, 05 Apr 2024 14:17:01 +0000
Message-ID: <301174.c2039921752@nixpkgs.nixlore.dev>
In-Reply-To: <301174@nixpkgs.nixlore.dev>
References: <301174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301174#issuecomment-2039921752
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I tried that flag earlier, which turns the error into a warning and allows `ocamlPackages.eio_posix` to build (with warnings). But then when I try and build `docfd` which depends on this I get linker errors, 

```
Undefined symbols for architecture x86_64:
  "_preadv", referenced from:
      _caml_eio_posix_preadv in libeio_posix_stubs.a(eio_posix_stubs.o)
     (maybe you meant: _caml_eio_posix_preadv)
  "_pwritev", referenced from:
      _caml_eio_posix_pwritev in libeio_posix_stubs.a(eio_posix_stubs.o)
     (maybe you meant: _caml_eio_posix_pwritev)
ld: symbol(s) not found for architecture x86_64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```

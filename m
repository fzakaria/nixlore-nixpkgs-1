From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: fix build with clang 16
Date: Mon, 23 Oct 2023 05:12:57 +0000
Message-ID: <262580.c1774448110@nixpkgs.nixlore.dev>
In-Reply-To: <262580@nixpkgs.nixlore.dev>
References: <262580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262580#issuecomment-1774448110
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you building this against clang 16? I can successfully build `pkgs.dante.override { stdenv = pkgs.clang16Stdenv; }` on the parent of your commit ([b9e9e44](https://github.com/NixOS/nixpkgs/commit/b9e9e443a9e65726388ea4d6e74e1535cdfd8e8e)) just fine. Is the build issue somehow Darwin-specific...?

I’m using staging after cad1b25 was merged, updating the default LLVM to 16. The configure test fails on Darwin with the following error (from `config.log`):

```
configure:17243: checking for sa_len type
configure:17266: clang -c -g -O2 -pipe -Wall -Werror -DDEBUG=0 -D_FORTIFY_SOURCE=2 conftest.c >&5
conftest.c:88:10: error: variable 'sa_len_ptr' set but not used [-Werror,-Wunused-but-set-variable]
uint8_t *sa_len_ptr;
         ^
1 error generated.

 ...

configure:17266: clang -c -g -O2 -pipe -Wall -Werror -DDEBUG=0 -D_FORTIFY_SOURCE=2 conftest.c >&5
conftest.c:88:16: error: variable 'sa_len_ptr' set but not used [-Werror,-Wunused-but-set-variable]
unsigned char *sa_len_ptr;
               ^
1 error generated.
```

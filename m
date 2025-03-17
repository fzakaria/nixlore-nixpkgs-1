From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ynetd: init at 2024.02.17
Date: Mon, 17 Mar 2025 21:59:15 +0000
Message-ID: <390772.c2731028857@nixpkgs.nixlore.dev>
In-Reply-To: <390772@nixpkgs.nixlore.dev>
References: <390772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390772#issuecomment-2731028857
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin fails with:
```
       > clang \
       >  -O2 -Wl,-s -Wl,-z,relro,-z,now -fpic -pie -D_FORTIFY_SOURCE=2 -fstack-protector-all -std=c99 -pedantic -Wall -Wextra -DNDEBUG \
       >        ynetd.c \
       >      -o ynetd
       > clang: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
       > ynetd.c:30:39: warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
       >    30 | __attribute__((noreturn)) void version()
       >       |                                       ^
       >       |                                        void
       > 1 warning generated.
       > ld: warning: option -s is obsolete and being ignored
       > ld: unknown option: -z
       > clang: error: linker command failed with exit code 1 (use -v to see invocation)
       > make: *** [Makefile:14: ynetd] Error 1
       For full logs, run:
```

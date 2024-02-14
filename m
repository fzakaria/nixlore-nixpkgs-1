From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add stack clash protection hardening flag
Date: Wed, 14 Feb 2024 22:43:26 +0000
Message-ID: <288748.c1944878778@nixpkgs.nixlore.dev>
In-Reply-To: <288748@nixpkgs.nixlore.dev>
References: <288748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288748#issuecomment-1944878778
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bootstrapping x86_64 darwin (macos 12) we get a lot of

```
clang-11: warning: argument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument]
```

which is possibly causing `bintools` to fail building in some odd way:

```
clang-11: warning: argument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument]
warning: unknown warning option '-Wshadow=local' [-Wunknown-warning-option]
./fibheap.c:220:30: error: use of undeclared identifier 'LONG_MIN'
  if (okey == key && okey != FIBHEAPKEY_MIN)
                             ^
./fibheap.c:38:24: note: expanded from macro 'FIBHEAPKEY_MIN'
#define FIBHEAPKEY_MIN  LONG_MIN
                        ^
./fibheap.c:261:36: error: use of undeclared identifier 'LONG_MIN'
  fibheap_replace_key (heap, node, FIBHEAPKEY_MIN);
                                   ^
./fibheap.c:38:24: note: expanded from macro 'FIBHEAPKEY_MIN'
#define FIBHEAPKEY_MIN  LONG_MIN
                        ^
1 warning and 2 errors generated.
make[2]: *** [Makefile:793: fibheap.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```

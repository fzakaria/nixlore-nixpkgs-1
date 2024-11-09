From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dukpy: 0.4.0 -> 0.5.0
Date: Sat, 09 Nov 2024 13:36:38 +0000
Message-ID: <354595.c2466218343@nixpkgs.nixlore.dev>
In-Reply-To: <354595@nixpkgs.nixlore.dev>
References: <354595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354595#issuecomment-2466218343
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is breaking on Darwin because of:

```
building 'dukpy._dukpy' extension
creating build/temp.macosx-11.0-arm64-cpython-311/src
creating build/temp.macosx-11.0-arm64-cpython-311/src/duktape
clang -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/c7zjpr96p6alcmfhslnlq6hj6ygk2hyg-libxcrypt-4.4.36/include -DDUK_OPT_NONSTD_REGEXP_DOLLAR_ESCAPE=1 -DDUK_OPT_OCTAL_SUPPORT=1 -I./src/duktape -I/nix/store/k07bkf79yb122qa1hkh3nis7q3zim3b6-python3-3.11.10/include/python3.11 -c src/_support.c -o build/temp.macosx-11.0-arm64-cpython-311/src/_support.o
In file included from src/_support.c:5:
In file included from ./src/duktape/duktape.h:205:
./src/duktape/duk_config.h:459:7: error: 'TARGET_OS_BRIDGE' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]
#elif TARGET_OS_BRIDGE
      ^
1 error generated.
```

which is related to the updated headers that dukpy copied from duktape. Maybe we can patch the headers to check if the preprocessor macros are defined first.

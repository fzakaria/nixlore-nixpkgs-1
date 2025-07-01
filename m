From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.2.7 -> 8.0.2
Date: Tue, 01 Jul 2025 07:44:20 +0000
Message-ID: <403628.c3022348380@nixpkgs.nixlore.dev>
In-Reply-To: <403628@nixpkgs.nixlore.dev>
References: <403628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403628#issuecomment-3022348380
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another error further up:

```
error: invalid argument '-std=c11' not allowed with 'C++'
make[3]: *** [Makefile:18: fast_float_strtod.o] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-redis-8.0.2.drv-0/source/deps/fast_float'
make[2]: *** [Makefile:80: fast_float] Error 2
make[2]: *** Waiting for unfinished jobs....
```

When I remove this line, it starts to build:

```
  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.cc.isClang [ "-std=c11" ]);
```

This was introduced in #114203 without further comment. I guess it's safe to remove now.

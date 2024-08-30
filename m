From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SDL2_image" package does not have access to SDL.h header
Date: Fri, 30 Aug 2024 16:30:38 +0000
Message-ID: <338423.c2321882064@nixpkgs.nixlore.dev>
In-Reply-To: <338423@nixpkgs.nixlore.dev>
References: <338423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338423#issuecomment-2321882064
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually you need to pass `CFLAGS` and `LDFLAGS` that library expects you to. One of the ways to do it is to query `pkg-config`:

```
$ pkg-config --libs SDL2_image
-L/nix/store/zpqh4ykgy5fz0pqq7d60y7c97prr4zwd-SDL2-2.30.5/lib -L/nix/store/hksq97w0rmdksazfcxp9ja78r9y9ylwf-SDL2_image-2.8.2/lib -lSDL2_image -Wl,-rpath,/nix/store/zpqh4ykgy5fz0pqq7d60y7c97prr4zwd-SDL2-2.30.5/lib -Wl,--enable-new-dtags -lSDL2

$ pkg-config --cflags SDL2_image
-D_REENTRANT -I/nix/store/jm2fxw52wgnijgkdzwf6pfgrsy7l3sfb-SDL2-2.30.5-dev/include -I/nix/store/jm2fxw52wgnijgkdzwf6pfgrsy7l3sfb-SDL2-2.30.5-dev/include/SDL2 -I/nix/store/hksq97w0rmdksazfcxp9ja78r9y9ylwf-SDL2_image-2.8.2/include/SDL2
```

Note how `--cflags` passes `...-SDL2-2.30.5-dev/include/SDL2` include search path to get `SDL.h` available.

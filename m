From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDL2 ttf build environment
Date: Sat, 21 Dec 2024 19:26:59 +0000
Message-ID: <366927.c2558213782@nixpkgs.nixlore.dev>
In-Reply-To: <366927@nixpkgs.nixlore.dev>
References: <366927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366927#issuecomment-2558213782
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`SDL2_ttf` is a separate packages. AFAIU it should be discovered with `pkg-config` itself.

```
$ pkg-config --libs SDL2_ttf
-L/nix/store/mnl63v4lpggalz091sbhfxcy3cqffr6f-SDL2-2.30.6/lib -L/nix/store/6sld9w89g61md6vbki5wdcilxizspi33-SDL2_ttf-2.22.0/lib -lSDL2_ttf -Wl,-rpath,/nix/store/mnl63v4lpggalz091sbhfxcy3cqffr6f-SDL2-2.30.6/lib -Wl,--enable-new-dtags -lSDL2

$ pkg-config --cflags SDL2_ttf
-D_REENTRANT -I/nix/store/lwsxnshm2ykj20nznmb4j32dfm4a84vi-SDL2-2.30.6-dev/include -I/nix/store/lwsxnshm2ykj20nznmb4j32dfm4a84vi-SDL2-2.30.6-dev/include/SDL2 -I/nix/store/6sld9w89g61md6vbki5wdcilxizspi33-SDL2_ttf-2.22.0/include/SDL2
```

Note how `--cflags` contains `-I...-SDL2_ttf-2.22.0/include/SDL2` to make header lookups work.

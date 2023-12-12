From: "hgmich" <hgmich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbil: fix soname of libgerbil on darwin
Date: Tue, 12 Dec 2023 18:54:50 +0000
Message-ID: <273803.c1852626148@nixpkgs.nixlore.dev>
In-Reply-To: <273803@nixpkgs.nixlore.dev>
References: <273803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273803#issuecomment-1852626148
X-GitHub-Login: hgmich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that all? You don't need to patch `bach` and `gxc` to point at the right library?

`gxc` (at least on Darwin) seems to statically link `libgerbil`, so it's unaffected (`libgambit` was always linked correctly):

```console
bash-5.2$ otool -L /nix/store/hvdcfh7ipwsky5mv8j904ks5pjvfa9lf-gerbil-0.18.1/bin/gxc
/nix/store/hvdcfh7ipwsky5mv8j904ks5pjvfa9lf-gerbil-0.18.1/bin/gxc:
        /nix/store/hvdcfh7ipwsky5mv8j904ks5pjvfa9lf-gerbil-0.18.1/gerbil/v0.18.1/lib/libgambit.dylib (compatibility version 0.0.0, current version 0.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
```

Same deal with `bach`/`gerbil`:
```console
bash-5.2$ otool -L /nix/store/hvdcfh7ipwsky5mv8j904ks5pjvfa9lf-gerbil-0.18.1/bin/gerbil
/nix/store/hvdcfh7ipwsky5mv8j904ks5pjvfa9lf-gerbil-0.18.1/bin/gerbil:
        /nix/store/hvdcfh7ipwsky5mv8j904ks5pjvfa9lf-gerbil-0.18.1/gerbil/v0.18.1/lib/libgambit.dylib (compatibility version 0.0.0, current version 0.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
```

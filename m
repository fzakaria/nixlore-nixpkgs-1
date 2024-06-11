From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package rye depends on libz
Date: Tue, 11 Jun 2024 16:10:04 +0000
Message-ID: <315823.c2161136470@nixpkgs.nixlore.dev>
In-Reply-To: <315823@nixpkgs.nixlore.dev>
References: <315823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315823#issuecomment-2161136470
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to work around this with `patchelf`. I placed the following in my development environment flake. It must be run after rye has downloaded a dynamically linked binary:

```
patchelf --set-interpreter ${pkgs.glibc}/lib/ld-linux-x86-64.so.2 $HOME/.rye/uv/*/uv
patchelf --set-interpreter ${pkgs.glibc}/lib/ld-linux-x86-64.so.2 $HOME/.rye/py/cpython@*/bin/python3
```

Unfortunately you have to run `rye sync` to download a binary, run the above, then rinse and repeat until all downloaded binaries have been patched.

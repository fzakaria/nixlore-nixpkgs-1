From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hello: "`GLIBC_2.38' not found" when using LD_PRELOAD with the host system's libstdc++ (higher than nixpkgs')
Date: Fri, 09 Feb 2024 14:46:36 +0000
Message-ID: <287764.c1937002661@nixpkgs.nixlore.dev>
In-Reply-To: <287764@nixpkgs.nixlore.dev>
References: <287764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287764#issuecomment-1937002661
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>You're using nixpkgs' webkitgtk but you've already loaded guix's libstdc++ into the failing process, which in this case is apparently older than nixpkgs'. Why, does Guix set any LD_* variables?

@SomeoneSerge  it doesn't look like that.

Normal terminal environment:
```console
$ env | grep -E 'LD'
OLDPWD=/home/ashvith
```

Nix flake devShell environment:
```console
$ env | grep -E "LD"
NIX_BUILD_CORES=4
shellHook=# alias setzer='LD_PRELOAD="/nix/store/giyri337jb6sa1qyff6qp771qfq10yhf-gcc-12.3.0-lib/lib/libstdc++.so.6" setzer'
LD=ld
NIX_BUILD_TOP=/tmp/nix-shell.91RlkY
DETERMINISTIC_BUILD=1
OLDPWD=
NIX_LDFLAGS=-rpath /home/ashvith/Desktop/resume/outputs/out/lib  -L/nix/store/rac8pxbi1vapwrlqzbrkycbyg521djzw-python3-3.11.6/lib -L/nix/store/j0pi1a69r7zzwxl92c21w1l2syyfnchp-zlib-1.3/lib -L/nix/store/3c7ddcpwhr9ak086n40c9gixvrl6vc0y-bzip2-1.0.8/lib -L/nix/store/xkfhipbvirh4nx07qdl761g3j9fc4nrg-brotli-1.1.0-lib/lib -L/nix/store/dygwk5apknxmxdhwi0j8qz8b1sv6fi2b-libpng-apng-1.6.40/lib -L/nix/store/8v7vqzpnixawf7nsif333gk6dp4y4cyc-freetype-2.13.2/lib -L/nix/store/i5g0zjnqs48lvm5zkv40wbq08gb4qp3x-fontconfig-2.14.2-lib/lib -L/nix/store/ilqbj5n4svk8gc0rg1j9m8dqlbq0ms2p-pixman-0.42.2/lib -L/nix/store/lh04hfa48259q659vw58ayn7pm5nabx7-libXau-1.0.11/lib -L/nix/store/q9bb95bnivn9f596kwrd95vilrcyrr3g-libXext-1.3.5/lib -L/nix/store/fk1vd41g33xbr7s41gjsj1lw5vkqm6c9-libxcb-1.16/lib -L/nix/store/1z9fhkxbyc1nhir2wsini4ngyd9krqdy-libX11-1.8.7/lib -L/nix/store/65gwxgxkk9k86fhdhslazlm1qd8f2hi3-libXrender-0.9.11/lib -L/nix/store/w9x0w0van5d2qdxb5923dxd9d0bid5fp-libffi-3.4.4/lib -L/nix/store/k18y3f2xnzw0jzqwrhz8s3xwkk8w1p0i-gettext-0.21.1/lib -L/nix/store/a9i5isnbiz1nbxskjxmjgs9kdx2ijm5z-glib-2.78.3/lib -L/nix/store/b3f2inmyyc6dz7270mzn4iqxypgza10h-cairo-1.18.0/lib -L/nix/store/rac8pxbi1vapwrlqzbrkycbyg521djzw-python3-3.11.6/lib -L/nix/store/j0pi1a69r7zzwxl92c21w1l2syyfnchp-zlib-1.3/lib -L/nix/store/3c7ddcpwhr9ak086n40c9gixvrl6vc0y-bzip2-1.0.8/lib -L/nix/store/xkfhipbvirh4nx07qdl761g3j9fc4nrg-brotli-1.1.0-lib/lib -L/nix/store/dygwk5apknxmxdhwi0j8qz8b1sv6fi2b-libpng-apng-1.6.40/lib -L/nix/store/8v7vqzpnixawf7nsif333gk6dp4y4cyc-freetype-2.13.2/lib -L/nix/store/i5g0zjnqs48lvm5zkv40wbq08gb4qp3x-fontconfig-2.14.2-lib/lib -L/nix/store/ilqbj5n4svk8gc0rg1j9m8dqlbq0ms2p-pixman-0.42.2/lib -L/nix/store/lh04hfa48259q659vw58ayn7pm5nabx7-libXau-1.0.11/lib -L/nix/store/q9bb95bnivn9f596kwrd95vilrcyrr3g-libXext-1.3.5/lib -L/nix/store/fk1vd41g33xbr7s41gjsj1lw5vkqm6c9-libxcb-1.16/lib -L/nix/store/1z9fhkxbyc1nhir2wsini4ngyd9krqdy-libX11-1.8.7/lib -L/nix/store/65gwxgxkk9k86fhdhslazlm1qd8f2hi3-libXrender-0.9.11/lib -L/nix/store/w9x0w0van5d2qdxb5923dxd9d0bid5fp-libffi-3.4.4/lib -L/nix/store/k18y3f2xnzw0jzqwrhz8s3xwkk8w1p0i-gettext-0.21.1/lib -L/nix/store/a9i5isnbiz1nbxskjxmjgs9kdx2ijm5z-glib-2.78.3/lib -L/nix/store/b3f2inmyyc6dz7270mzn4iqxypgza10h-cairo-1.18.0/lib
```

From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rootfs-builder` omits `/usr/lib/gcc` directory from FHSEnv
Date: Sun, 15 Dec 2024 12:33:50 +0000
Message-ID: <365267.c2543856215@nixpkgs.nixlore.dev>
In-Reply-To: <365267@nixpkgs.nixlore.dev>
References: <365267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365267#issuecomment-2543856215
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, `nix-locate` output (at least in my understanding) seems to indicate that it's directly contained, although I have seen by now that it actually specifies a `gcc` path when asked:

```
$ nix-locate -w crtendS.o
[...]
libgcc.out  1,160 r /nix/store/xzfmarrq8x8s4ivpya24rrndqsq2ndiz-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0/crtendS.o
[...]
```

For what it's worth, replacing `libgcc` with `gcc` in the (now edited) reproducer yields the exact same result.
The only package that works as "expected" is `gcc-unwrapped`.

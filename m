From: "s-and-witch" <s-and-witch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.haskell.compiler.*: unable to install any compiler that is newer than ghc948
Date: Mon, 17 Feb 2025 06:37:11 +0000
Message-ID: <382735.c2662186286@nixpkgs.nixlore.dev>
In-Reply-To: <382735@nixpkgs.nixlore.dev>
References: <382735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382735#issuecomment-2662186286
X-GitHub-Login: s-and-witch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPackages do not produce fully static binaries:
```console
$ ldd ./result/bin/hbs2-git3
        linux-vdso.so.1 (0x00007f58fdc7e000)
        libm.so.6 => /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libm.so.6 (0x00007f58fdb92000)
        libmagic.so.1 => /nix/store/ia7zw5k3vicx27x85bcm8jgwphsj0cc8-file-5.45/lib/libmagic.so.1 (0x00007f58fdb66000)
        libz.so.1 => /nix/store/rqs1zrcncqz3966khjndg1183cpdnqxs-zlib-1.3.1/lib/libz.so.1 (0x00007f58fdb48000)
        libsodium.so.26 => /nix/store/66hnb6h7r7sxs3cky1xmhi4gg3fy8x10-libsodium-1.0.20/lib/libsodium.so.26 (0x00007f58fdad6000)
... and so on
```

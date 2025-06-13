From: "bloominstrong" <bloominstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] game-music-emu: 0.6.3 -> 0.6.4 | source migration
Date: Fri, 13 Jun 2025 12:42:39 +0000
Message-ID: <415836.c2970274650@nixpkgs.nixlore.dev>
In-Reply-To: <415836@nixpkgs.nixlore.dev>
References: <415836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415836#issuecomment-2970274650
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Need to check if the below are still needed.
> ```
>   # It used to reference it, in the past, but thanks to the postFixup hook, now
>   # it doesn't.
>   disallowedReferences = [ stdenv.cc.cc ];
> 
>   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
>     remove-references-to -t ${stdenv.cc.cc} "$(readlink -f $out/lib/libgme.so)"
>   '';
> ```

This was added for to remove references to gcc-unwrapped #89324 , removing it brings `stdenv-linux` back in below (`gcc` remains). So seems like it is still needed but I don't fully understand what `stdenv.cc.cc` is.
```
$ nix why-depends --derivation .#game-music-emu .#gcc-unwrapped
warning: Git tree '/home/aaron/git/nixpkgs' is dirty
/nix/store/34ki6kx7349qax1zav72jyrvc2b11b58-game-music-emu-0.6.4.drv
└───/nix/store/ljjhsmahjyc0l49q4v21mkzrhn2p24ra-stdenv-linux.drv
    └───/nix/store/sjzbql9ja7p7c08ziagba11cnvj6lsz9-gcc-14.2.1.20250322.drv
```

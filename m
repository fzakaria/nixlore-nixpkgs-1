From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: rework, clean up, and document the cursed symlink hack
Date: Sat, 08 Feb 2025 06:49:53 +0000
Message-ID: <378569.c2644548504@nixpkgs.nixlore.dev>
In-Reply-To: <378569@nixpkgs.nixlore.dev>
References: <378569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378569#issuecomment-2644548504
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 97a3367a330c6648d2bdf6036d960aface807651 `Revert "gcc: disable symlink checks on cross + nolibc for now"` broke `pkgsCross.mingw32.stdenv.cc.cc` (a `wine` dependency) as:

```
$ nix build --no-link -f. pkgsCross.mingw32.stdenv.cc.cc -L
...
i686-w64-mingw32-nolibc-gcc> ERROR: noBrokenSymlinks: the symlink /nix/store/x4klpsmnjvn7dsqr5sa1vlicrblp2yzv-i686-w64-mingw32-nolibc-gcc-14-20241116-lib/i686-w64-mingw32/lib points to a missing target: /nix/store/x4klpsmnjvn7dsqr5sa1vlicrblp2yzv-i686-w64-mingw32-nolibc-gcc-14-20241116-lib/lib
i686-w64-mingw32-nolibc-gcc> ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```

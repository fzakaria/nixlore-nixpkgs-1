From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableFakechroot` doesn't work on darwin
Date: Sat, 07 Dec 2024 14:38:33 +0000
Message-ID: <327311.c2525191429@nixpkgs.nixlore.dev>
In-Reply-To: <327311@nixpkgs.nixlore.dev>
References: <327311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327311#issuecomment-2525191429
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noting this down for anyone going down this rabbit hole:
- As @Mic92 already noted, `fakeroot` doesn't actually do anything on Darwin
- I think the reason for this was that the configure script has been misconfigured for years, thinking it's targeting Linux instead of Darwin
- As a result it didn't redirect any Darwin calls at all
- The configure script has recently been fixed, and a number of patches followed that fixed the build for Darwin
- However it now crashes at runtime. So it's actually still broken
- The package in homebrew has the same issue. It's an upstream issue


```
$ nix run nixpkgs#fakeroot
dyld[63654]: symbol not found in flat namespace '_fstat$INODE64'
/nix/store/z5b4d1rk6w7gq1hiq9k6a7840fi54kmh-fakeroot-1.36/bin/fakeroot: line 178: 63654 Abort trap: 6           FAKEROOTKEY=$FAKEROOTKEY DYLD_INSERT_LIBRARIES="$FAKEROOT_LIB" ${SHELL:-/bin/sh}
```

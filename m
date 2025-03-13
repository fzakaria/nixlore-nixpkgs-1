From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quirc: drop SDL dependency
Date: Thu, 13 Mar 2025 23:26:48 +0000
Message-ID: <389124.c2722911127@nixpkgs.nixlore.dev>
In-Reply-To: <389124@nixpkgs.nixlore.dev>
References: <389124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389124#issuecomment-2722911127
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `quirc` on darwin:
```
Running phase: installPhase
install flags: SHELL=/nix/store/hmffg6n6ylbl4c30pqc9i71mwqzrd0iv-bash-5.2p37/bin/bash PREFIX=\$\(out\) SDL_CFLAGS= SDL_LIBS= -o inspect -o quirc-demo install
clang -Ilib -O3 -Wall -fPIC  -o demo/camera.o -c demo/camera.c
demo/camera.c:29:10: fatal error: 'linux/videodev2.h' file not found
   29 | #include <linux/videodev2.h>
      |          ^~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [Makefile:90: demo/camera.o] Error 1
```

From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spasm-ng: 2020-08-03 -> 2022-07-03
Date: Wed, 21 Aug 2024 00:20:32 +0000
Message-ID: <332844.c2299980017@nixpkgs.nixlore.dev>
In-Reply-To: <332844@nixpkgs.nixlore.dev>
References: <332844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332844#issuecomment-2299980017
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 332844` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- spasm-ng

GCC is needed to build on Darwin:

Error log:
```
source> install: skipping file '/dev/fd/63', as it was replaced while being copied
source> trying https://github.com/alberthdev/spasm-ng/archive/5f0786d38f064835be674d4b7df42969967bb73c.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100 1608k    0 1608k    0     0  1076k      0 --:--:--  0:00:01 --:--:-- 2176k
source> unpacking source archive /private/tmp/nix-build-source.drv-0/5f0786d38f064835be674d4b7df42969967bb73c.tar.gz
spasm-ng-unstable> install: skipping file '/dev/fd/63', as it was replaced while being copied
spasm-ng-unstable> Running phase: unpackPhase
spasm-ng-unstable> install: skipping file '/dev/fd/63', as it was replaced while being copied
spasm-ng-unstable> unpacking source archive /nix/store/ylyxwyihik6rhd4az4zvdy24pcw9rl6g-source
spasm-ng-unstable> source root is source
spasm-ng-unstable> Running phase: patchPhase
spasm-ng-unstable> install: skipping file '/dev/fd/63', as it was replaced while being copied
spasm-ng-unstable> Running phase: configurePhase
spasm-ng-unstable> install: skipping file '/dev/fd/63', as it was replaced while being copied
spasm-ng-unstable> no configure script, doing nothing
spasm-ng-unstable> Running phase: buildPhase
spasm-ng-unstable> install: skipping file '/dev/fd/63', as it was replaced while being copied
spasm-ng-unstable> build flags: -j8 SHELL=/nix/store/xav5zxkh2zjkk99ywj2l6zpjax1a8snd-bash-5.2p32/bin/bash
spasm-ng-unstable> g++ -Wall -DUSE_REUSABLES -DUNIXVER -DUSE_BUILTIN_FCREATE -c main.cpp
spasm-ng-unstable> g++ -Wall -DUSE_REUSABLES -DUNIXVER -DUSE_BUILTIN_FCREATE -c opcodes.cpp
spasm-ng-unstable> g++ -Wall -DUSE_REUSABLES -DUNIXVER -DUSE_BUILTIN_FCREATE -c pass_one.cpp
spasm-ng-unstable> g++ -Wall -DUSE_REUSABLES -DUNIXVER -DUSE_BUILTIN_FCREATE -c pass_two.cpp
spasm-ng-unstable> g++ -Wall -DUSE_REUSABLES -DUNIXVER -DUSE_BUILTIN_FCREATE -c utils.cpp
spasm-ng-unstable> /nix/store/xav5zxkh2zjkk99ywj2l6zpjax1a8snd-bash-5.2p32/bin/bash: line 1: g++: command not found
spasm-ng-unstable> /nix/store/xav5zxkh2zjkk99ywj2l6zpjax1a8snd-bash-5.2p32/bin/bash: line 1: g++: command not found
spasm-ng-unstable> make: *** [Makefile:32: opcodes.o] Error 127
spasm-ng-unstable> make: *** Waiting for unfinished jobs....
spasm-ng-unstable> make: *** [Makefile:32: main.o] Error 127
spasm-ng-unstable> /nix/store/xav5zxkh2zjkk99ywj2l6zpjax1a8snd-bash-5.2p32/bin/bash: line 1: g++: command not found
spasm-ng-unstable> make: *** [Makefile:32: pass_one.o] Error 127
spasm-ng-unstable> /nix/store/xav5zxkh2zjkk99ywj2l6zpjax1a8snd-bash-5.2p32/bin/bash: line 1: g++: command not found
spasm-ng-unstable> make: *** [Makefile:32: pass_two.o] Error 127
spasm-ng-unstable> /nix/store/xav5zxkh2zjkk99ywj2l6zpjax1a8snd-bash-5.2p32/bin/bash: line 1: g++: command not found
spasm-ng-unstable> make: *** [Makefile:32: utils.o] Error 127
```

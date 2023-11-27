From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.20.1
Date: Mon, 27 Nov 2023 13:44:06 +0000
Message-ID: <267080.r1750442483@nixpkgs.nixlore.dev>
In-Reply-To: <267080@nixpkgs.nixlore.dev>
References: <267080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267080#pullrequestreview-1750442483
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`protobufc` needs to be in `buildInputs` for its pkg-config to be found, but it really only works when `stdenv.buildPlatform.canExecute stdenv.hostPlatform`. Try i.e.  `--argstr crossSystem armv7l-linux` (without having binfmt set up for it) to see it break:
```
[  0%] Running C protocol buffer compiler on pb/qos.proto
/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash: line 1: /nix/store/jb4fx0fl4rbdidyy6nmm21ljxxvci0zj-protobuf-c-armv7l-unknown-linux-gnueabihf-unstable-2023-07-08/bin/protoc-c: cannot execute binary file: Exec format error
make[2]: *** [src/lib/CMakeFiles/ouroboros-common.dir/build.make:99: src/lib/qos.pb-c.c] Error 126
```

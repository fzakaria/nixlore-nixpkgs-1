From: "tianyaochou" <tianyaochou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moarvm: fix build failure on x86_64-darwin
Date: Mon, 20 Nov 2023 20:36:53 +0000
Message-ID: <268600.c1819767455@nixpkgs.nixlore.dev>
In-Reply-To: <268600@nixpkgs.nixlore.dev>
References: <268600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268600#issuecomment-1819767455
X-GitHub-Login: tianyaochou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a mistake by not adding `--ignore-environment` with `nix develop`. Build failure persist with current pr. But things are getting even weirder. Errors are different between doing manual build with `genericBuild` and `nix build`. And no error with manual `make`.

If I run `nix build .#moarvm`, I get:

```
......

ld: warning: ignoring file 3rdparty/dyncall/dyncallback/libdyncallback_s.a, building for macOS-x86_64 but attempting to li>
ld: warning: ignoring file 3rdparty/dyncall/dynload/libdynload_s.a, building for macOS-x86_64 but attempting to link with >
ld: warning: ignoring file 3rdparty/dyncall/dyncall/libdyncall_s.a, building for macOS-x86_64 but attempting to link with >
Undefined symbols for architecture x86_64:

......
```

Inside the shell spawned by `nix develop .#moarvm --ignore-environment`, if I build moarvm with `buildPhase` or `genericBuild`, the following errors will occur:

```
......

linking libmoar.dylib
ld: warning: ignoring file 3rdparty/sha1/libsha1.a, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0x21 0x3C 0x61 0x72 0x63 0x68 0x3E 0x0A 0x2F 0x20 0x20 0x20 0x20 0x20 0x20 0x20 )
ld: warning: ignoring file 3rdparty/cmp/libcmp.a, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0x21 0x3C 0x61 0x72 0x63 0x68 0x3E 0x0A 0x2F 0x20 0x20 0x20 0x20 0x20 0x20 0x20 )
ld: warning: ignoring file 3rdparty/libuv/libuv.a, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0x21 0x3C 0x61 0x72 0x63 0x68 0x3E 0x0A 0x2F 0x20 0x20 0x20 0x20 0x20 0x20 0x20 )
ld: warning: ignoring file 3rdparty/libtommath/libtommath.a, building for macOS-x86_64 but attempting to link with file built for macOS-x86_64

......
```

But if I manually build it with `make` after unpack, patch, configure phase, it will not give any error.

I have no clue how this would happen. Did I do something wrong or is nix on x86_64-darwin kind of broken?

From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah-unwrapped: 1.34.0 -> 1.34.1
Date: Tue, 27 Feb 2024 08:04:37 +0000
Message-ID: <291603.c1965986961@nixpkgs.nixlore.dev>
In-Reply-To: <291603@nixpkgs.nixlore.dev>
References: <291603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291603#issuecomment-1965986961
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
./btrfs_tag.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vinb41b7n89lrs9g0b7wh4vdwnwjs5b7-bash-5.2p26/bin/bash"
make: git: No such file or directory
go tool dist: FAILED: git log -n 1 --format=format:%h %cd HEAD: exec: "git": executable file not found in $PATH
as -o internal/mkcw/embed/entrypoint_amd64.o internal/mkcw/embed/entrypoint_amd64.s
internal/mkcw/embed/entrypoint_amd64.s:1:11: error: mach-o section specifier uses an unknown section type
        .section        .rodata.1,"aMS",@progbits,1
                        ^
internal/mkcw/embed/entrypoint_amd64.s:4:11: error: mach-o section specifier uses an unknown section type
        .section        .text._start,"ax",@progbits
                        ^
internal/mkcw/embed/entrypoint_amd64.s:6:2: error: unknown directive
        .type   _start,@function
        ^
internal/mkcw/embed/entrypoint_amd64.s:16:20: error: unexpected token in '.section' directive
        .section        .note.GNU-stack,"",@progbits
                                 ^
make: *** [Makefile:84: internal/mkcw/embed/entrypoint_amd64] Error 1
error: builder for '/nix/store/66xfjmczlgb8141j2hkmsbsjyh1sdxd3-buildah-1.34.1.drv' failed with exit code 2;
       last 10 log lines:
       > internal/mkcw/embed/entrypoint_amd64.s:4:11: error: mach-o section specifier uses an unknown section type
       >         .section        .text._start,"ax",@progbits
       >                         ^
       > internal/mkcw/embed/entrypoint_amd64.s:6:2: error: unknown directive
       >         .type   _start,@function
       >         ^
       > internal/mkcw/embed/entrypoint_amd64.s:16:20: error: unexpected token in '.section' directive
       >         .section        .note.GNU-stack,"",@progbits
       >                                  ^
       > make: *** [Makefile:84: internal/mkcw/embed/entrypoint_amd64] Error 1
       For full logs, run 'nix log /nix/store/66xfjmczlgb8141j2hkmsbsjyh1sdxd3-buildah-1.34.1.drv'.
error: 1 dependencies of derivation '/nix/store/kwhi8vgnzsnyf9a1l37kc139wc19n3bm-buildah-wrapper-1.34.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cayf9mmpr0arljsnbd5jif33ppnwcyka-buildah-wrapper-1.34.1-test-version.drv' failed to build
error: build of '/nix/store/66xfjmczlgb8141j2hkmsbsjyh1sdxd3-buildah-1.34.1.drv', '/nix/store/cayf9mmpr0arljsnbd5jif33ppnwcyka-buildah-wrapper-1.34.1-test-version.drv' failed
```
I wonder what changed in a bugfix release to make the build fail on x86_64-darwin 🤔

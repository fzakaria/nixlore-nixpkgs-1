From: "DUOLabs333" <DUOLabs333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu 2.4 segfaults on Darwin
Date: Fri, 26 Jul 2024 17:28:27 +0000
Message-ID: <329073.c2253185025@nixpkgs.nixlore.dev>
In-Reply-To: <329073@nixpkgs.nixlore.dev>
References: <329073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329073#issuecomment-2253185025
X-GitHub-Login: DUOLabs333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will note that I've been using `unstable.ncdu` --- switching to `pkgs.ncdu` fails to build due to:
```
Running phase: unpackPhase
unpacking source archive /nix/store/311mpzwmfd5h3n44bk0g758fzpw3swpz-ncdu-2.4.tar.gz
source root is ncdu-2.4
setting SOURCE_DATE_EPOCH to timestamp 1713689903 of file ncdu-2.4/src/main.zig
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
zig build flags: -Dcpu=baseline --release=safe -Dpie=true
/nix/store/s6smzmbvzv7ra9s2y5d1jj7ip924gala-zig-hook/nix-support/setup-hook: line 10: 84690 Abort trap: 6           zig build "${flagsArray[@]}"
error: builder for '/nix/store/9sx9j1laccpiagqi3bn0fvynkak9rs4l-ncdu-2.4.drv' failed with exit code 134;
       last 10 log lines:
       > unpacking source archive /nix/store/311mpzwmfd5h3n44bk0g758fzpw3swpz-ncdu-2.4.tar.gz
       > source root is ncdu-2.4
       > setting SOURCE_DATE_EPOCH to timestamp 1713689903 of file ncdu-2.4/src/main.zig
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > zig build flags: -Dcpu=baseline --release=safe -Dpie=true
       > /nix/store/s6smzmbvzv7ra9s2y5d1jj7ip924gala-zig-hook/nix-support/setup-hook: line 10: 84690 Abort trap: 6           zig build "${flagsArray[@]}"
       For full logs, run 'nix log /nix/store/9sx9j1laccpiagqi3bn0fvynkak9rs4l-ncdu-2.4.drv'.
error: 1 dependencies of derivation '/nix/store/5xd7gfg4005848zdrzam4qrnac303xcl-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vfwkldb4gccjjkv9pa9fchvxg1vy2fgr-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vil7rsq0afhlygkhw2zdcy17a0173an8-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1d3mghz99ckr8fdn1bk6v3dfy0rp4zs5-home-manager-generation.drv' failed to build
```

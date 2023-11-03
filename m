From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-graphene: fix dependency on graphene
Date: Fri, 03 Nov 2023 01:05:22 +0000
Message-ID: <262103.c1791763837@nixpkgs.nixlore.dev>
In-Reply-To: <262103@nixpkgs.nixlore.dev>
References: <262103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262103#issuecomment-1791763837
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari I marked `gi-graphene` as unbroken in 8a8ec371fe6b, which should be included in https://github.com/NixOS/nixpkgs/pull/262645.

However, it looks like your goal is to actually build `gi-gtk-4`.  I think you'd need a bunch of overrides to do this (so that all the transitive Gnome deps are also on the new `4.*` versions).  It looks like you were failing on `gi-gdk-4`.  When I try to build `gi-gdk-4` on the latest state of `haskell-updates` without any specific overrides, I get the dreaded failure:

```console
$ git rev-parse HEAD
8a8ec371fe6bd092d180e12a0112a37448b4cb30
$ nix-build -A haskellPackages.gi-gdk_4_0_7
this derivation will be built:
  /nix/store/sc7d83d14a9zy3yh901dhsxzf4y468y4-gi-gdk-4.0.7.drv
building '/nix/store/sc7d83d14a9zy3yh901dhsxzf4y468y4-gi-gdk-4.0.7.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/z1hnp331svvqhkq9kc9yp5xkp0yqvs3q-ghc-9.4.7.
unpacking sources
unpacking source archive /nix/store/ki6xi1knjqdycyqg9wf2ariz3fm3y00r-gi-gdk-4.0.7.tar.gz
source root is gi-gdk-4.0.7
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file gi-gdk-4.0.7/stack.yaml
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/tmp.T6d2BbrBJo/setup-package.conf.d -j8 +RTS -A64M -RTS -threaded -rtsopts
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.T6d2BbrBJo/Main.o )
[2 of 2] Linking Setup
gcc: fatal error: cannot execute ‘/nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/libexec/gcc/x86_64-unknown-linux-gnu/12.3.0/collect2’: execv: Argument list too long
compilation terminated.
ghc: `cc' failed in phase `Linker'. (Exit code: 1)
```

There is a lot more written about this error `execv: Argument list too long` here: https://github.com/NixOS/nixpkgs/issues/41340

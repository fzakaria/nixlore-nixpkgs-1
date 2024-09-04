From: "maks" <maks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-arm-embedded-13: Python in gdb is broken, `import subprocess` fails
Date: Wed, 04 Sep 2024 04:46:53 +0000
Message-ID: <303651.c2327912122@nixpkgs.nixlore.dev>
In-Reply-To: <303651@nixpkgs.nixlore.dev>
References: <303651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303651#issuecomment-2327912122
X-GitHub-Login: maks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The other alternative is to use the gdb package that seems to be built for multiarch by default

Unfortunately that doesn't work as if I try to have both the `gcc-arm-embedded-13` & `gdb` in home-manager packages I get:
```
ome-manager switch --flake nix/#$USER
warning: Git tree '/home/maks/nix' is dirty
error: builder for '/nix/store/pvcj3kfai9xxblj5gw7xih5ga7ckn260-home-manager-path.drv' failed with exit code 255;
       last 1 log lines:
       > error: collision between `/nix/store/wyqn0j2ly4w4mvpyfmkjnp48d9ax70f7-gdb-15.1/include/gdb/jit-reader.h' and `/nix/store/wzc93rl44c9vd55zmpgks1wyfzjr9p9k-gcc-arm-embedded-13.2.rel1/include/gdb/jit-reader.h'
       For full logs, run 'nix-store -l /nix/store/pvcj3kfai9xxblj5gw7xih5ga7ckn260-home-manager-path.drv'.
error: 1 dependencies of derivation '/nix/store/2n85g8rslnagya98sa6dsfd3ljm2dibc-home-manager-generation.drv' failed to build
```

With the suggestion about bumping the package version to `13.3.re1` how would I do that? (sorry I'm very new to Nix) note per above I pasted, I got `13.2.rel1` when I used `gcc-arm-embedded-13` package.

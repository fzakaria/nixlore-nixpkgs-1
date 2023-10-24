From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos
Date: Tue, 24 Oct 2023 16:36:25 +0000
Message-ID: <263157.c1777613042@nixpkgs.nixlore.dev>
In-Reply-To: <263157@nixpkgs.nixlore.dev>
References: <263157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263157#issuecomment-1777613042
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue after this commit [5655c7f](https://github.com/NixOS/nixpkgs/commit/5655c7f0be9e63d2511345c74452c099f86eddb6) for #260245
```
  pname = "imagemagick";
-  version = "7.1.1-19";
+  version = "7.1.1-20";
```
with this error log:
```
# nix log /nix/store/a0jjpmyflz0pkghkbd9g5wkcwp1jxvz2-nixos-icons-2021-02-24.drv^*
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/fh54a9mjy598cagglf7rzkiqkj1mkyf0-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash DESTDIR=/nix/store/43nglpyy7ippgm99x44wcnw6bzash57f-nixos-icons-2021-02-24 prefix=
make -C icons
make[1]: Entering directory '/build/source/icons'
convert -background none -resize 16x16 ../logo/nix-snowflake.svg 16x16/apps/nix-snowflake.png
convert: time limit exceeded `../logo/nix-snowflake.svg' @ fatal/cache.c/GetImagePixelCache/1707.
make[1]: *** [Makefile:22: 16x16/apps/nix-snowflake.png] Error 1
make[1]: Leaving directory '/build/source/icons'
make: *** [Makefile:14: icons] Error 2
```
My metadata
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7-xanmod1, NixOS, 23.11 (Tapir), 23.11.20231024.5795319`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/store/zi1kv8q1vl5r2p1vag242zzmipmjyhnn-source`
```
@erictapen @dotlambda

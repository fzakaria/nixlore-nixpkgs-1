From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-builder: optimize - reduce execve calls when sourcing
Date: Wed, 23 Jul 2025 09:12:51 +0000
Message-ID: <417132.c3106656222@nixpkgs.nixlore.dev>
In-Reply-To: <417132@nixpkgs.nixlore.dev>
References: <417132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417132#issuecomment-3106656222
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected that this broke `dockerTools.streamLayeredImage` when used together with `enableFakechroot = true`.
```
error: builder for '/nix/store/i9bhsplyphjw7nwl0wgppy9wzlr41lgp-debug-stream-layered-image-customisation-layer.drv' failed with exit code 1;
       last 2 log lines:
       > proot warning: can't sanitize binding "/sys/": No such file or directory
       > proot warning: can't sanitize binding "/nix/store/a75phllwjkp9jgmf6fkhw7qqkyy97idk-debug-stream-layered-image-customisation-layer/layer.tar": No such file or directory
       For full logs, run 'nix log /nix/store/i9bhsplyphjw7nwl0wgppy9wzlr41lgp-debug-stream-layered-image-customisation-layer.drv'.
4a42314f724525d77499f3d6be39bcd5db3fdd6b is the first bad commit
commit 4a42314f724525d77499f3d6be39bcd5db3fdd6b
Author: DavHau <hsngrmpf+github@gmail.com>
Date:   Mon Jun 16 11:56:12 2025 +0700

    generic-builder: optimize - reduce execve calls when sourcing

    This improves the implementation of `dumpVars` by removing a call to `install`.

    This improves performance when sourcing setup.sh by more than 10%
    It should also improve the performance when transitioning between build phases significantly as no process executions are issued anymore,

    A test is added, which ensures that no extra execve calls are issued while sourcing setup.sh.

 pkgs/stdenv/generic/setup.sh | 19 ++++++++++++-------
 pkgs/test/stdenv/default.nix | 45 +++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 56 insertions(+), 8 deletions(-)
bisect found first bad commit
```
Here is the minimal reproducible nix file `docker-tools-test.nix`:
```
{
  system ? builtins.currentSystem,
  nixpkgs ? ./.,
}:

let
  pkgs = import nixpkgs { inherit system; };
in

builtins.elemAt (pkgs.dockerTools.streamLayeredImage {
  name = "debug-stream-layered-image";
  enableFakechroot = true;
  fakeRootCommands = ''
    echo Is it working?
  '';
}).conf.layersJsonFile.exclude_paths 1
```
With this file I could run:
```sh
git bisect run nix build -f docker-tools-test.nix
```
The hoops is there to reduce the build time during bisecting as the error occurs inside the `customisationLayer` (https://github.com/NixOS/nixpkgs/blob/4a42314f724525d77499f3d6be39bcd5db3fdd6b/pkgs/build-support/docker/default.nix#L1059C7-L1059C26) and adding the other parts greatly increases the build scope.

~I'm currently investigating what part of this caused the issue. Perhaps it could be:~
```sh
export 2>/dev/null > "$NIX_BUILD_TOP/env-vars"
```
being changed from:
```sh
export 2>/dev/null >| "$NIX_BUILD_TOP/env-vars"
```
However every iteration of this takes massive amount of time.

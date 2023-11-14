From: "punkeel" <punkeel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zstd
Date: Tue, 14 Nov 2023 14:08:15 +0000
Message-ID: <267458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267458
X-GitHub-Login: punkeel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. install zstd
```console
$ nix-env -iA nixpkgs.zstd
installing 'zstd-1.5.5'
this path will be fetched (0.01 MiB download, 0.01 MiB unpacked):
  /nix/store/3pzjd6vyw1qic21zsqnxcs25r0105485-zstd-1.5.5-man
copying path '/nix/store/3pzjd6vyw1qic21zsqnxcs25r0105485-zstd-1.5.5-man' from 'https://cache.nixos.org'...
building '/nix/store/2z7yarxdsp35jk58sww99x8lrmdm4rpk-user-environment.drv'...
```
2. run topgrade
```console
$ topgrade
upgrading 'zstd-1.5.5' to 'zstd-20230618-git'
this derivation will be built:
  /nix/store/gc2sq4fyy8z68jy7dmci9zlxpvihrf62-zstd-20230618-git.drv
building '/nix/store/gc2sq4fyy8z68jy7dmci9zlxpvihrf62-zstd-20230618-git.drv'...
```
I'm not sure how topgrade finds this upgrade, if `nix-env -iA` thinks 1.5.5 is the latest version.

### Build log
```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/j4x2p6b8icqnpv9kmh57qjgiv2xxmz0c-source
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
This is SBCL 2.3.9.nixos, an implementation of ANSI Common Lisp.
More information about SBCL is available at <http://www.sbcl.org/>.

SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
* #<PACKAGE "NIX-CL-USER">
* #<PACKAGE "NIX-CL-USER">
* T
* LOAD-SYSTEMS
* ; compiling file "/nix/store/j4x2p6b8icqnpv9kmh57qjgiv2xxmz0c-source/src/package.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /private/tmp/nix-build-zstd-20230618-git.drv-0/source/src/package-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.012
; compiling file "/nix/store/j4x2p6b8icqnpv9kmh57qjgiv2xxmz0c-source/src/libzstd.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /private/tmp/nix-build-zstd-20230618-git.drv-0/source/src/libzstd-tmpAAURSO1.fasl
; compilation finished in 0:00:00.023
; 
; compilation unit aborted
;   caught 1 fatal ERROR condition
BUILD FAILED: Unable to load foreign library (LIBZSTD).
  Error opening shared object "libzstd.dylib":
  dlopen(libzstd.dylib, 0x000A): tried: 'libzstd.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSlibzstd.dylib' (no such file), '/usr/lib/libzstd.dylib' (no such file, not in dyld cache), 'libzstd.dylib' (no such file).

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@orivej

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/3z9d1vpjazarcfi95qism1fqfzibnfwc-DarwinTools-1
  /nix/store/09ll77gfnpg6xi1i6vy5fiimjy3s6h7s-nix-info
copying path '/nix/store/3z9d1vpjazarcfi95qism1fqfzibnfwc-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/09ll77gfnpg6xi1i6vy5fiimjy3s6h7s-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(maxime): `"nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/maxime/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267458

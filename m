From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mapcache on darwin
Date: Thu, 24 Apr 2025 15:12:00 +0000
Message-ID: <401474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401474
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/0d3h8gi2q46fb4l563h6pginjw2a90r4-source`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/295379050

### Relevant log output

```console
error: builder for '/nix/store/47vmrk7ddjkrkwly7avy4x6a74i92y73-mapcache-1.14.1.drv' failed with exit code 2;
       last 25 log lines:
       > [ 80%] Building C object CMakeFiles/mapcache.dir/lib/source_mapserver.c.o
       > [ 81%] Building C object CMakeFiles/mapcache.dir/lib/source_wms.c.o
       > [ 83%] Building C object CMakeFiles/mapcache.dir/lib/strptime.c.o
       > [ 84%] Building C object CMakeFiles/mapcache.dir/lib/tileset.c.o
       > [ 86%] Building C object CMakeFiles/mapcache.dir/lib/util.c.o
       > 7 warnings generated.
       > [ 87%] Linking C shared library libmapcache.dylib
       > Undefined symbols for architecture arm64:
       >   "_TIFFErrorExt", referenced from:
       >       __tiffSeekProc in cache_tiff.c.o
       >   "_TIFFGetField", referenced from:
       >       __mapcache_cache_tiff_get in cache_tiff.c.o
       >       __mapcache_cache_tiff_has_tile in cache_tiff.c.o
       >   "_TIFFReadDirectory", referenced from:
       >       __mapcache_cache_tiff_get in cache_tiff.c.o
       >       __mapcache_cache_tiff_has_tile in cache_tiff.c.o
       >   "_TIFFSetErrorHandler", referenced from:
       >       _mapcache_cache_tiff_create in cache_tiff.c.o
       >   "_TIFFSetWarningHandler", referenced from:
       >       _mapcache_cache_tiff_create in cache_tiff.c.o
       > ld: symbol(s) not found for architecture arm64
       > clang: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[2]: *** [CMakeFiles/mapcache.dir/build.make:1008: libmapcache.1.14.1.dylib] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:201: CMakeFiles/mapcache.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/47vmrk7ddjkrkwly7avy4x6a74i92y73-mapcache-1.14.1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/0d3h8gi2q46fb4l563h6pginjw2a90r4-source`

### Notify maintainers

@NixOS/geospatial 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401474

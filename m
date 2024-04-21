From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] blender: implement multi version, redux
Date: Sun, 21 Apr 2024 12:26:56 +0000
Message-ID: <305727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305727
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Continuation of #257780, resolves #256845.

I rewrote it, hopefully its easier to understand this time.

An update script is not included, that will probably be in a future PR.

### Sidenote regarding blender 3.3:

I'm not porting blender 3.3 to current nixpkgs. All the libraries are too new to compile 3.3 with, and it only supports until September so I don't think it's worth the effort. if anyone still wants it, I had to -

1.  use "-DLIBDIR=/does-not-exist" to ignore the included lib files, or else it would complain about LLVM_VERSION being missing.
2.  Reimplement embree 3.x (3.13.5 is the last nixpkgs version), as Blender 4.x takes embree 4.x instead of embree 3.x
3.  Add an backport patch for ocio in `intern/opencolorio/ocio_impl_glsl.cc` to add dimensions to getTexture, since it is now mandatory in ocio 2.3.0.

Current hitch is that openusd doesn't have `usd_mesh.Primvar` any more. Unfortunately, with my current skills, it's not trivial to either have two versions of openusd or to patch out the problematic part.

[attempted build log](https://gist.github.com/the-furry-hubofeverything/2568d384deee42075236f79d9900f0d1)
```

/build/blender-3.3.18/source/blender/io/usd/intern/usd_writer_mesh.cc: In member function 'void blender::io::usd::USDGenericMeshWriter::write_uv_maps(const Mesh*, pxrInternal_v0_24__pxrReserved__::UsdGeomMesh)':  
/build/blender-3.3.18/source/blender/io/usd/intern/usd_writer_mesh.cc:121:54: error: 'class pxrInternal_v0_24__pxrReserved__::UsdGeomMesh' has no member named 'CreatePrimvar'  
121 | pxr::UsdGeomPrimvar uv_coords_primvar = usd_mesh.CreatePrimvar(  
| ^~~~~~~~~~~~~  
[ 50%] Building CXX object source/blender/blenlib/CMakeFiles/bf_blenlib.dir/intern/task_pool.cc.o  
[ 50%] Building C object source/blender/python/gpu/CMakeFiles/bf_python_gpu.dir/gpu_py_vertex_buffer.c.o  
make[2]: *** [source/blender/io/usd/CMakeFiles/bf_usd.dir/build.make:202: source/blender/io/usd/CMakeFiles/bf_usd.dir/intern/usd_writer_mesh.cc.o] Error 1  
make[2]: *** Waiting for unfinished jobs....  
lines 3725-3739/4378 86%

```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/305727
base-commit: 1c6685f95e32815d1f9d7460258d3ec38341fe0b

From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: postgis
Date: Tue, 21 Nov 2023 11:15:02 +0000
Message-ID: <268936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268936
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1.  nix-build -A postgresql_16.pkgs.postgis

### Build log
```
  "___gxx_personality_v0", referenced from:
      _flatgeobuf_encode_header in libflatgeobuf.la(flatgeobuf_c.o)
      _flatgeobuf_encode_feature in libflatgeobuf.la(flatgeobuf_c.o)
      _flatgeobuf_create_index in libflatgeobuf.la(flatgeobuf_c.o)
      flatbuffers::FlatBufferBuilder::~FlatBufferBuilder() in libflatgeobuf.la(flatgeobuf_c.o)
      std::__1::__throw_length_error[abi:v160006](char const*) in libflatgeobuf.la(flatgeobuf_c.o)
      _lwgeom_wagyu_clip_by_box in libwagyu.la(lwgeom_wagyu.o)
      bool mapbox::geometry::wagyu::wagyu<int>::execute<int>(mapbox::geometry::wagyu::clip_type, mapbox::geometry::multi_polygon<int, std::__1::vector>&, mapbox::geometry::wagyu::fill_type, mapbox::geometry::wagyu::fill_type) in libwagyu.la(lwgeom_wagyu.o)
      ...
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [/nix/store/vdca86kb8jvcpv3cc9lg63v3071gcsf4-postgresql-16.1/lib/pgxs/src/makefiles/../../src/Makefile.shlib:278: postgis-3.dylib] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-postgis-3.4.0.drv-0/postgis-3.4.0/postgis'
make: *** [GNUmakefile:25: all] Error 1
error: builder for '/nix/store/faq0j20rx0hhallzi2nx410z4m8zd1ab-postgis-3.4.0.drv' failed with exit code 2;
       last 10 log lines:
       >       flatbuffers::FlatBufferBuilder::~FlatBufferBuilder() in libflatgeobuf.la(flatgeobuf_c.o)
       >       std::__1::__throw_length_error[abi:v160006](char const*) in libflatgeobuf.la(flatgeobuf_c.o)
       >       _lwgeom_wagyu_clip_by_box in libwagyu.la(lwgeom_wagyu.o)
       >       bool mapbox::geometry::wagyu::wagyu<int>::execute<int>(mapbox::geometry::wagyu::clip_type, mapbox::geometry::multi_polygon<int, std::__1::vector>&, mapbox::geometry::wagyu::fill_type, mapbox::geometry::wagyu::fill_type) in libwagyu.la(lwgeom_wagyu.o)
       >       ...
       > ld: symbol(s) not found for architecture arm64
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[1]: *** [/nix/store/vdca86kb8jvcpv3cc9lg63v3071gcsf4-postgresql-16.1/lib/pgxs/src/makefiles/../../src/Makefile.shlib:278: postgis-3.dylib] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-postgis-3.4.0.drv-0/postgis-3.4.0/postgis'
       > make: *** [GNUmakefile:25: all] Error 1
```
Full build log at https://gist.github.com/purcell/5032e82a71ad29c816632726ee058af5

### Additional context

### Notify maintainers

@NixOS/geospatial @MarcWeber

### Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(steve): `"nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/steve/.nix-defexpr/channels/nixpkgs

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268936

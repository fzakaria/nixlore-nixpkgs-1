From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: manifold
Date: Wed, 18 Jun 2025 13:26:19 +0000
Message-ID: <417728.c2984211099@nixpkgs.nixlore.dev>
In-Reply-To: <417728@nixpkgs.nixlore.dev>
References: <417728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417728#issuecomment-2984211099
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think this is due to clipper2. It should be fine to just disable that specific test.
>
> I tried this via an overlay and it results in an failure to build openscad-unstable for reasons that look related to the same failed CrossSection test:
>
> ```
>        > ld.lld: error: undefined symbol: manifold::CrossSection::CrossSection(std::vector<std::vector<linalg::vec<double, 2>, std::allocator<linalg::vec<double, 2>>>, std::allocator<std::vector<linalg::vec<double, 2>, std::allocator<linalg::vec<double, 2>>>>> const&, manifold::CrossSection::FillRule)
>        > >>> referenced by ManifoldGeometry.cc
>        > >>>               CMakeFiles/OpenSCAD.dir/src/geometry/manifold/openscad.lto.ManifoldGeometry.cc.o:(ManifoldGeometry::slice() const)
>        > >>> referenced by ManifoldGeometry.cc
>        > >>>               CMakeFiles/OpenSCAD.dir/src/geometry/manifold/openscad.lto.ManifoldGeometry.cc.o:(ManifoldGeometry::project() const)
>        >
>        > ld.lld: error: undefined symbol: manifold::CrossSection::ToPolygons() const
>        > >>> referenced by ManifoldGeometry.cc
>        > >>>               CMakeFiles/OpenSCAD.dir/src/geometry/manifold/openscad.lto.ManifoldGeometry.cc.o:(ManifoldGeometry::slice() const)
>        > >>> referenced by ManifoldGeometry.cc
>        > >>>               CMakeFiles/OpenSCAD.dir/src/geometry/manifold/openscad.lto.ManifoldGeometry.cc.o:(ManifoldGeometry::project() const)
>        >
>        > ld.lld: error: undefined symbol: manifold::CrossSection::~CrossSection()
>        > >>> referenced by ManifoldGeometry.cc
>        > >>>               CMakeFiles/OpenSCAD.dir/src/geometry/manifold/openscad.lto.ManifoldGeometry.cc.o:(ManifoldGeometry::slice() const)
>        > >>> referenced by ManifoldGeometry.cc
>        > >>>               CMakeFiles/OpenSCAD.dir/src/geometry/manifold/openscad.lto.ManifoldGeometry.cc.o:(ManifoldGeometry::slice() const)
>        > >>> referenced by ManifoldGeometry.cc
>        > >>>               CMakeFiles/OpenSCAD.dir/src/geometry/manifold/openscad.lto.ManifoldGeometry.cc.o:(ManifoldGeometry::project() const)
>        > >>> referenced 1 more times
>        > clang++: error: linker command failed with exit code 1 (use -v to see invocation)
>        > ninja: build stopped: subcommand failed.
> ```
Did you change the cmake flags? You need to keep the existing flags too.

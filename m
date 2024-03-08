From: "krntz" <krntz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: super-slicer-beta
Date: Fri, 08 Mar 2024 11:56:41 +0000
Message-ID: <294114.c1985567063@nixpkgs.nixlore.dev>
In-Reply-To: <294114@nixpkgs.nixlore.dev>
References: <294114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294114#issuecomment-1985567063
X-GitHub-Login: krntz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the same problem. Think it's a problem on nixos-unstable.

Logs:
```
/build/source/src/libslic3r/MeshBoolean.cpp: In instantiation of 'Slic3r::TriangleMesh Slic3r::MeshBoolean::cgal::cgal_to_triangle_mesh(const _Mesh&) [with _Mesh = CGAL::Surface_mesh<CGAL::Point_3<CGAL::Epick> >]>
/build/source/src/libslic3r/MeshBoolean.cpp:184:0:   required from here
/build/source/src/libslic3r/MeshBoolean.cpp:150: error: cannot bind non-const lvalue reference of type 'CGAL::SM_Vertex_index&' to an rvalue of type 'boost::iterators::detail::iterator_facade_base<CGAL::Surface_m>
  150 |     for (auto &vi : vertices) {
      | 
/build/source/src/libslic3r/MeshBoolean.cpp:155: error: cannot bind non-const lvalue reference of type 'CGAL::SM_Face_index&' to an rvalue of type 'boost::iterators::detail::iterator_facade_base<CGAL::Surface_mes>
  155 |     for (auto &face : faces) {
      | 
make[2]: *** [src/libslic3r/CMakeFiles/libslic3r_cgal.dir/build.make:76: src/libslic3r/CMakeFiles/libslic3r_cgal.dir/MeshBoolean.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1116: src/libslic3r/CMakeFiles/libslic3r_cgal.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```
Output from `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05pre592007.9df3e30ce24f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

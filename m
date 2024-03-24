From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: super-slicer
Date: Sun, 24 Mar 2024 20:20:14 +0000
Message-ID: <298723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298723
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *super-slicer*

### Build log
```
error: builder for '/nix/store/yl3k1w82rimcqvmddznf5cw9saff1920-super-slicer-2.3.57.12.drv' failed with exit code 2;
       last 10 log lines:
       >   161 |     for (auto &vi : cgalmesh.vertices()) {
       >       |
       > /build/source/src/libslic3r/MeshBoolean.cpp:166: error: cannot bind non-const lvalue reference of type 'CGAL::SM_Face_index&' to an rvalue of type 'boost::iterators::detail::iterator_facade_base<CGAL::Surface_mesh<CGAL::Point_3<CGAL::Epick> >::Index_iterator<CGAL::SM_Face_index>, CGAL::SM_Face_index, std::random_access_iterator_tag, CGAL::SM_Face_index, long int, false, false>::reference' {aka 'CGAL::SM_Face_index'}
       >   166 |     for (auto &face : cgalmesh.faces()) {
       >       |
       > [ 30%] Linking CXX static library liblibnest2d.a
       > [ 30%] Built target libnest2d
       > make[2]: *** [src/libslic3r/CMakeFiles/libslic3r_cgal.dir/build.make:76: src/libslic3r/CMakeFiles/libslic3r_cgal.dir/MeshBoolean.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1029: src/libslic3r/CMakeFiles/libslic3r_cgal.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/yl3k1w82rimcqvmddznf5cw9saff1920-super-slicer-2.3.57.12.drv'.
error: 1 dependencies of derivation '/nix/store/0d0hal69v09j1gdiyvrdf2r527a963c7-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jyhcfldq0xzh02w6hc1wp30d9nqv79v9-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8vsdqzmmn04m1g16362bqi1yggy6xcx8-unit-home-manager-maybegus.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/74inlqhv9pk166b20kcd7b8nxkxy6n8g-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b81p0vxp2bszzicx3i2qcy2wrq7xlixm-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kig59yg49277fnwmflkxpj6pcm2pkqfl-nixos-system-desktop-24.05.20240319.b06025f.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@Moredread
@cab404
@hesiod

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 24.05 (Uakari), 24.05.20240319.b06025f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, master.tar.gz, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298723

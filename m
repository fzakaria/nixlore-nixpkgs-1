From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lyra: patch meson.build
Date: Mon, 23 Oct 2023 07:52:50 +0000
Message-ID: <262874.patch.d2715cb45f73@nixpkgs.nixlore.dev>
In-Reply-To: <262874@nixpkgs.nixlore.dev>
References: <262874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262874/commits/d2715cb45f73c6aac1e35d4f3cc82fc858017e0e
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit does following things:

1.  Now lyra can automatically generate pkgconfig file.
2.  Lyra is a pure header library, but it generated an empty `.so` file
    before due to incorrectly `meson.build`. Now it's fixed.
---
 pkgs/development/libraries/lyra/default.nix |  7 +-
 pkgs/development/libraries/lyra/meson.patch | 91 +++++++++++++++++++++
 2 files changed, 92 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/libraries/lyra/meson.patch

diff --git a/pkgs/development/libraries/lyra/default.nix b/pkgs/development/libraries/lyra/default.nix
index bb0c61ba1251..803e18cf2658 100644
--- a/pkgs/development/libraries/lyra/default.nix
+++ b/pkgs/development/libraries/lyra/default.nix
@@ -13,12 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ meson ninja ];
 
-  postPatch = "sed -i s#/usr#$out#g meson.build";
-
-  postInstall = ''
-    mkdir -p $out/include
-    cp -R $src/include/* $out/include
-  '';
+  patches = [ ./meson.patch ];
 
   meta = with lib; {
     homepage = "https://github.com/bfgroup/Lyra";
diff --git a/pkgs/development/libraries/lyra/meson.patch b/pkgs/development/libraries/lyra/meson.patch
new file mode 100644
index 000000000000..a85595aaf765
--- /dev/null
+++ b/pkgs/development/libraries/lyra/meson.patch
@@ -0,0 +1,91 @@
+diff --git a/data/build.jam b/data/build.jam
+index c88b8f5..7f89ab5 100644
+--- a/data/build.jam
++++ b/data/build.jam
+@@ -76,7 +76,7 @@ local meson_build_header_join_str = ",
+ # ----
+ 
+ project('Lyra','cpp',
+-	version: '1.6',
++	version: '1.6.1',
+ 	default_options : ['cpp_std=c++11', 'cpp_eh=none', 'b_lto=true', 'warning_level=3'],
+ 	license: 'BSL-1.0')
+ 
+@@ -88,15 +88,25 @@ $(lyra_headers_relative:J=$(meson_build_header_join_str))
+ "
+ ]
+ 
+-inc_dir = [include_directories('include')]
+-
+-lyra_lib = shared_library('lyra',
+-	sources : src,
+-	include_directories: inc_dir,
+-	install: true,
+-	install_dir : '/usr/lib')
+-
+-lyra_dep = declare_dependency(include_directories: inc_dir, link_with: lyra_lib)
++fs = import('fs')
++foreach header : src
++	# use substring to drop `include/` prefix
++	install_headers(header, subdir : fs.parent(header.substring(8)))
++endforeach
++
++inc_dir = include_directories('include')
++
++lyra_dep = declare_dependency(include_directories: inc_dir)
++
++pkg = import('pkgconfig')
++pkg.generate(
++	subdirs : 'lyra',
++	filebase : 'lyra',
++	version : meson.project_version(),
++	name : meson.project_name(),
++	description : 'A simple to use, composing, header only, command line arguments parser for C++ 11 and beyond.',
++	url: 'https://github.com/bfgroup/Lyra',
++)
+ " ;
+ 
+ .meson_build_file = $(.meson_build_file:J=) ;
+diff --git a/meson.build b/meson.build
+index aace962..e44a500 100644
+--- a/meson.build
++++ b/meson.build
+@@ -31,7 +31,7 @@
+ # ----
+ 
+ project('Lyra','cpp',
+-	version: '1.6',
++	version: '1.6.1',
+ 	default_options : ['cpp_std=c++11', 'cpp_eh=none', 'b_lto=true', 'warning_level=3'],
+ 	license: 'BSL-1.0')
+ 
+@@ -68,12 +68,22 @@ src = [
+ 	'include/lyra/version.hpp'
+ ]
+ 
+-inc_dir = [include_directories('include')]
++fs = import('fs')
++foreach header : src
++	# use substring to drop `include/` prefix
++	install_headers(header, subdir : fs.parent(header.substring(8)))
++endforeach
+ 
+-lyra_lib = shared_library('lyra',
+-	sources : src,
+-	include_directories: inc_dir,
+-	install: true,
+-	install_dir : '/usr/lib')
++inc_dir = include_directories('include')
+ 
+-lyra_dep = declare_dependency(include_directories: inc_dir, link_with: lyra_lib)
++lyra_dep = declare_dependency(include_directories: inc_dir)
++
++pkg = import('pkgconfig')
++pkg.generate(
++	subdirs : 'lyra',
++	filebase : 'lyra',
++	version : meson.project_version(),
++	name : meson.project_name(),
++	description : 'A simple to use, composing, header only, command line arguments parser for C++ 11 and beyond.',
++	url: 'https://github.com/bfgroup/Lyra',
++)

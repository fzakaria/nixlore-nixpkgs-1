From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqmi: unbreak cross compilation
Date: Sat, 08 Mar 2025 20:47:42 +0000
Message-ID: <388297.patch.1c1aba79872d@nixpkgs.nixlore.dev>
In-Reply-To: <388297@nixpkgs.nixlore.dev>
References: <388297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388297/commits/1c1aba79872dbd9b9a0bdcc394d1e803c13f6c28
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With meson 1.7.0 files needed for testing are not built by default [1].
`libqmi` has incorrectly configured dependencies for gtk-doc generation
thus they are not built unless tests are run [2]. Since check phase
is skipped for cross compiling this was causing the build failures,
while the regular builds were unaffected. Setting `doCheck` to false
will cause the install phase to fail also when compiling the package
natively.

[1]: https://mesonbuild.com/Release-notes-for-1-7-0.html#test-targets-no-longer-built-by-default
[2]: https://gitlab.freedesktop.org/mobile-broadband/libqmi/-/issues/124
---
 .../li/libqmi/build_doc_deps_by_default.patch        | 12 ++++++++++++
 pkgs/by-name/li/libqmi/package.nix                   |  4 ++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/li/libqmi/build_doc_deps_by_default.patch

diff --git a/pkgs/by-name/li/libqmi/build_doc_deps_by_default.patch b/pkgs/by-name/li/libqmi/build_doc_deps_by_default.patch
new file mode 100644
index 000000000000..f9ffbb589bf7
--- /dev/null
+++ b/pkgs/by-name/li/libqmi/build_doc_deps_by_default.patch
@@ -0,0 +1,12 @@
+diff --git a/docs/reference/libqmi-glib/meson.build b/docs/reference/libqmi-glib/meson.build
+index 2f5cfc3..14e1aea 100644
+--- a/docs/reference/libqmi-glib/meson.build
++++ b/docs/reference/libqmi-glib/meson.build
+@@ -57,6 +57,7 @@ sections_txt = custom_target(
+   capture: true,
+   command: [find_program('cat'), '@INPUT@'] + gen_sections,
+   depends: gen_sections_deps,
++  build_by_default: true,
+ )
+ 
+ version_xml = configure_file(
diff --git a/pkgs/by-name/li/libqmi/package.nix b/pkgs/by-name/li/libqmi/package.nix
index 1bd3a50715ef..daa61c7d3a1e 100644
--- a/pkgs/by-name/li/libqmi/package.nix
+++ b/pkgs/by-name/li/libqmi/package.nix
@@ -88,6 +88,10 @@ stdenv.mkDerivation rec {
   ];
 
   doCheck = true;
+  patches = [
+    # https://gitlab.freedesktop.org/mobile-broadband/libqmi/-/issues/124
+    ./build_doc_deps_by_default.patch
+  ];
 
   postPatch = ''
     patchShebangs \

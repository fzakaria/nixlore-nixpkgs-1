From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] sfml: fix pkg-config
Date: Thu, 16 May 2024 09:03:01 +0000
Message-ID: <312161.patch.2c67068660bf@nixpkgs.nixlore.dev>
In-Reply-To: <312161@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161/commits/2c67068660bfe79a16e041c0908bdad1bfb0e1f5
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csfml/package.nix     |  6 +-
 pkgs/by-name/cs/csfml/pkgconfig.patch | 87 +++++++++++++++++++++++++++
 2 files changed, 89 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/cs/csfml/pkgconfig.patch

diff --git a/pkgs/by-name/cs/csfml/package.nix b/pkgs/by-name/cs/csfml/package.nix
index c0952eec2a35..e0ed03b7a49f 100644
--- a/pkgs/by-name/cs/csfml/package.nix
+++ b/pkgs/by-name/cs/csfml/package.nix
@@ -19,10 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [ sfml ];
-  cmakeFlags = [
-    "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/"
-    "-DCSFML_PKGCONFIG_INSTALL_PREFIX=share/pkgconfig"
-  ];
+  cmakeFlags = [ "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/" ];
+  patches = [ ./pkgconfig.patch ];
 
   meta = {
     homepage = "https://www.sfml-dev.org/";
diff --git a/pkgs/by-name/cs/csfml/pkgconfig.patch b/pkgs/by-name/cs/csfml/pkgconfig.patch
new file mode 100644
index 000000000000..1fb62d1940cf
--- /dev/null
+++ b/pkgs/by-name/cs/csfml/pkgconfig.patch
@@ -0,0 +1,87 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index fdf29f5..b0b456a 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -76,7 +76,9 @@ endif()
+ csfml_set_option(CSFML_INSTALL_PKGCONFIG_FILES ${CSFML_INSTALL_PKGCONFIG_DEFAULT} BOOL "TRUE to automatically install pkg-config files so other projects can find SFML")
+ 
+ if(CSFML_INSTALL_PKGCONFIG_FILES)
+-    csfml_set_option(CSFML_PKGCONFIG_INSTALL_DIR "${CSFML_PKGCONFIG_DIR}" PATH "Install directory for CSFML's pkg-config .pc files")
++    file(RELATIVE_PATH CSFML_RELATIVE_INSTALL_LIBDIR ${CMAKE_INSTALL_PREFIX} ${CMAKE_INSTALL_FULL_LIBDIR})
++    set(CSFML_PKGCONFIG_DIR "/${CSFML_RELATIVE_INSTALL_LIBDIR}/pkgconfig")
++    csfml_set_option(CSFML_PKGCONFIG_INSTALL_DIR "${CMAKE_INSTALL_PREFIX}/${CSFML_PKGCONFIG_DIR}" PATH "Install directory for CSFML's pkg-config .pc files")
+ 
+     foreach(csfml_module IN ITEMS all system window graphics audio network)
+         configure_file(
+diff --git a/tools/pkg-config/csfml-all.pc.in b/tools/pkg-config/csfml-all.pc.in
+index 61e0d3e..bebe44c 100644
+--- a/tools/pkg-config/csfml-all.pc.in
++++ b/tools/pkg-config/csfml-all.pc.in
+@@ -1,6 +1,6 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
++libdir=${exec_prefix}/@SFML_RELATIVE_INSTALL_LIBDIR@
+ includedir=${prefix}/include
+ 
+ Name: CSFML-all
+diff --git a/tools/pkg-config/csfml-audio.pc.in b/tools/pkg-config/csfml-audio.pc.in
+index 4a5391b..3946fce 100644
+--- a/tools/pkg-config/csfml-audio.pc.in
++++ b/tools/pkg-config/csfml-audio.pc.in
+@@ -1,6 +1,6 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
++libdir=${exec_prefix}/@SFML_RELATIVE_INSTALL_LIBDIR@
+ includedir=${prefix}/include
+ 
+ Name: CSFML-audio
+diff --git a/tools/pkg-config/csfml-graphics.pc.in b/tools/pkg-config/csfml-graphics.pc.in
+index aee20e0..d05b026 100644
+--- a/tools/pkg-config/csfml-graphics.pc.in
++++ b/tools/pkg-config/csfml-graphics.pc.in
+@@ -1,6 +1,6 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
++libdir=${exec_prefix}/@SFML_RELATIVE_INSTALL_LIBDIR@
+ includedir=${prefix}/include
+ 
+ Name: CSFML-graphics
+diff --git a/tools/pkg-config/csfml-network.pc.in b/tools/pkg-config/csfml-network.pc.in
+index 7dcaecb..9a5b950 100644
+--- a/tools/pkg-config/csfml-network.pc.in
++++ b/tools/pkg-config/csfml-network.pc.in
+@@ -1,6 +1,6 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
++libdir=${exec_prefix}/@SFML_RELATIVE_INSTALL_LIBDIR@
+ includedir=${prefix}/include
+ 
+ Name: CSFML-network
+diff --git a/tools/pkg-config/csfml-system.pc.in b/tools/pkg-config/csfml-system.pc.in
+index 71b5e1f..80f63ba 100644
+--- a/tools/pkg-config/csfml-system.pc.in
++++ b/tools/pkg-config/csfml-system.pc.in
+@@ -1,6 +1,6 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
++libdir=${exec_prefix}/@SFML_RELATIVE_INSTALL_LIBDIR@
+ includedir=${prefix}/include
+ 
+ Name: CSFML-system
+diff --git a/tools/pkg-config/csfml-window.pc.in b/tools/pkg-config/csfml-window.pc.in
+index 6672372..02bc751 100644
+--- a/tools/pkg-config/csfml-window.pc.in
++++ b/tools/pkg-config/csfml-window.pc.in
+@@ -1,6 +1,6 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
++libdir=${exec_prefix}/@SFML_RELATIVE_INSTALL_LIBDIR@
+ includedir=${prefix}/include
+ 
+ Name: CSFML-window

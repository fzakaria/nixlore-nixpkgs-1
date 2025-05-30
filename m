From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/74] px4-uorb-headers: unvendor micro-xrce-dds-client, heatshrink, px4-gpsdrivers submodules
Date: Fri, 30 May 2025 06:59:53 +0000
Message-ID: <412266.patch.9a9a30834b36@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/9a9a30834b36b9510936bb87e29e202ee0000828
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PX4-Autopilot's top-level CMakeLists.txt unconditionally
add_subdirectory()s every module in the default px4_sitl_default
module list at configure time, so the vendored git submodules these
three modules reference (uxrce_dds_client's Micro-XRCE-DDS-Client,
heatshrink's heatshrink, and drivers/gps's devices) have to be real
for `cmake -B` configure to succeed, even though none of the three
modules are ever actually built for this derivation's single
uorb_headers target.

Rather than vendoring the submodules via fetchSubmodules = true (which
would pull in ~30 unrelated ones just for these three), patch each
module to find_package() a real, independent nixpkgs package instead:
micro-xrce-dds-client, heatshrink, and px4-gpsdrivers.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../find-package-heatshrink.patch             |  21 ++++
 .../find-package-microxrcedds-client.patch    | 107 ++++++++++++++++++
 .../find-package-px4-gpsdrivers.patch         |  41 +++++++
 pkgs/by-name/px/px4-uorb-headers/package.nix  |  64 ++++++-----
 4 files changed, 207 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/px/px4-uorb-headers/find-package-heatshrink.patch
 create mode 100644 pkgs/by-name/px/px4-uorb-headers/find-package-microxrcedds-client.patch
 create mode 100644 pkgs/by-name/px/px4-uorb-headers/find-package-px4-gpsdrivers.patch

diff --git a/pkgs/by-name/px/px4-uorb-headers/find-package-heatshrink.patch b/pkgs/by-name/px/px4-uorb-headers/find-package-heatshrink.patch
new file mode 100644
index 000000000000..e75fad3807cb
--- /dev/null
+++ b/pkgs/by-name/px/px4-uorb-headers/find-package-heatshrink.patch
@@ -0,0 +1,21 @@
+--- a/src/lib/heatshrink/CMakeLists.txt	2026-10-30 13:50:47.825932973 -0400
++++ b/src/lib/heatshrink/CMakeLists.txt	2026-10-30 13:51:12.023752133 -0400
+@@ -31,12 +31,9 @@
+ #
+ ############################################################################
+ 
+-px4_add_git_submodule(TARGET git_heatshrink PATH heatshrink)
+-
+-px4_add_library(heatshrink
+-	heatshrink/heatshrink_decoder.c
+-)
+-
+-target_compile_options(heatshrink PRIVATE
+-	${MAX_CUSTOM_OPT_LEVEL}
+-	-DHEATSHRINK_DYNAMIC_ALLOC=0)
++# Consumed as a real, independently-built nixpkgs package (pkgs/by-name/he/heatshrink)
++# via find_package() instead of vendoring the submodule. heatshrink::heatshrink
++# already publicly compiles with -DHEATSHRINK_DYNAMIC_ALLOC=0, matching what
++# this module set here before.
++find_package(heatshrink REQUIRED)
++add_library(heatshrink ALIAS heatshrink::heatshrink)
diff --git a/pkgs/by-name/px/px4-uorb-headers/find-package-microxrcedds-client.patch b/pkgs/by-name/px/px4-uorb-headers/find-package-microxrcedds-client.patch
new file mode 100644
index 000000000000..332192fba0de
--- /dev/null
+++ b/pkgs/by-name/px/px4-uorb-headers/find-package-microxrcedds-client.patch
@@ -0,0 +1,107 @@
+--- a/src/modules/uxrce_dds_client/CMakeLists.txt	2026-10-30 13:32:07.468428359 -0400
++++ b/src/modules/uxrce_dds_client/CMakeLists.txt	2026-10-30 13:32:44.896088723 -0400
+@@ -36,84 +36,20 @@
+ 
+ else()
+ 
+-	set(microxrceddsclient_src_dir   ${CMAKE_CURRENT_SOURCE_DIR}/Micro-XRCE-DDS-Client)
+-	set(microxrceddsclient_build_dir ${CMAKE_CURRENT_BINARY_DIR})
++	# Micro-XRCE-DDS-Client (and transitively microcdr) are consumed as real,
++	# independently-built nixpkgs packages via find_package(), instead of
++	# vendoring+rebuilding the submodule from scratch on every PX4-Autopilot
++	# build (see px4-uorb-headers/package.nix and
++	# micro-xrce-dds-client/package.nix in nixpkgs). microxrcedds_clientConfig
++	# transitively requires microcdr itself, so no separate find_package()
++	# call for it is needed here.
++	find_package(microxrcedds_client 2.4.0 REQUIRED)
+ 
+-	px4_add_git_submodule(TARGET git_micro_xrce_dds_client PATH "${microxrceddsclient_src_dir}")
+-
+-	# If a toolchain file is given, explicitly define its path when building the Micro-XRCE-DDS-CLient
+-	if(CMAKE_TOOLCHAIN_FILE MATCHES "cmake$")
+-		set(microxrceddsclient_toolchain ${CMAKE_TOOLCHAIN_FILE})
+-	elseif(CMAKE_TOOLCHAIN_FILE)
+-		set(microxrceddsclient_toolchain ${PX4_SOURCE_DIR}/platforms/${PX4_PLATFORM}/cmake/${CMAKE_TOOLCHAIN_FILE}.cmake)
+-	endif()
+-
+-	# Include NuttX headers
+-	get_property(include_dirs DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR} PROPERTY INCLUDE_DIRECTORIES)
+-	set(c_flags_with_includes "${CMAKE_C_FLAGS}")
+-	set(cxx_flags_with_includes "${CMAKE_CXX_FLAGS}")
+-	foreach(dir ${include_dirs})
+-		set(c_flags_with_includes "${c_flags_with_includes} -I${dir}")
+-		set(cxx_flags_with_includes "${cxx_flags_with_includes} -I${dir}")
+-	endforeach()
+-
+-	set(lib_dir ${CMAKE_INSTALL_LIBDIR})
+-	if("${lib_dir}" STREQUAL "")
+-		set(lib_dir "lib")
+-	endif()
+-
+-	include(ExternalProject)
+-
+-	ExternalProject_Add(
+-		libmicroxrceddsclient_project
+-		PREFIX      ${microxrceddsclient_build_dir}
+-		SOURCE_DIR  ${microxrceddsclient_src_dir}
+-		INSTALL_DIR ${CMAKE_CURRENT_BINARY_DIR}
+-		CMAKE_CACHE_ARGS
+-			-DCMAKE_CXX_COMPILER:FILEPATH=${CMAKE_CXX_COMPILER}
+-			-DCMAKE_C_COMPILER:FILEPATH=${CMAKE_C_COMPILER}
+-			-DCMAKE_BUILD_TYPE:STRING=${CMAKE_BUILD_TYPE}
+-			-DCMAKE_C_FLAGS:STRING=${c_flags_with_includes}
+-			-DCMAKE_CXX_FLAGS:STRING=${cxx_flags_with_includes}
+-			-DCMAKE_EXE_LINKER_FLAGS:STRING=${CMAKE_EXE_LINKER_FLAGS}
+-			-DUCLIENT_PIC:BOOL=OFF
+-			-DUCLIENT_PROFILE_TCP:BOOL=OFF
+-			-DUCLIENT_PROFILE_UDP:BOOL=ON
+-			-DUCLIENT_PROFILE_SERIAL:BOOL=ON
+-			-DUCLIENT_PROFILE_DISCOVERY:BOOL=OFF
+-			-DUCLIENT_PROFILE_CUSTOM_TRANSPORT:BOOL=OFF
+-			-DUCLIENT_PROFILE_MULTITHREAD:BOOL=OFF
+-			-DUCLIENT_PROFILE_SHARED_MEMORY:BOOL=OFF
+-			-DUCLIENT_PLATFORM_POSIX:BOOL=ON
+-			-DUCLIENT_BUILD_MICROCDR:BOOL=ON
+-			-DCMAKE_INSTALL_PREFIX:PATH=${CMAKE_CURRENT_BINARY_DIR}
+-			-DCMAKE_PREFIX_PATH:PATH=${CMAKE_CURRENT_BINARY_DIR}
+-			-DCMAKE_TOOLCHAIN_FILE:STRING=${microxrceddsclient_toolchain}
+-		BUILD_BYPRODUCTS ${CMAKE_CURRENT_BINARY_DIR}/${lib_dir}/libmicroxrcedds_client.a
+-		BUILD_BYPRODUCTS ${CMAKE_CURRENT_BINARY_DIR}/${lib_dir}/libmicrocdr.a
+-		DEPENDS prebuild_targets git_micro_xrce_dds_client
+-		LOG_CONFIGURE true
+-		LOG_BUILD true
+-		LOG_INSTALL true
+-		LOG_OUTPUT_ON_FAILURE true
+-	)
+-
+-	add_library(libmicroxrceddsclient STATIC IMPORTED GLOBAL)
+-	set_target_properties(libmicroxrceddsclient
+-		PROPERTIES IMPORTED_LOCATION ${CMAKE_CURRENT_BINARY_DIR}/${lib_dir}/libmicroxrcedds_client.a
+-	)
+-
+-	add_library(libmicrocdr STATIC IMPORTED GLOBAL)
+-	set_target_properties(libmicrocdr
+-		PROPERTIES IMPORTED_LOCATION ${CMAKE_CURRENT_BINARY_DIR}/${lib_dir}/libmicrocdr.a
+-	)
++	add_library(libmicroxrceddsclient ALIAS microxrcedds_client)
++	add_library(libmicrocdr ALIAS microcdr)
+ 
+ 	add_library(microxrceddsclient INTERFACE)
+-	add_dependencies(microxrceddsclient libmicroxrceddsclient)
+-	add_dependencies(microxrceddsclient libmicrocdr)
+-	add_dependencies(microxrceddsclient libmicroxrceddsclient_project)
+-	target_include_directories(microxrceddsclient INTERFACE ${microxrceddsclient_build_dir}/include)
+-
++	target_link_libraries(microxrceddsclient INTERFACE libmicroxrceddsclient libmicrocdr)
+ 
+ 	add_custom_command(OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/dds_topics.h
+ 		COMMAND ${PYTHON_EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR}/generate_dds_topics.py
+@@ -147,8 +83,6 @@
+ 			srv_base.cpp
+ 			srv_base.h
+ 		DEPENDS
+-			git_micro_xrce_dds_client
+-			libmicroxrceddsclient_project
+ 			microxrceddsclient
+ 			libmicroxrceddsclient
+ 			libmicrocdr
diff --git a/pkgs/by-name/px/px4-uorb-headers/find-package-px4-gpsdrivers.patch b/pkgs/by-name/px/px4-uorb-headers/find-package-px4-gpsdrivers.patch
new file mode 100644
index 000000000000..a099f22f90b6
--- /dev/null
+++ b/pkgs/by-name/px/px4-uorb-headers/find-package-px4-gpsdrivers.patch
@@ -0,0 +1,41 @@
+--- a/src/drivers/gps/CMakeLists.txt	2026-10-30 13:51:37.450142976 -0400
++++ b/src/drivers/gps/CMakeLists.txt	2026-10-30 13:52:22.543260800 -0400
+@@ -31,7 +31,16 @@
+ #
+ ############################################################################
+ 
+-px4_add_git_submodule(TARGET git_gps_devices PATH "devices")
++# Consumed as a real, independently-built nixpkgs package (pkgs/by-name/px/px4-gpsdrivers)
++# via find_package() instead of vendoring the "devices" submodule, the same
++# way QGroundControl's own copy of this same library is consumed in this
++# nixpkgs tree (see use-px4-gpsdrivers.patch there). NOTE: gps.cpp's own
++# #include "devices/src/ubx.h" is a path relative to this vendored submodule
++# layout and is left untouched - it's irrelevant to configuring or building
++# uorb_headers (this module is never part of that target's dependency
++# graph), and only matters if this drivers__gps module is ever actually
++# compiled standalone.
++find_package(px4-gpsdrivers REQUIRED)
+ 
+ px4_add_module(
+ 	MODULE drivers__gps
+@@ -40,19 +49,8 @@
+ 		-Wno-stringop-overflow # due to https://gcc.gnu.org/bugzilla/show_bug.cgi?id=91707
+ 	SRCS
+ 		gps.cpp
+-		devices/src/crc.cpp
+-		devices/src/gps_helper.cpp
+-		devices/src/mtk.cpp
+-		devices/src/ashtech.cpp
+-		devices/src/ubx.cpp
+-		devices/src/rtcm.cpp
+-		devices/src/emlid_reach.cpp
+-		devices/src/femtomes.cpp
+-		devices/src/nmea.cpp
+-		devices/src/unicore.cpp
+-		devices/src/crc.cpp
+ 	MODULE_CONFIG
+ 		module.yaml
+ 	DEPENDS
+-		git_gps_devices
++		px4-gpsdrivers::gps
+ 	)
diff --git a/pkgs/by-name/px/px4-uorb-headers/package.nix b/pkgs/by-name/px/px4-uorb-headers/package.nix
index 494aecf6971f..5136fdd32f96 100644
--- a/pkgs/by-name/px/px4-uorb-headers/package.nix
+++ b/pkgs/by-name/px/px4-uorb-headers/package.nix
@@ -5,37 +5,18 @@
 
   cmake,
   empy ? python3Packages.empy,
+  heatshrink,
   jinja2 ? python3Packages.jinja2,
   kconfiglib ? python3Packages.kconfiglib,
+  micro-xrce-dds-client,
   ninja,
+  px4-gpsdrivers,
   rsync,
   symforce ? python3Packages.symforce,
 
   python3Packages,
 }:
 
-let
-  # PX4-Autopilot vendors libmicroxrceddsclient as a git submodule at
-  # src/modules/uxrce_dds_client/Micro-XRCE-DDS-Client. uorb_headers itself
-  # never builds or links against this module, but CMake's top-level
-  # configure (not just build) unconditionally add_subdirectory()s every
-  # module in the default px4_sitl_default module list, including
-  # modules/uxrce_dds_client, whose CMakeLists.txt calls ExternalProject_Add
-  # with SOURCE_DIR pointing at this submodule. ExternalProject_Add
-  # validates at *configure* time that SOURCE_DIR is an existing non-empty
-  # directory, so an empty/missing submodule placeholder is a hard
-  # `cmake -B` configure failure, not just a build failure -- confirmed by
-  # reproducing the configure step both with and without this submodule
-  # present. No other submodule is needed to configure or build
-  # uorb_headers, so only this one is fetched here instead of using
-  # fetchSubmodules = true on the whole PX4-Autopilot checkout.
-  microxrceddsclient = fetchFromGitHub {
-    owner = "PX4";
-    repo = "Micro-XRCE-DDS-Client";
-    rev = "711aef423edd1820347b866d1e4164832df35d04"; # px4 branch, pinned to the submodule commit PX4-Autopilot v1.17.0 references
-    hash = "sha256-ZnmhneL9Kgg+Tt6nBGveuBpowPYoTco6Leav/XxsEPY=";
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "px4-uorb-headers";
   version = "1.17.0";
@@ -47,13 +28,44 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "PX4";
     repo = "PX4-Autopilot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-odGVL3MlJuFqq10eSGInx8Ixjl6qj0/oUlIgYTg4BZw=";
+    hash = "sha256-wE0NlWqWEWYJ+G7NB6746hxTENrxpS2Zk70yq5oY9bw=";
   };
 
-  postPatch = ''
-    rmdir src/modules/uxrce_dds_client/Micro-XRCE-DDS-Client
-    cp -r --no-preserve=mode ${microxrceddsclient} src/modules/uxrce_dds_client/Micro-XRCE-DDS-Client
+  # PX4-Autopilot's top-level CMakeLists.txt unconditionally
+  # add_subdirectory()s every module in the default px4_sitl_default module
+  # list at *configure* time (not just build time) - uorb_headers itself
+  # never builds or links against any of the three modules patched below,
+  # but CMake still validates each one's own CMakeLists.txt as it's walked,
+  # so a vendored submodule any of them reference has to be real (or
+  # replaced) for `cmake -B` configure to succeed at all, even though none
+  # of them are ever actually built for this derivation's one target
+  # (confirmed by reproducing the configure step with and without each
+  # submodule present). No other submodule is needed to configure or build
+  # uorb_headers.
+  #
+  # Rather than vendoring the submodules (fetchSubmodules = true would pull
+  # in ~30 unrelated ones just for these three), each patch makes its module
+  # find_package() a real, independent nixpkgs package instead:
+  #   - modules/uxrce_dds_client's ExternalProject_Add validates at
+  #     *configure* time that its submodule SOURCE_DIR is an existing
+  #     non-empty directory, so an empty/missing placeholder is a hard
+  #     configure failure.
+  #   - lib/heatshrink and drivers/gps both list files from their
+  #     submodules directly as SRCS, which CMake validates exist at
+  #     generate time regardless of EXCLUDE_FROM_ALL.
+  patches = [
+    ./find-package-microxrcedds-client.patch
+    ./find-package-heatshrink.patch
+    ./find-package-px4-gpsdrivers.patch
+  ];
 
+  buildInputs = [
+    heatshrink
+    micro-xrce-dds-client
+    px4-gpsdrivers
+  ];
+
+  postPatch = ''
     cat > src/lib/version/CMakeLists.txt <<EOF
       set(version_string "${finalAttrs.version}")
 

From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/74] px4-uorb-headers: try find_package() before vendoring, with a real fallback
Date: Fri, 30 May 2025 07:00:31 +0000
Message-ID: <412266.patch.3585e8b3d52b@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/3585e8b3d52bb876840637d536b0ee4dd903ad0d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The three find-package-*.patch files previously replaced each vendored
submodule build with an unconditional find_package(... REQUIRED) -
safe for this derivation's own narrow uorb_headers-only build, but
would break every real embedded/cross-compile PX4 build that doesn't
have these as installed system packages. Rework all three to try
find_package() first and fall back to the original vendored-submodule
build otherwise, mirroring the same pattern eProsima's own
Micro-XRCE-DDS-Client CMakeLists.txt already uses for its own microcdr
dependency. Verified against the actual pinned v1.17.0 source (not
just a design sketch): all three patches apply cleanly as-is, and the
derivation still builds correctly.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../find-package-heatshrink.patch             |  30 +++--
 .../find-package-microxrcedds-client.patch    | 121 ++++++++++++++----
 .../find-package-px4-gpsdrivers.patch         |  97 +++++++++-----
 3 files changed, 182 insertions(+), 66 deletions(-)

diff --git a/pkgs/by-name/px/px4-uorb-headers/find-package-heatshrink.patch b/pkgs/by-name/px/px4-uorb-headers/find-package-heatshrink.patch
index e75fad3807cb..b926e2920d57 100644
--- a/pkgs/by-name/px/px4-uorb-headers/find-package-heatshrink.patch
+++ b/pkgs/by-name/px/px4-uorb-headers/find-package-heatshrink.patch
@@ -1,21 +1,27 @@
---- a/src/lib/heatshrink/CMakeLists.txt	2026-10-30 13:50:47.825932973 -0400
-+++ b/src/lib/heatshrink/CMakeLists.txt	2026-10-30 13:51:12.023752133 -0400
-@@ -31,12 +31,9 @@
+--- a/src/lib/heatshrink/CMakeLists.txt
++++ b/src/lib/heatshrink/CMakeLists.txt
+@@ -31,12 +31,17 @@
  #
  ############################################################################
- 
+
 -px4_add_git_submodule(TARGET git_heatshrink PATH heatshrink)
--
++find_package(heatshrink QUIET)
++if(TARGET heatshrink::heatshrink)
++	add_library(heatshrink ALIAS heatshrink::heatshrink)
++else()
++	px4_add_git_submodule(TARGET git_heatshrink PATH heatshrink)
+
 -px4_add_library(heatshrink
 -	heatshrink/heatshrink_decoder.c
 -)
--
++	px4_add_library(heatshrink
++		heatshrink/heatshrink_decoder.c
++	)
+
 -target_compile_options(heatshrink PRIVATE
 -	${MAX_CUSTOM_OPT_LEVEL}
 -	-DHEATSHRINK_DYNAMIC_ALLOC=0)
-+# Consumed as a real, independently-built nixpkgs package (pkgs/by-name/he/heatshrink)
-+# via find_package() instead of vendoring the submodule. heatshrink::heatshrink
-+# already publicly compiles with -DHEATSHRINK_DYNAMIC_ALLOC=0, matching what
-+# this module set here before.
-+find_package(heatshrink REQUIRED)
-+add_library(heatshrink ALIAS heatshrink::heatshrink)
++	target_compile_options(heatshrink PRIVATE
++		${MAX_CUSTOM_OPT_LEVEL}
++		-DHEATSHRINK_DYNAMIC_ALLOC=0)
++endif()
diff --git a/pkgs/by-name/px/px4-uorb-headers/find-package-microxrcedds-client.patch b/pkgs/by-name/px/px4-uorb-headers/find-package-microxrcedds-client.patch
index 3355d267476e..7b022a14aa49 100644
--- a/pkgs/by-name/px/px4-uorb-headers/find-package-microxrcedds-client.patch
+++ b/pkgs/by-name/px/px4-uorb-headers/find-package-microxrcedds-client.patch
@@ -1,29 +1,106 @@
---- a/src/modules/uxrce_dds_client/CMakeLists.txt	2026-10-30 13:32:07.468428359 -0400
-+++ b/src/modules/uxrce_dds_client/CMakeLists.txt	2026-10-30 13:32:44.896088723 -0400
-@@ -36,84 +36,20 @@
+--- a/src/modules/uxrce_dds_client/CMakeLists.txt
++++ b/src/modules/uxrce_dds_client/CMakeLists.txt
+@@ -36,85 +36,97 @@
  
  else()
  
 -	set(microxrceddsclient_src_dir   ${CMAKE_CURRENT_SOURCE_DIR}/Micro-XRCE-DDS-Client)
 -	set(microxrceddsclient_build_dir ${CMAKE_CURRENT_BINARY_DIR})
-+	# Micro-XRCE-DDS-Client (and transitively microcdr) are consumed as real,
-+	# independently-built nixpkgs packages via find_package(), instead of
-+	# vendoring+rebuilding the submodule from scratch on every PX4-Autopilot
-+	# build (see px4-uorb-headers/package.nix and
-+	# micro-xrce-dds-client/package.nix in nixpkgs). microxrcedds_clientConfig
-+	# transitively requires microcdr itself, so no separate find_package()
-+	# call for it is needed here.
-+	find_package(microxrcedds_client 3.0.2 REQUIRED)
++	find_package(microxrcedds_client 3.0.2 QUIET)
++	if(TARGET microxrcedds_client)
++		add_library(libmicroxrceddsclient ALIAS microxrcedds_client)
++		add_library(libmicrocdr ALIAS microcdr)
++
++		add_library(microxrceddsclient INTERFACE)
++		target_link_libraries(microxrceddsclient INTERFACE libmicroxrceddsclient libmicrocdr)
++
++		set(uxrce_dds_client_extra_deps)
++	else()
++		set(microxrceddsclient_src_dir   ${CMAKE_CURRENT_SOURCE_DIR}/Micro-XRCE-DDS-Client)
++		set(microxrceddsclient_build_dir ${CMAKE_CURRENT_BINARY_DIR})
++
++		px4_add_git_submodule(TARGET git_micro_xrce_dds_client PATH "${microxrceddsclient_src_dir}")
++
++		# If a toolchain file is given, explicitly define its path when building the Micro-XRCE-DDS-CLient
++		if(CMAKE_TOOLCHAIN_FILE MATCHES "cmake$")
++			set(microxrceddsclient_toolchain ${CMAKE_TOOLCHAIN_FILE})
++		elseif(CMAKE_TOOLCHAIN_FILE)
++			set(microxrceddsclient_toolchain ${PX4_SOURCE_DIR}/platforms/${PX4_PLATFORM}/cmake/${CMAKE_TOOLCHAIN_FILE}.cmake)
++		endif()
++
++		# Include NuttX headers
++		get_property(include_dirs DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR} PROPERTY INCLUDE_DIRECTORIES)
++		set(c_flags_with_includes "${CMAKE_C_FLAGS}")
++		set(cxx_flags_with_includes "${CMAKE_CXX_FLAGS}")
++		foreach(dir ${include_dirs})
++			set(c_flags_with_includes "${c_flags_with_includes} -I${dir}")
++			set(cxx_flags_with_includes "${cxx_flags_with_includes} -I${dir}")
++		endforeach()
++
++		set(lib_dir ${CMAKE_INSTALL_LIBDIR})
++		if("${lib_dir}" STREQUAL "")
++			set(lib_dir "lib")
++		endif()
  
 -	px4_add_git_submodule(TARGET git_micro_xrce_dds_client PATH "${microxrceddsclient_src_dir}")
--
++		include(ExternalProject)
+ 
 -	# If a toolchain file is given, explicitly define its path when building the Micro-XRCE-DDS-CLient
 -	if(CMAKE_TOOLCHAIN_FILE MATCHES "cmake$")
 -		set(microxrceddsclient_toolchain ${CMAKE_TOOLCHAIN_FILE})
 -	elseif(CMAKE_TOOLCHAIN_FILE)
 -		set(microxrceddsclient_toolchain ${PX4_SOURCE_DIR}/platforms/${PX4_PLATFORM}/cmake/${CMAKE_TOOLCHAIN_FILE}.cmake)
 -	endif()
--
++		ExternalProject_Add(
++			libmicroxrceddsclient_project
++			PREFIX      ${microxrceddsclient_build_dir}
++			SOURCE_DIR  ${microxrceddsclient_src_dir}
++			INSTALL_DIR ${CMAKE_CURRENT_BINARY_DIR}
++			CMAKE_CACHE_ARGS
++				-DCMAKE_CXX_COMPILER:FILEPATH=${CMAKE_CXX_COMPILER}
++				-DCMAKE_C_COMPILER:FILEPATH=${CMAKE_C_COMPILER}
++				-DCMAKE_BUILD_TYPE:STRING=${CMAKE_BUILD_TYPE}
++				-DCMAKE_C_FLAGS:STRING=${c_flags_with_includes}
++				-DCMAKE_CXX_FLAGS:STRING=${cxx_flags_with_includes}
++				-DCMAKE_EXE_LINKER_FLAGS:STRING=${CMAKE_EXE_LINKER_FLAGS}
++				-DUCLIENT_PIC:BOOL=OFF
++				-DUCLIENT_PROFILE_TCP:BOOL=OFF
++				-DUCLIENT_PROFILE_UDP:BOOL=ON
++				-DUCLIENT_PROFILE_SERIAL:BOOL=ON
++				-DUCLIENT_PROFILE_DISCOVERY:BOOL=OFF
++				-DUCLIENT_PROFILE_CUSTOM_TRANSPORT:BOOL=OFF
++				-DUCLIENT_PROFILE_MULTITHREAD:BOOL=OFF
++				-DUCLIENT_PROFILE_SHARED_MEMORY:BOOL=OFF
++				-DUCLIENT_PLATFORM_POSIX:BOOL=ON
++				-DUCLIENT_BUILD_MICROCDR:BOOL=ON
++				-DCMAKE_INSTALL_PREFIX:PATH=${CMAKE_CURRENT_BINARY_DIR}
++				-DCMAKE_PREFIX_PATH:PATH=${CMAKE_CURRENT_BINARY_DIR}
++				-DCMAKE_TOOLCHAIN_FILE:STRING=${microxrceddsclient_toolchain}
++			BUILD_BYPRODUCTS ${CMAKE_CURRENT_BINARY_DIR}/${lib_dir}/libmicroxrcedds_client.a
++			BUILD_BYPRODUCTS ${CMAKE_CURRENT_BINARY_DIR}/${lib_dir}/libmicrocdr.a
++			DEPENDS prebuild_targets git_micro_xrce_dds_client
++			LOG_CONFIGURE true
++			LOG_BUILD true
++			LOG_INSTALL true
++			LOG_OUTPUT_ON_FAILURE true
++		)
++
++		add_library(libmicroxrceddsclient STATIC IMPORTED GLOBAL)
++		set_target_properties(libmicroxrceddsclient
++			PROPERTIES IMPORTED_LOCATION ${CMAKE_CURRENT_BINARY_DIR}/${lib_dir}/libmicroxrcedds_client.a
++		)
++
++		add_library(libmicrocdr STATIC IMPORTED GLOBAL)
++		set_target_properties(libmicrocdr
++			PROPERTIES IMPORTED_LOCATION ${CMAKE_CURRENT_BINARY_DIR}/${lib_dir}/libmicrocdr.a
++		)
++
++		add_library(microxrceddsclient INTERFACE)
++		add_dependencies(microxrceddsclient libmicroxrceddsclient)
++		add_dependencies(microxrceddsclient libmicrocdr)
++		add_dependencies(microxrceddsclient libmicroxrceddsclient_project)
++		target_include_directories(microxrceddsclient INTERFACE ${microxrceddsclient_build_dir}/include)
+ 
 -	# Include NuttX headers
 -	get_property(include_dirs DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR} PROPERTY INCLUDE_DIRECTORIES)
 -	set(c_flags_with_includes "${CMAKE_C_FLAGS}")
@@ -36,8 +113,9 @@
 -	set(lib_dir ${CMAKE_INSTALL_LIBDIR})
 -	if("${lib_dir}" STREQUAL "")
 -		set(lib_dir "lib")
--	endif()
--
++		set(uxrce_dds_client_extra_deps git_micro_xrce_dds_client libmicroxrceddsclient_project)
+ 	endif()
+ 
 -	include(ExternalProject)
 -
 -	ExternalProject_Add(
@@ -83,25 +161,24 @@
 -	set_target_properties(libmicrocdr
 -		PROPERTIES IMPORTED_LOCATION ${CMAKE_CURRENT_BINARY_DIR}/${lib_dir}/libmicrocdr.a
 -	)
-+	add_library(libmicroxrceddsclient ALIAS microxrcedds_client)
-+	add_library(libmicrocdr ALIAS microcdr)
- 
- 	add_library(microxrceddsclient INTERFACE)
+-
+-	add_library(microxrceddsclient INTERFACE)
 -	add_dependencies(microxrceddsclient libmicroxrceddsclient)
 -	add_dependencies(microxrceddsclient libmicrocdr)
 -	add_dependencies(microxrceddsclient libmicroxrceddsclient_project)
 -	target_include_directories(microxrceddsclient INTERFACE ${microxrceddsclient_build_dir}/include)
 -
-+	target_link_libraries(microxrceddsclient INTERFACE libmicroxrceddsclient libmicrocdr)
- 
+-
  	add_custom_command(OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/dds_topics.h
  		COMMAND ${PYTHON_EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR}/generate_dds_topics.py
-@@ -147,8 +83,6 @@
+ 			--client-outdir ${CMAKE_CURRENT_BINARY_DIR}
+@@ -147,8 +159,7 @@
  			srv_base.cpp
  			srv_base.h
  		DEPENDS
 -			git_micro_xrce_dds_client
 -			libmicroxrceddsclient_project
++			${uxrce_dds_client_extra_deps}
  			microxrceddsclient
  			libmicroxrceddsclient
  			libmicrocdr
diff --git a/pkgs/by-name/px/px4-uorb-headers/find-package-px4-gpsdrivers.patch b/pkgs/by-name/px/px4-uorb-headers/find-package-px4-gpsdrivers.patch
index a099f22f90b6..00cd1cf3d46e 100644
--- a/pkgs/by-name/px/px4-uorb-headers/find-package-px4-gpsdrivers.patch
+++ b/pkgs/by-name/px/px4-uorb-headers/find-package-px4-gpsdrivers.patch
@@ -1,41 +1,74 @@
---- a/src/drivers/gps/CMakeLists.txt	2026-10-30 13:51:37.450142976 -0400
-+++ b/src/drivers/gps/CMakeLists.txt	2026-10-30 13:52:22.543260800 -0400
-@@ -31,7 +31,16 @@
+--- a/src/drivers/gps/CMakeLists.txt
++++ b/src/drivers/gps/CMakeLists.txt
+@@ -31,15 +31,15 @@
  #
  ############################################################################
  
 -px4_add_git_submodule(TARGET git_gps_devices PATH "devices")
-+# Consumed as a real, independently-built nixpkgs package (pkgs/by-name/px/px4-gpsdrivers)
-+# via find_package() instead of vendoring the "devices" submodule, the same
-+# way QGroundControl's own copy of this same library is consumed in this
-+# nixpkgs tree (see use-px4-gpsdrivers.patch there). NOTE: gps.cpp's own
-+# #include "devices/src/ubx.h" is a path relative to this vendored submodule
-+# layout and is left untouched - it's irrelevant to configuring or building
-+# uorb_headers (this module is never part of that target's dependency
-+# graph), and only matters if this drivers__gps module is ever actually
-+# compiled standalone.
-+find_package(px4-gpsdrivers REQUIRED)
- 
- px4_add_module(
- 	MODULE drivers__gps
-@@ -40,19 +49,8 @@
- 		-Wno-stringop-overflow # due to https://gcc.gnu.org/bugzilla/show_bug.cgi?id=91707
- 	SRCS
- 		gps.cpp
--		devices/src/crc.cpp
--		devices/src/gps_helper.cpp
--		devices/src/mtk.cpp
--		devices/src/ashtech.cpp
--		devices/src/ubx.cpp
--		devices/src/rtcm.cpp
--		devices/src/emlid_reach.cpp
--		devices/src/femtomes.cpp
--		devices/src/nmea.cpp
--		devices/src/unicore.cpp
--		devices/src/crc.cpp
+-
+-px4_add_module(
+-	MODULE drivers__gps
+-	MAIN gps
+-	COMPILE_FLAGS
+-		-Wno-stringop-overflow # due to https://gcc.gnu.org/bugzilla/show_bug.cgi?id=91707
+-	SRCS
+-		gps.cpp
++find_package(px4-gpsdrivers QUIET)
++if(TARGET px4-gpsdrivers::gps)
++	set(drivers_gps_extra_includes)
++	set(drivers_gps_extra_srcs)
++	set(drivers_gps_extra_deps px4-gpsdrivers::gps)
++else()
++	px4_add_git_submodule(TARGET git_gps_devices PATH "devices")
++	set(drivers_gps_extra_includes devices/src)
++	set(drivers_gps_extra_srcs
+ 		devices/src/crc.cpp
+ 		devices/src/gps_helper.cpp
+ 		devices/src/mtk.cpp
+@@ -51,8 +51,22 @@
+ 		devices/src/nmea.cpp
+ 		devices/src/unicore.cpp
+ 		devices/src/crc.cpp
++	)
++	set(drivers_gps_extra_deps git_gps_devices)
++endif()
++
++px4_add_module(
++	MODULE drivers__gps
++	MAIN gps
++	COMPILE_FLAGS
++		-Wno-stringop-overflow # due to https://gcc.gnu.org/bugzilla/show_bug.cgi?id=91707
++	INCLUDES
++		${drivers_gps_extra_includes}
++	SRCS
++		gps.cpp
++		${drivers_gps_extra_srcs}
  	MODULE_CONFIG
  		module.yaml
  	DEPENDS
 -		git_gps_devices
-+		px4-gpsdrivers::gps
++		${drivers_gps_extra_deps}
  	)
+--- a/src/drivers/gps/gps.cpp
++++ b/src/drivers/gps/gps.cpp
+@@ -68,14 +68,14 @@
+ #include <uORB/topics/sensor_gnss_relative.h>
+ 
+ #ifndef CONSTRAINED_FLASH
+-# include "devices/src/ashtech.h"
+-# include "devices/src/emlid_reach.h"
+-# include "devices/src/mtk.h"
+-# include "devices/src/femtomes.h"
+-# include "devices/src/nmea.h"
++# include <ashtech.h>
++# include <emlid_reach.h>
++# include <mtk.h>
++# include <femtomes.h>
++# include <nmea.h>
+ 
+ #endif // CONSTRAINED_FLASH
+-#include "devices/src/ubx.h"
++#include <ubx.h>
+ 
+ #ifdef __PX4_LINUX
+ #include <linux/spi/spidev.h>

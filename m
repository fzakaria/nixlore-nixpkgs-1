From: "Hobr" <mail@hobr.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aegisub: 3.3.3 -> feature_11
Date: Tue, 16 Apr 2024 07:58:21 +0000
Message-ID: <304476.patch.87861b98b3ae@nixpkgs.nixlore.dev>
In-Reply-To: <304476@nixpkgs.nixlore.dev>
References: <304476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304476/commits/87861b98b3ae70fb5cd5c7c099bdfbc598e478d4
X-GitHub-Login: Hobr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aegisub/000-remove-bundled-luajit.patch   | 271 --------------
 .../ae/aegisub/0002-remove-git-version.patch  |  55 +++
 .../ae/aegisub/0003-respack-unable-run.patch  |  22 ++
 .../ae/aegisub/0004-avisynth_wrap-mutex.patch |  44 +++
 pkgs/by-name/ae/aegisub/package.nix           | 343 ++++++++++++------
 pkgs/top-level/all-packages.nix               |   3 +-
 6 files changed, 360 insertions(+), 378 deletions(-)
 delete mode 100644 pkgs/by-name/ae/aegisub/000-remove-bundled-luajit.patch
 create mode 100644 pkgs/by-name/ae/aegisub/0002-remove-git-version.patch
 create mode 100644 pkgs/by-name/ae/aegisub/0003-respack-unable-run.patch
 create mode 100644 pkgs/by-name/ae/aegisub/0004-avisynth_wrap-mutex.patch

diff --git a/pkgs/by-name/ae/aegisub/000-remove-bundled-luajit.patch b/pkgs/by-name/ae/aegisub/000-remove-bundled-luajit.patch
deleted file mode 100644
index d2b7dd0b5755..000000000000
--- a/pkgs/by-name/ae/aegisub/000-remove-bundled-luajit.patch
+++ /dev/null
@@ -1,271 +0,0 @@
-diff --git a/CMakeLists.test.txt b/CMakeLists.test.txt
-index 4d1a03177..62fab05c9 100644
---- a/CMakeLists.test.txt
-+++ b/CMakeLists.test.txt
-@@ -2,7 +2,7 @@ if(UNIX)
-     add_executable(aegisub-lua EXCLUDE_FROM_ALL
-         automation/tests/aegisub.cpp
-     )
--    target_link_libraries(aegisub-lua PRIVATE libaegisub luabins luajit "Boost::locale" "ICU::in")
-+    target_link_libraries(aegisub-lua PRIVATE libaegisub luabins luajit-5.1 "Boost::locale" "ICU::in")
-     add_custom_target(test-automation
-         COMMAND sh -c "$(luarocks path); ${PROJECT_BINARY_DIR}/aegisub-lua tests/busted.lua -p moon tests/modules"
-         VERBATIM
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index ce2e355ff..4d4396451 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -13,210 +13,6 @@ if(NOT CMAKE_BUILD_TYPE)
-     set(CMAKE_BUILD_TYPE Release)
- endif()
- 
--## Build bundled LuaJIT with aegisub specific patches
--add_executable(luajit-minilua vendor/luajit/src/host/minilua.c)
--if(NOT WIN32)
--    target_link_libraries(luajit-minilua m)
--endif()
--if(WIN32)
--    if(CMAKE_SIZEOF_VOID_P EQUAL 8)
--        add_custom_command(
--            OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--            COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen"
--            COMMAND luajit-minilua ../dynasm/dynasm.lua -LN -D WIN -D JIT -D FFI -D P64 -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h" vm_x86.dasc
--            WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--        )
--    else()
--        add_custom_command(
--            OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--            COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen"
--            COMMAND luajit-minilua ../dynasm/dynasm.lua -LN -D WIN -D JIT -D FFI -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h" vm_x86.dasc
--            WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--        )
--    endif()
--elseif(APPLE)
--    if(CMAKE_HOST_SYSTEM_PROCESSOR STREQUAL "arm64")
--        add_custom_command(
--            OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--            COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen"
--            COMMAND luajit-minilua ../dynasm/dynasm.lua -D ENDIAN_LE -D P64 -D FFI -D DUALNUM -D FPU -D HFABI -D NO_UNWIND -D VER=80 -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h" vm_arm64.dasc
--            WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--        )
--    else()
--        add_custom_command(
--            OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--            COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen"
--            COMMAND luajit-minilua ../dynasm/dynasm.lua -D P64 -D JIT -D FFI -D FPU -D HFABI -D VER= -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h" vm_x64.dasc
--            WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--        )
--    endif()
--else()
--    if(CMAKE_SIZEOF_VOID_P EQUAL 8)
--        add_custom_command(
--            OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--            COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen"
--            COMMAND luajit-minilua ../dynasm/dynasm.lua -D P64 -D JIT -D FFI -D FPU -D HFABI -D VER= -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h" vm_x86.dasc
--            WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--        )
--    else()
--        add_custom_command(
--            OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--            COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen"
--            COMMAND luajit-minilua ../dynasm/dynasm.lua -D JIT -D FFI -D FPU -D HFABI -D VER= -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h" vm_x86.dasc
--            WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--        )
--    endif()
--endif()
--
--add_executable(luajit-buildvm
--    vendor/luajit/src/host/buildvm.c
--    vendor/luajit/src/host/buildvm_asm.c
--    vendor/luajit/src/host/buildvm_peobj.c
--    vendor/luajit/src/host/buildvm_lib.c
--    vendor/luajit/src/host/buildvm_fold.c
--
--    "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--)
--target_compile_definitions(luajit-buildvm PRIVATE LUAJIT_ENABLE_LUA52COMPAT)
--target_include_directories(luajit-buildvm PRIVATE vendor/luajit/src "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen")
--
--if(APPLE)
--    add_custom_command(
--        OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.s"
--        COMMAND luajit-buildvm -m machasm -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.s"
--    )
--elseif(UNIX)
--    add_custom_command(
--        OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.s"
--        COMMAND luajit-buildvm -m elfasm -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.s"
--    )
--elseif(MSVC)
--    add_custom_command(
--        OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.obj"
--        COMMAND luajit-buildvm -m peobj -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.obj"
--    )
--endif()
--add_custom_command(
--    OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_ffdef.h"
--    COMMAND luajit-buildvm -m ffdef -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_ffdef.h" lib_base.c lib_math.c lib_bit.c lib_string.c lib_table.c lib_io.c lib_os.c lib_package.c lib_debug.c lib_jit.c lib_ffi.c
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--)
--add_custom_command(
--    OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_bcdef.h"
--    COMMAND luajit-buildvm -m bcdef -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_bcdef.h" lib_base.c lib_math.c lib_bit.c lib_string.c lib_table.c lib_io.c lib_os.c lib_package.c lib_debug.c lib_jit.c lib_ffi.c
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--)
--add_custom_command(
--    OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_folddef.h"
--    COMMAND luajit-buildvm -m folddef -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_folddef.h" lj_opt_fold.c
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--)
--add_custom_command(
--    OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_recdef.h"
--    COMMAND luajit-buildvm -m recdef -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_recdef.h" lib_base.c lib_math.c lib_bit.c lib_string.c lib_table.c lib_io.c lib_os.c lib_package.c lib_debug.c lib_jit.c lib_ffi.c
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--)
--add_custom_command(
--    OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_libdef.h"
--    COMMAND luajit-buildvm -m libdef -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_libdef.h" lib_base.c lib_math.c lib_bit.c lib_string.c lib_table.c lib_io.c lib_os.c lib_package.c lib_debug.c lib_jit.c lib_ffi.c
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--)
--add_custom_command(
--    OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/jit/vmdef.lua"
--    COMMAND luajit-buildvm -m vmdef -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/jit/vmdef.lua" lib_base.c lib_math.c lib_bit.c lib_string.c lib_table.c lib_io.c lib_os.c lib_package.c lib_debug.c lib_jit.c lib_ffi.c
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--)
--
--add_library(luajit STATIC
--    vendor/luajit/src/lib_base.c
--    vendor/luajit/src/lib_math.c
--    vendor/luajit/src/lib_bit.c
--    vendor/luajit/src/lib_string.c
--    vendor/luajit/src/lib_table.c
--    vendor/luajit/src/lib_io.c
--    vendor/luajit/src/lib_os.c
--    vendor/luajit/src/lib_package.c
--    vendor/luajit/src/lib_debug.c
--    vendor/luajit/src/lib_jit.c
--    vendor/luajit/src/lib_ffi.c
--    vendor/luajit/src/lj_gc.c
--    vendor/luajit/src/lj_err.c
--    vendor/luajit/src/lj_char.c
--    vendor/luajit/src/lj_bc.c
--    vendor/luajit/src/lj_obj.c
--    vendor/luajit/src/lj_buf.c
--    vendor/luajit/src/lj_str.c
--    vendor/luajit/src/lj_tab.c
--    vendor/luajit/src/lj_func.c
--    vendor/luajit/src/lj_udata.c
--    vendor/luajit/src/lj_meta.c
--    vendor/luajit/src/lj_debug.c
--    vendor/luajit/src/lj_state.c
--    vendor/luajit/src/lj_dispatch.c
--    vendor/luajit/src/lj_vmevent.c
--    vendor/luajit/src/lj_vmmath.c
--    vendor/luajit/src/lj_strscan.c
--    vendor/luajit/src/lj_strfmt.c
--    vendor/luajit/src/lj_strfmt_num.c
--    vendor/luajit/src/lj_api.c
--    vendor/luajit/src/lj_profile.c
--    vendor/luajit/src/lj_lex.c
--    vendor/luajit/src/lj_parse.c
--    vendor/luajit/src/lj_bcread.c
--    vendor/luajit/src/lj_bcwrite.c
--    vendor/luajit/src/lj_load.c
--    vendor/luajit/src/lj_ir.c
--    vendor/luajit/src/lj_opt_mem.c
--    vendor/luajit/src/lj_opt_fold.c
--    vendor/luajit/src/lj_opt_narrow.c
--    vendor/luajit/src/lj_opt_dce.c
--    vendor/luajit/src/lj_opt_loop.c
--    vendor/luajit/src/lj_opt_split.c
--    vendor/luajit/src/lj_opt_sink.c
--    vendor/luajit/src/lj_mcode.c
--    vendor/luajit/src/lj_snap.c
--    vendor/luajit/src/lj_record.c
--    vendor/luajit/src/lj_crecord.c
--    vendor/luajit/src/lj_ffrecord.c
--    vendor/luajit/src/lj_asm.c
--    vendor/luajit/src/lj_trace.c
--    vendor/luajit/src/lj_gdbjit.c
--    vendor/luajit/src/lj_ctype.c
--    vendor/luajit/src/lj_cdata.c
--    vendor/luajit/src/lj_cconv.c
--    vendor/luajit/src/lj_ccall.c
--    vendor/luajit/src/lj_ccallback.c
--    vendor/luajit/src/lj_carith.c
--    vendor/luajit/src/lj_clib.c
--    vendor/luajit/src/lj_cparse.c
--    vendor/luajit/src/lj_lib.c
--    vendor/luajit/src/lj_alloc.c
--    vendor/luajit/src/lib_aux.c
--    vendor/luajit/src/lib_init.c
--
--    "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_ffdef.h"
--    "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_bcdef.h"
--    "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_folddef.h"
--    "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_recdef.h"
--    "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_libdef.h"
--    # "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/jit/vmdef.lua"
--)
--target_compile_definitions(luajit PRIVATE LUAJIT_ENABLE_LUA52COMPAT)
--target_include_directories(luajit PRIVATE "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen" PUBLIC "vendor/luajit/src")
--if(WIN32)
--    target_sources(luajit PRIVATE "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.obj")
--else()
--    enable_language(ASM)
--    target_sources(luajit PRIVATE "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.s")
--    target_link_libraries(luajit ${CMAKE_DL_LIBS})
--endif()
--if(APPLE)
--    if(NOT CMAKE_HOST_SYSTEM_PROCESSOR STREQUAL "arm64")
--        target_compile_definitions(luajit-buildvm PRIVATE LUAJIT_ENABLE_GC64)
--        target_compile_definitions(luajit PRIVATE LUAJIT_ENABLE_GC64)
--    endif()
--endif()
--
- add_subdirectory(vendor/luabins)
- 
- ## libaegisub
-@@ -310,18 +106,18 @@ if(APPLE)
- else()
-     target_precompile_headers(libaegisub PRIVATE "libaegisub/lagi_pre.h")
- endif()
--target_link_libraries(libaegisub PRIVATE luajit luabins)
-+target_link_libraries(libaegisub PRIVATE luajit-5.1 luabins)
- 
- add_custom_command(
-     OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/default_config.cpp" "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/default_config.h"
-     DEPENDS "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/default_config_platform.json"
--    COMMAND luajit-minilua "${PROJECT_SOURCE_DIR}/tools/respack.lua" manifest.respack default_config.cpp default_config.h
-+    COMMAND luajit "${PROJECT_SOURCE_DIR}/tools/respack.lua" manifest.respack default_config.cpp default_config.h
-     WORKING_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc"
- )
- 
- add_custom_command(
-     OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/bitmap.cpp" "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/bitmap.h"
--    COMMAND luajit-minilua ../../tools/respack.lua manifest.respack "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/bitmap.cpp" "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/bitmap.h"
-+    COMMAND luajit ../../tools/respack.lua manifest.respack "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/bitmap.cpp" "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/bitmap.h"
-     WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/src/bitmaps
- )
- 
-@@ -496,7 +292,7 @@ add_executable(Aegisub WIN32
-     src/video_slider.cpp
-     src/visual_feature.cpp
- )
--target_link_libraries(Aegisub PRIVATE ${CMAKE_DL_LIBS} libaegisub luajit)
-+target_link_libraries(Aegisub PRIVATE ${CMAKE_DL_LIBS} libaegisub luajit-5.1)
- target_compile_definitions(Aegisub PRIVATE CMAKE_BUILD)
- target_include_directories(Aegisub PRIVATE "src/libresrc" "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc")
- if(APPLE)
-diff --git a/vendor/luabins/CMakeLists.txt b/vendor/luabins/CMakeLists.txt
-index 1fe1d2031..e2761527b 100644
---- a/vendor/luabins/CMakeLists.txt
-+++ b/vendor/luabins/CMakeLists.txt
-@@ -36,4 +36,4 @@ add_library(luabins STATIC
-     src/savebuffer.c
-     src/write.c
- )
--target_link_libraries(luabins PRIVATE luajit)
-\ No newline at end of file
-+target_link_libraries(luabins PRIVATE luajit-5.1)
-\ No newline at end of file
diff --git a/pkgs/by-name/ae/aegisub/0002-remove-git-version.patch b/pkgs/by-name/ae/aegisub/0002-remove-git-version.patch
new file mode 100644
index 000000000000..235312947c20
--- /dev/null
+++ b/pkgs/by-name/ae/aegisub/0002-remove-git-version.patch
@@ -0,0 +1,55 @@
+diff --git a/tools/version.sh b/tools/version.sh
+index 8df33e175..1f36fb4a0 100755
+--- a/tools/version.sh
++++ b/tools/version.sh
+@@ -3,20 +3,15 @@ srcdir="$2"
+ 
+ # If no git repo try to read from the existing git_version.h, for building from tarballs
+ version_h_path="${builddir}/git_version.h"
+-if ! test -d "${srcdir}/.git"; then
+   if test -f "${version_h_path}"; then
+-    while read line; do
+-      set -- $line
+-      export $2=$(echo $3 | sed 's/"//g')
+-    done < "${version_h_path}"
+-    if test x$BUILD_GIT_VERSION_NUMBER != x -a x$BUILD_GIT_VERSION_STRING != x; then
+-      exit 0
+-    else
+-      echo "invalid git_version.h"
+-      exit 2
+-    fi
++  while read line; do
++    set -- $line
++    export $2=$(echo $3 | sed 's/"//g')
++  done < "${version_h_path}"
++  if test x$BUILD_GIT_VERSION_NUMBER != x -a x$BUILD_GIT_VERSION_STRING != x; then
++    exit 0
+   else
+-    echo "git repo not found and no cached git_version.h"
++    echo "invalid git_version.h"
+     exit 2
+   fi
+ fi
+@@ -25,8 +20,8 @@ osx_bundle_sed_path="${builddir}/osx-bundle.sed"
+ last_svn_revision=6962
+ last_svn_hash="16cd907fe7482cb54a7374cd28b8501f138116be"
+ 
+-git_revision=$(expr $last_svn_revision + $(git rev-list --count $last_svn_hash..HEAD))
+-git_version_str=$(git describe --exact-match 2> /dev/null)
++git_revision=$(expr $last_svn_revision + 2744)
++git_version_str=""
+ installer_version='0.0.0'
+ resource_version='0, 0, 0'
+ if test x$git_version_str != x; then
+@@ -37,9 +32,8 @@ if test x$git_version_str != x; then
+     resource_version=$(echo $git_version_str | sed 's/\./, /g')
+   fi
+ else
+-  git_branch="$(git symbolic-ref HEAD 2> /dev/null)" || git_branch="(unnamed branch)"
+-  git_branch="${git_branch##refs/heads/}"
+-  git_hash=$(git rev-parse --short HEAD)
++  git_branch="feature_11"
++  git_hash="20caaabc0"
+ 
+   git_version_str="${git_revision}-${git_branch}-${git_hash}"
+   tagged_release=0
diff --git a/pkgs/by-name/ae/aegisub/0003-respack-unable-run.patch b/pkgs/by-name/ae/aegisub/0003-respack-unable-run.patch
new file mode 100644
index 000000000000..cbc646310a3b
--- /dev/null
+++ b/pkgs/by-name/ae/aegisub/0003-respack-unable-run.patch
@@ -0,0 +1,22 @@
+diff --git a/src/libresrc/meson.build b/src/libresrc/meson.build
+index dcecf7842..06f4591b3 100644
+--- a/src/libresrc/meson.build
++++ b/src/libresrc/meson.build
+@@ -13,7 +13,7 @@ endforeach
+ 
+ resrc = [
+     custom_target('bitmap.{cpp,h}',
+-                  command: [respack, '@INPUT@', '@OUTPUT@'],
++                  command: ['python3', respack, '@INPUT@', '@OUTPUT@'],
+                   input: files(bitmap_manifest),
+                   depend_files: bitmap_files,
+                   output: ['bitmap.cpp', 'bitmap.h'])
+@@ -45,7 +45,7 @@ foreach rfile : fs.read(resmanifest).strip().split('\n')
+ endforeach
+ 
+ resrc += custom_target('default_config.{cpp,h}',
+-                        command: [respack, '@INPUT0@', '@OUTPUT@'],
++                        command: ['python3', respack, '@INPUT0@', '@OUTPUT@'],
+                         input: [files(resmanifest)],
+                         depend_files: resmanifest_files,
+                         output: ['default_config.cpp', 'default_config.h'])
diff --git a/pkgs/by-name/ae/aegisub/0004-avisynth_wrap-mutex.patch b/pkgs/by-name/ae/aegisub/0004-avisynth_wrap-mutex.patch
new file mode 100644
index 000000000000..9cd0c77a4f6d
--- /dev/null
+++ b/pkgs/by-name/ae/aegisub/0004-avisynth_wrap-mutex.patch
@@ -0,0 +1,44 @@
+diff --git a/src/avisynth_wrap.cpp b/src/avisynth_wrap.cpp
+index 3473efd94..d350d2c39 100644
+--- a/src/avisynth_wrap.cpp
++++ b/src/avisynth_wrap.cpp
+@@ -76,6 +76,10 @@ AviSynthWrapper::AviSynthWrapper() try {
+ #undef _Lstr
+ #undef CONCATENATE
+ #else
++		#ifndef RTLD_DEEPBIND
++		#define RTLD_DEEPBIND   0x00008
++		#endif
++
+ 		hLib = dlopen(AVISYNTH_SO, RTLD_LAZY | RTLD_LOCAL | RTLD_DEEPBIND);
+ #endif
+
+diff --git a/src/avisynth_wrap.h b/src/avisynth_wrap.h
+index ece6fac63..eec0c2525 100644
+--- a/src/avisynth_wrap.h
++++ b/src/avisynth_wrap.h
+@@ -35,18 +35,18 @@
+ #ifdef WITH_AVISYNTH
+
+ #include <libaegisub/exception.h>
++#include <mutex>
+
+ class IScriptEnvironment;
+-namespace std { class mutex; }
+
+ class AviSynthWrapper {
+-	AviSynthWrapper(AviSynthWrapper const&);
++    AviSynthWrapper(AviSynthWrapper const&);
+ public:
+-	std::mutex& GetMutex() const;
+-	IScriptEnvironment *GetEnv() const;
++    std::mutex& GetMutex() const;
++    IScriptEnvironment *GetEnv() const;
+
+-	AviSynthWrapper();
+-	~AviSynthWrapper();
++    AviSynthWrapper();
++    ~AviSynthWrapper();
+ };
+
+ #endif
diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
index a6d7b5e90692..38cd37fd2f2d 100644
--- a/pkgs/by-name/ae/aegisub/package.nix
+++ b/pkgs/by-name/ae/aegisub/package.nix
@@ -1,52 +1,58 @@
 {
   lib,
-  alsa-lib,
-  boost,
-  cmake,
   config,
-  darwin,
-  expat,
+  stdenv,
   fetchFromGitHub,
+  fetchurl,
   fetchpatch,
+
+  meson,
+  cmake,
+  luajit,
+  ninja,
+  pkg-config,
+  intltool,
+  python3,
+  gettext,
+
+  dav1d,
+  expat,
   ffmpeg,
-  ffms,
   fftw,
-  fontconfig,
   freetype,
-  fribidi,
-  glib,
-  harfbuzz,
-  hunspell,
+  fontconfig,
+  iconv,
   icu,
-  intltool,
+  jansson,
+  libass,
   libGL,
   libGLU,
-  libX11,
-  libass,
-  libiconv,
-  libpulseaudio,
+  libpng,
   libuchardet,
-  luajit,
-  ninja,
-  openal,
-  pcre,
-  pkg-config,
-  portaudio,
-  stdenv,
-  which,
-  wrapGAppsHook3,
+  libX11,
   wxGTK,
   zlib,
-  # Boolean guard flags
+
   alsaSupport ? stdenv.isLinux,
+  alsa-lib,
   openalSupport ? true,
-  portaudioSupport ? true,
+  openal,
+  portaudioSupport ? false,
+  portaudio,
   pulseaudioSupport ? config.pulseaudio or stdenv.isLinux,
+  libpulseaudio,
   spellcheckSupport ? true,
-  useBundledLuaJIT ? false,
+  hunspell,
+
+  gst_all_1,
+  llvmPackages_15,
+  darwin,
 }:
 
 let
+  inherit (llvmPackages_15) stdenv;
+
+  inherit (darwin.stubs) setfile;
   inherit (darwin.apple_sdk.frameworks)
     AppKit
     Carbon
@@ -54,105 +60,230 @@ let
     CoreFoundation
     CoreText
     IOKit
-    OpenAL;
+    OpenAL
+    QuartzCore
+    AGL
+    OpenGL
+    Kernel
+    QTKit
+    AVFoundation
+    AVKit
+    ;
+
+  lua = luajit.override {
+    enable52Compat = true;
+    packageOverrides =
+      ps: with ps; [
+        luafilesystem
+        moonscript
+      ];
+  };
+
+  # from subprojects folder
+  bestsource = fetchFromGitHub {
+    owner = "vapoursynth";
+    repo = "bestsource";
+    rev = "ba1249c1f5443be6d0ec2be32490af5bbc96bf99";
+    hash = "sha256-9BnyRzF33otju3W503O18JuTyvp+hFxk6JMwrozKoZY=";
+    fetchSubmodules = true;
+  };
+
+  vapoursynth = fetchFromGitHub {
+    owner = "vapoursynth";
+    repo = "vapoursynth";
+    rev = "R59";
+    hash = "sha256-6w7GSC5ZNIhLpulni4sKq0OvuxHlTJRilBFGH5PQW8U=";
+    fetchSubmodules = true;
+  };
+
+  AviSynthPlus = fetchFromGitHub {
+    owner = "AviSynth";
+    repo = "AviSynthPlus";
+    rev = "v3.7.2";
+    hash = "sha256-PNIrDRJNKWEBPEKlCq0nE6UW0prVswE6mW+Fi4ROTAc=";
+    fetchSubmodules = true;
+  };
+
+  wxWidgets = fetchFromGitHub {
+    owner = "wxWidgets";
+    repo = "wxWidgets";
+    rev = "v3.1.7";
+    hash = "sha256-9qYPatpTT28H+fz77o7/Y3YVmiK0OCsiQT5QAYe93M0=";
+    fetchSubmodules = true;
+  };
+
+  ffms2 = fetchFromGitHub {
+    owner = "arch1t3cht";
+    repo = "ffms2";
+    rev = "f463e4cae01e57f130742ebc7594a926da9d7261";
+    hash = "sha256-tnFoVTr0dI+Kzl/Q70pXS9FAkgf2fy+XiGV0X5Tybr4=";
+    fetchSubmodules = true;
+  };
+
+  boost = fetchurl {
+    url = "https://boostorg.jfrog.io/artifactory/main/release/1.74.0/source/boost_1_74_0.tar.gz";
+    hash = "sha256-r/8205KIUSC8rAeRSMF30fb3cw7D1HIzqlGwr6TblKU=";
+  };
+
+  gtest = fetchurl {
+    url = "https://github.com/google/googletest/archive/release-1.8.1.zip";
+    hash = "sha256-kngnwYPQFzTMXP74Xg/z9akv/mGI4NGOkJxe/r8ooMc=";
+  };
+
+  gtest_patch = fetchurl {
+    url = "https://wrapdb.mesonbuild.com/v1/projects/gtest/1.8.1/1/get_zip";
+    hash = "sha256-959f1G4JUHs/LgmlHqbrIAIO/+VDM19a7lnzDMjRWAU=";
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aegisub";
-  version = "3.3.3";
+  version = "11";
 
   src = fetchFromGitHub {
-    owner = "wangqr";
-    repo = "aegisub";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-oKhLv81EFudrJaaJ2ga3pVh4W5Hd2YchpjsoYoqRm78=";
+    owner = "arch1t3cht";
+    repo = "Aegisub";
+    rev = "feature_${finalAttrs.version}";
+    hash = "sha256-yEXDwne+wros0WjOwQbvMIXk0UXV5TOoV/72K12vi/c=";
   };
 
   nativeBuildInputs = [
+    meson
     cmake
-    intltool
-    luajit
+    lua
     ninja
     pkg-config
-    which
-    wrapGAppsHook3
-    wxGTK
+    intltool
+    python3
+    gettext
   ];
 
-  buildInputs = [
-    boost
-    expat
-    ffmpeg
-    ffms
-    fftw
-    fontconfig
-    freetype
-    fribidi
-    glib
-    harfbuzz
-    icu
-    libGL
-    libGLU
-    libX11
-    libass
-    libiconv
-    libuchardet
-    pcre
-    wxGTK
-    zlib
-  ]
-  ++ lib.optionals alsaSupport [ alsa-lib ]
-  ++ lib.optionals openalSupport [
-    (if stdenv.isDarwin then OpenAL else openal)
-  ]
-  ++ lib.optionals portaudioSupport [ portaudio ]
-  ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
-  ++ lib.optionals spellcheckSupport [ hunspell ]
-  ++ lib.optionals stdenv.isDarwin [
-    AppKit
-    Carbon
-    Cocoa
-    CoreFoundation
-    CoreText
-    IOKit
-  ];
+  buildInputs =
+    [
+      dav1d
+      expat
+      ffmpeg
+      fftw
+      freetype
+      fontconfig
+      iconv
+      icu
+      jansson
+      libass
+      libGL
+      libGLU
+      libpng
+      libuchardet
+      libX11
+      zlib
+    ]
+    ++ lib.optionals alsaSupport [ alsa-lib ]
+    ++ lib.optionals openalSupport [ openal ]
+    ++ lib.optionals portaudioSupport [ portaudio ]
+    ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
+    ++ lib.optionals spellcheckSupport [ hunspell ]
+    ++ lib.optionals (!stdenv.isDarwin) [ wxGTK ]
+    ++ lib.optionals stdenv.isDarwin [
+      AppKit
+      Carbon
+      Cocoa
+      CoreFoundation
+      CoreText
+      IOKit
+      OpenAL
+      QuartzCore
 
-  hardeningDisable = [
-    "bindnow"
-    "relro"
-  ];
+      # wxWidgets
+      gst_all_1.gst-plugins-base
+      gst_all_1.gstreamer
+      setfile
+      Kernel
+      QTKit
+      AVFoundation
+      AVKit
+    ];
 
   patches = [
+    # Replace bestaudiosource with bestscore
     (fetchpatch {
-      name = "move-iconv-include-to-charset_conv.h.patch";
-      url = "https://github.com/arch1t3cht/Aegisub/commit/b8f4c98c4cbc698e4adbba302c2dc328fe193435.patch";
-      hash = "sha256-dCm/VG+8yK7qWKWF4Ew/M2hbbAC/d3hiuRglR9BvWtw=";
+      name = "0001-bas-to-bs.patch";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/0001-bas-to-bs.patch?h=aegisub-arch1t3cht&id=bbbea73953858fc7bf2775a0fb92cec49afb586c";
+      hash = "sha256-T0Msa8rpE3Qo++Tq6J/xdsDX9f1vVIj/b9rR/iuIGK4=";
     })
-  ] ++ lib.optionals (!useBundledLuaJIT) [
-    ./000-remove-bundled-luajit.patch
+    # Fix unable to generate git_version.h
+    ./0002-remove-git-version.patch
+    # Fix meson unable exec python respack
+    ./0003-respack-unable-run.patch
+    # Fix avisynth_wrap build error on MacOS
+    ./0004-avisynth_wrap-mutex.patch
   ];
 
-  # error: unknown type name 'NSUInteger'
-  postPatch = ''
-    substituteInPlace src/dialog_colorpicker.cpp \
-      --replace "NSUInteger" "size_t"
-  '';
+  mesonBuildType = "release";
+  dontUseCmakeConfigure = true;
 
-  env = {
-    NIX_CFLAGS_COMPILE = "-I${lib.getDev luajit}/include";
-    NIX_CFLAGS_LINK = "-L${lib.getLib luajit}/lib";
-  };
+  mesonFlags = [
+    "--force-fallback-for=ffms2"
+    (lib.mesonOption "default_library" "static")
+    (lib.mesonBool "local_boost" true)
+
+    (lib.mesonOption "default_audio_output" "auto")
+    (lib.mesonEnable "alsa" alsaSupport)
+    (lib.mesonEnable "openal" openalSupport)
+    (lib.mesonEnable "libpulse" pulseaudioSupport)
+    (lib.mesonEnable "portaudio" portaudioSupport)
+    (lib.mesonEnable "directsound" false)
+    (lib.mesonEnable "xaudio2" false)
 
-  preConfigure = ''
-    export FORCE_GIT_VERSION=${finalAttrs.version}
-  '';
+    (lib.mesonEnable "ffms2" true)
+    (lib.mesonEnable "avisynth" true)
+    (lib.mesonEnable "bestsource" true)
+    (lib.mesonEnable "vapoursynth" true)
+
+    (lib.mesonEnable "fftw3" true)
+    (lib.mesonEnable "uchardet" true)
+    (lib.mesonEnable "csri" true)
+    (lib.mesonEnable "hunspell" spellcheckSupport)
+  ];
 
-  cmakeBuildDir = "build-directory";
+  preConfigure =
+    ''
+      cp -r --no-preserve=mode ${bestsource} subprojects/bestsource
+      cp -r --no-preserve=mode ${AviSynthPlus} subprojects/avisynth
+      cp -r --no-preserve=mode ${vapoursynth} subprojects/vapoursynth
+      cp -r --no-preserve=mode ${ffms2} subprojects/ffms2
+      sed -i '28i\#include <string>' subprojects/bestsource/src/videosource.h
 
-  strictDeps = true;
+      mkdir subprojects/packagecache
+      cp -r --no-preserve=mode ${gtest} subprojects/packagecache/gtest-1.8.1.zip
+      cp -r --no-preserve=mode ${gtest_patch} subprojects/packagecache/gtest-1.8.1-1-wrap.zip
+      cp -r --no-preserve=mode ${boost} subprojects/packagecache/boost_1_74_0.tar.gz
+
+      meson subprojects packagefiles --apply bestsource
+      meson subprojects packagefiles --apply avisynth
+      meson subprojects packagefiles --apply vapoursynth
+      meson subprojects packagefiles --apply ffms2
+    ''
+    + lib.optionalString stdenv.isDarwin ''
+      cp -r --no-preserve=mode ${wxWidgets} subprojects/wxWidgets
+      meson subprojects packagefiles --apply wxWidgets
+      substituteInPlace subprojects/wxWidgets/configure --replace \
+        'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
+      substituteInPlace subprojects/wxWidgets/configure --replace \
+        'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
+      substituteInPlace subprojects/wxWidgets/configure --replace \
+        /usr /no-such-path
+      substituteInPlace subprojects/wxWidgets/configure --replace \
+        'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' \
+        'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
+      substituteInPlace subprojects/wxWidgets/configure --replace \
+        "-framework System" "-lSystem"
+      substituteInPlace subprojects/wxWidgets/build/cmake/files.cmake --replace \
+        "wx/thrimpl.cpp" ""
+      meson subprojects packagefiles --apply wxWidgets
+    '';
 
   meta = {
-    homepage = "https://github.com/wangqr/Aegisub";
-    description = "Advanced subtitle editor; wangqr's fork";
+    homepage = "https://github.com/arch1t3cht/Aegisub";
+    description = "An advanced subtitle editor; arch1t3cht's fork";
     longDescription = ''
       Aegisub is a free, cross-platform open source tool for creating and
       modifying subtitles. Aegisub makes it quick and easy to time subtitles to
@@ -161,11 +292,13 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     # The Aegisub sources are itself BSD/ISC, but they are linked against GPL'd
     # softwares - so the resulting program will be GPL
-    license = with lib.licenses; [
-      bsd3
-    ];
+    license = with lib.licenses; [ bsd3 ];
     mainProgram = "aegisub";
-    maintainers = with lib.maintainers; [ AndersonTorres wegank ];
+    maintainers = with lib.maintainers; [
+      AndersonTorres
+      wegank
+      hobr
+    ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6019a3aa0412..5f1fec3776a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1541,8 +1541,7 @@ with pkgs;
   aefs = callPackage ../tools/filesystems/aefs { };
 
   aegisub = callPackage ../by-name/ae/aegisub/package.nix ({
-    boost = boost179;
-    luajit = luajit.override { enable52Compat = true; };
+    ffmpeg = ffmpeg;
     wxGTK = wxGTK32;
   } // (config.aegisub or {}));
 

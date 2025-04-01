From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/72] Enable wfs fuse (#14)
Date: Tue, 01 Apr 2025 12:36:44 +0000
Message-ID: <395161.patch.1545100eafaf@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/1545100eafafd467275486940d403de4b01b8a1c
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #5
---
 .github/workflows/build.yml |  14 ++-
 CMakeLists.txt              |   4 +-
 CMakePresets.json           |   3 +-
 README.md                   |   3 +
 cmake/FindFUSE.cmake        |  34 ++++++
 wfs-fuse/CMakeLists.txt     |  23 ++--
 wfs-fuse/src/main.cpp       | 238 ++++++++++++++++++++++++++++++++++++
 wfs-fuse/src/wfs-fuse.cpp   | 238 ------------------------------------
 wfslib                      |   2 +-
 9 files changed, 307 insertions(+), 252 deletions(-)
 create mode 100644 cmake/FindFUSE.cmake
 create mode 100644 wfs-fuse/src/main.cpp
 delete mode 100644 wfs-fuse/src/wfs-fuse.cpp

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index bb2932d85e8e..23a772df66cd 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -39,7 +39,7 @@ jobs:
         vcpkgJsonGlob: 'vcpkg.json'
 
     - name: Install requirements
-      run: sudo apt install gcc-11 g++-11
+      run: sudo apt install gcc-11 g++-11 libfuse-dev
       if: matrix.platform == 'ubuntu-latest'
 
     - name: Set compiler
@@ -65,13 +65,19 @@ jobs:
       with:
         name: wfs-file-injector-${{matrix.release_name}}
         path: build/${{matrix.configure_preset}}/wfs-file-injector/Release
+    - name: Upload wfs-fuse
+      uses: actions/upload-artifact@v2
+      with:
+        name: wfs-fuse-${{matrix.release_name}}
+        path: build/${{matrix.configure_preset}}/wfs-extract/Release
+      if: matrix.platform != 'windows-latest'
 
     - name: Prepare Release Windows
       run: powershell Compress-Archive -Path build\${{matrix.configure_preset}}\wfs-file-injector\Release\wfs-file-injector.exe, build\${{matrix.configure_preset}}\wfs-extract\Release\wfs-extract.exe -DestinationPath wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
-      if: matrix.platform == 'windows-latest'
+      if: startsWith(github.ref, 'refs/tags/') && matrix.platform == 'windows-latest'
     - name: Prepare Release Linux
-      run: zip -r -j wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip build/${{matrix.configure_preset}}/wfs-file-injector/Release/wfs-file-injector build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-extract
-      if: startsWith(github.ref, 'refs/tags/') && matrix.platform != 'windows-latest'
+      run: zip -r -j wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip build/${{matrix.configure_preset}}/wfs-file-injector/Release/wfs-file-injector build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-extract build/${{matrix.configure_preset}}/wfs-fuse/Release/wfs-fuse
+      if: startsWith(github.ref, 'refs/tags/') && matrix.platform == 'ubuntu-latest'
 
     - name: Release
       uses: softprops/action-gh-release@v1
diff --git a/CMakeLists.txt b/CMakeLists.txt
index 707f8c1717f2..688b8660fbed 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -6,4 +6,6 @@ add_subdirectory(wfslib)
 
 add_subdirectory(wfs-extract)
 add_subdirectory(wfs-file-injector)
-#add_subdirectory(wfs-fuse)
+if(NOT WIN32)
+    add_subdirectory(wfs-fuse)
+endif()
diff --git a/CMakePresets.json b/CMakePresets.json
index 6afd2ee9a7d6..6736eed8afe5 100644
--- a/CMakePresets.json
+++ b/CMakePresets.json
@@ -14,7 +14,8 @@
       "toolchainFile": "${sourceDir}/vcpkg/scripts/buildsystems/vcpkg.cmake",
       "binaryDir": "${sourceDir}/build/${presetName}",
       "cacheVariables": {
-        "CMAKE_TOOLCHAIN_FILE": "${sourceDir}/vcpkg/scripts/buildsystems/vcpkg.cmake"
+        "CMAKE_TOOLCHAIN_FILE": "${sourceDir}/vcpkg/scripts/buildsystems/vcpkg.cmake",
+        "CMAKE_MODULE_PATH": "${sourceDir}/cmake"
       }
     },
     {
diff --git a/README.md b/README.md
index 43289ccbd836..89890fd10dae 100644
--- a/README.md
+++ b/README.md
@@ -97,6 +97,9 @@ Requirements:
 * CMake 3.20+
 * Ninja
 
+Additional requirements for wfs-fuse: (Linux/MacOS only)
+* libfuse
+
 To build:
 ```
 git clone https://github.com/koolkdev/wfs-tools.git
diff --git a/cmake/FindFUSE.cmake b/cmake/FindFUSE.cmake
new file mode 100644
index 000000000000..12a9fca1354c
--- /dev/null
+++ b/cmake/FindFUSE.cmake
@@ -0,0 +1,34 @@
+# Find the FUSE includes and library
+#
+#  FUSE_INCLUDE_DIR - where to find fuse.h, etc.
+#  FUSE_LIBRARIES   - List of libraries when using FUSE.
+#  FUSE_FOUND       - True if FUSE lib is found.
+
+# check if already in cache, be silent
+IF (FUSE_INCLUDE_DIR)
+    SET (FUSE_FIND_QUIETLY TRUE)
+ENDIF (FUSE_INCLUDE_DIR)
+
+# find includes
+FIND_PATH (FUSE_INCLUDE_DIR fuse.h
+        /usr/local/include/osxfuse
+        /usr/local/include
+        /usr/include
+        )
+
+# find lib
+if (APPLE)
+    SET(FUSE_NAMES libosxfuse.dylib fuse)
+else (APPLE)
+    SET(FUSE_NAMES fuse)
+endif (APPLE)
+FIND_LIBRARY(FUSE_LIBRARIES
+        NAMES ${FUSE_NAMES}
+        PATHS /lib64 /lib /usr/lib64 /usr/lib /usr/local/lib64 /usr/local/lib /usr/lib/x86_64-linux-gnu
+        )
+
+include ("FindPackageHandleStandardArgs")
+find_package_handle_standard_args ("FUSE" DEFAULT_MSG
+        FUSE_INCLUDE_DIR FUSE_LIBRARIES)
+
+mark_as_advanced (FUSE_INCLUDE_DIR FUSE_LIBRARIES)
diff --git a/wfs-fuse/CMakeLists.txt b/wfs-fuse/CMakeLists.txt
index b6ddd1bd4475..ebc1de10b37b 100644
--- a/wfs-fuse/CMakeLists.txt
+++ b/wfs-fuse/CMakeLists.txt
@@ -1,21 +1,30 @@
 project(wfs-fuse VERSION 1.0.0 LANGUAGES CXX)
 
-add_executable(wfs-fuse src/wfs-fuse.cpp)
+find_package(FUSE)
+if(NOT FUSE_FOUND)
+    message(WARNING "fuse not found, not building wfs-fuse")
+    return()
+endif()
+
+add_executable(${PROJECT_NAME} src/main.cpp)
 
 target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_20)
 target_compile_options(${PROJECT_NAME} PRIVATE
   $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
-  $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror>
+  $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror  -D_FILE_OFFSET_BITS=64>
 )
 
+if(BUILD_STATIC AND MSVC)
+    set_property(TARGET ${PROJECT_NAME} PROPERTY
+        MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
+endif()
+
 get_property(wfs_include_dirs TARGET wfslib PROPERTY INCLUDE_DIRECTORIES)
 
-target_include_directories(wfs-fuse PRIVATE ${wfs_include_dirs})
+target_include_directories(${PROJECT_NAME} PRIVATE ${wfs_include_dirs})
 
-target_link_libraries(wfs-fuse
+target_link_libraries(${PROJECT_NAME}
     PRIVATE
         wfslib
+        ${FUSE_LIBRARIES}
 )
-
-if 
-target_link_libraries(myLib -static-libgcc -static-libstdc++)
diff --git a/wfs-fuse/src/main.cpp b/wfs-fuse/src/main.cpp
new file mode 100644
index 000000000000..791c11e49ade
--- /dev/null
+++ b/wfs-fuse/src/main.cpp
@@ -0,0 +1,238 @@
+#define FUSE_USE_VERSION 31
+
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <fuse.h>
+#include <stddef.h>
+#include <stdio.h>
+#include <string.h>
+#include <wfslib/wfslib.h>
+#include <mutex>
+#include <string>
+
+static std::shared_ptr<Wfs> wfs;
+
+struct locked_stream {
+  std::unique_ptr<File::stream> stream;
+  std::mutex lock;
+};
+
+static int wfs_getattr(const char* path, struct stat* stbuf) {
+  memset(stbuf, 0, sizeof(struct stat));
+
+  auto item = wfs->GetObject(path);
+  if (!item)
+    return -ENOENT;
+  if (item->IsDirectory()) {
+    stbuf->st_mode = S_IFDIR | 0755;
+    stbuf->st_nlink = 2 + std::dynamic_pointer_cast<Directory>(item)->Size();
+  } else if (item->IsLink()) {
+    stbuf->st_mode = S_IFLNK | 0777;
+    stbuf->st_nlink = 1;
+    stbuf->st_size = 0;  // TODO
+  } else if (item->IsFile()) {
+    stbuf->st_mode = S_IFREG | 0444;
+    stbuf->st_nlink = 1;
+    stbuf->st_size = std::dynamic_pointer_cast<File>(item)->Size();
+  } else {
+    // Should not happen
+    return -ENOENT;
+  }
+
+  return 0;
+}
+
+static int wfs_readdir(const char* path, void* buf, fuse_fill_dir_t filler, off_t offset, struct fuse_file_info* fi) {
+  (void)offset;
+  (void)fi;
+
+  auto item = wfs->GetObject(path);
+  if (!item || !item->IsDirectory())
+    return -ENOENT;
+
+  filler(buf, ".", NULL, 0);
+  filler(buf, "..", NULL, 0);
+
+  for (auto subitem : *std::dynamic_pointer_cast<Directory>(item)) {
+    filler(buf, subitem->GetName().c_str(), NULL, 0);
+  }
+
+  return 0;
+}
+
+static int wfs_open(const char* path, struct fuse_file_info* fi) {
+  auto item = wfs->GetObject(path);
+  if (!item->IsFile())
+    return -ENOENT;
+
+  if ((fi->flags & O_ACCMODE) != O_RDONLY)
+    return -EACCES;
+
+  fi->fh = reinterpret_cast<uint64_t>(
+      new locked_stream{std::unique_ptr<File::stream>(new File::stream(std::dynamic_pointer_cast<File>(item))), {}});
+
+  return 0;
+}
+
+static int wfs_release(const char* path, struct fuse_file_info* fi) {
+  (void)path;
+
+  delete reinterpret_cast<locked_stream*>(fi->fh);
+  return 0;
+}
+
+static int wfs_read(const char* path, char* buf, size_t size, off_t offset, struct fuse_file_info* fi) {
+  (void)path;
+
+  auto stream = reinterpret_cast<locked_stream*>(fi->fh);
+  std::lock_guard<std::mutex> guard(stream->lock);
+
+  stream->stream->seekg(offset, stream->stream->beg);
+  stream->stream->read(buf, size);
+
+  return static_cast<int>(stream->stream->gcount());
+}
+
+int wfs_readlink(const char* path, [[maybe_unused]] char* buf, [[maybe_unused]] size_t size) {
+  // TODO
+  auto item = wfs->GetObject(path);
+  if (!item || !item->IsLink())
+    return -ENOENT;
+
+  // TODO
+  return -ENOENT;
+}
+
+static const char* usage =
+    "usage: wfs-fuse <device_file> <mountpoint> --otp <otp_path> [--seeprom <seeprom_path>] [--usb] [--mlc] [fuse "
+    "options]\n"
+    "\n"
+    "options:\n"
+    "    --help|-h              print this help message\n"
+    "    --otp <path>           otp file\n"
+    "    --seeprom <path>       seeprom file (required if usb)\n"
+    "    --usb                  device is usb (default)\n"
+    "    --mlc                  device is mlc\n"
+    "    -d   -o debug          enable debug output (implies -f)\n"
+    "    -o default_permissions check access permission instead the operation system\n"
+    "    -o allow_other         allow access to the mount for all users\n"
+    "    -f                     foreground operation\n"
+    "    -s                     disable multi-threaded operation\n"
+    "\n";
+
+struct wfs_param {
+  char* file;
+  char* otp;
+  char* seeprom;
+  int is_usb;
+  int is_mlc;
+  int is_help;
+};
+
+#define WFS_OPT(t, p) \
+  { t, offsetof(struct wfs_param, p), 1 }
+
+static const struct fuse_opt wfs_opts[] = {WFS_OPT("--otp %s", otp),
+                                           WFS_OPT("--seeprom %s", seeprom),
+                                           WFS_OPT("--usb", is_usb),
+                                           WFS_OPT("--mlc", is_mlc),
+                                           FUSE_OPT_KEY("-h", 0),
+                                           FUSE_OPT_KEY("--help", 0),
+                                           FUSE_OPT_END};
+
+static int wfs_process_arg(void* data, const char* arg, int key, struct fuse_args* outargs) {
+  struct wfs_param* param = static_cast<wfs_param*>(data);
+
+  (void)outargs;
+  (void)arg;
+
+  switch (key) {
+    case 0:
+      param->is_help = 1;
+      fprintf(stderr, "%s", usage);
+      return fuse_opt_add_arg(outargs, "-ho");
+
+    case FUSE_OPT_KEY_NONOPT:
+      if (!param->file) {
+        param->file = strdup(arg);
+        return 0;
+      }
+      return 1;
+    default:
+      return 1;
+  }
+}
+
+int main(int argc, char* argv[]) {
+  struct fuse_args args = FUSE_ARGS_INIT(argc, argv);
+  struct wfs_param param = {NULL, NULL, NULL, 0, 0, 0};
+
+  if (argc < 3) {
+    fprintf(stderr, "%s", usage);
+    return 1;
+  }
+  if (fuse_opt_parse(&args, &param, wfs_opts, wfs_process_arg)) {
+    printf("failed to parse option\n");
+    return 1;
+  }
+
+  if (param.is_help) {
+    return 0;
+  }
+  if (!param.otp) {
+    printf("Missing otp file (--otp)\n");
+    return 1;
+  }
+  if (!param.is_mlc && !param.seeprom) {
+    printf("Missing seeprom file (--seeprom)\n");
+    return 1;
+  }
+  if (param.is_usb && param.is_mlc) {
+    printf("Can't specify both --mlc and --usb\n");
+    return 1;
+  }
+
+  try {
+    std::vector<std::byte> key;
+    std::unique_ptr<OTP> otp;
+    // open otp
+    try {
+      otp.reset(OTP::LoadFromFile(param.otp));
+    } catch (std::exception& e) {
+      std::cerr << "Failed to open OTP: " << e.what() << std::endl;
+      return 1;
+    }
+
+    if (param.is_mlc) {
+      // mlc
+      key = otp->GetMLCKey();
+    } else {
+      // usb
+      std::unique_ptr<SEEPROM> seeprom;
+      try {
+        seeprom.reset(SEEPROM::LoadFromFile(param.seeprom));
+      } catch (std::exception& e) {
+        std::cerr << "Failed to open SEEPROM: " << e.what() << std::endl;
+        return 1;
+      }
+      key = seeprom->GetUSBKey(*otp);
+    }
+    auto device = std::make_shared<FileDevice>(param.file, 9);
+    Wfs::DetectDeviceSectorSizeAndCount(device, key);
+    wfs.reset(new Wfs(device, key));
+  } catch (std::exception& e) {
+    std::cerr << "Error: " << e.what() << std::endl;
+    return 1;
+  }
+
+  struct fuse_operations wfs_oper = {};
+  wfs_oper.getattr = wfs_getattr;
+  wfs_oper.readdir = wfs_readdir;
+  wfs_oper.open = wfs_open;
+  wfs_oper.release = wfs_release;
+  wfs_oper.read = wfs_read;
+  wfs_oper.readlink = wfs_readlink;
+
+  return fuse_main(args.argc, args.argv, &wfs_oper, NULL);
+}
diff --git a/wfs-fuse/src/wfs-fuse.cpp b/wfs-fuse/src/wfs-fuse.cpp
deleted file mode 100644
index 19dc0eefbdb8..000000000000
--- a/wfs-fuse/src/wfs-fuse.cpp
+++ /dev/null
@@ -1,238 +0,0 @@
-#define FUSE_USE_VERSION 31
-
-#include <assert.h>
-#include <errno.h>
-#include <fcntl.h>
-#include <fuse.h>
-#include <stddef.h>
-#include <stdio.h>
-#include <string.h>
-#include <wfslib/wfslib.h>
-#include <mutex>
-#include <string>
-
-static std::shared_ptr<Wfs> wfs;
-
-struct locked_stream {
-  std::unique_ptr<File::stream> stream;
-  std::mutex lock;
-};
-
-static int wfs_getattr(const char* path, struct stat* stbuf) {
-  memset(stbuf, 0, sizeof(struct stat));
-
-  auto item = wfs->GetObject(path);
-  if (!item)
-    return -ENOENT;
-  if (item->IsDirectory()) {
-    stbuf->st_mode = S_IFDIR | 0755;
-    stbuf->st_nlink = 2 + std::dynamic_pointer_cast<Directory>(item)->Size();
-  } else if (item->IsLink()) {
-    stbuf->st_mode = S_IFLNK | 0777;
-    stbuf->st_nlink = 1;
-    stbuf->st_size = 0;  // TODO
-  } else if (item->IsFile()) {
-    stbuf->st_mode = S_IFREG | 0444;
-    stbuf->st_nlink = 1;
-    stbuf->st_size = std::dynamic_pointer_cast<File>(item)->Size();
-  } else {
-    // Should not happen
-    return -ENOENT;
-  }
-
-  return 0;
-}
-
-static int wfs_readdir(const char* path, void* buf, fuse_fill_dir_t filler, off_t offset, struct fuse_file_info* fi) {
-  (void)offset;
-  (void)fi;
-
-  auto item = wfs->GetObject(path);
-  if (!item || !item->IsDirectory())
-    return -ENOENT;
-
-  filler(buf, ".", NULL, 0);
-  filler(buf, "..", NULL, 0);
-
-  for (auto subitem : *std::dynamic_pointer_cast<Directory>(item)) {
-    filler(buf, subitem->GetName().c_str(), NULL, 0);
-  }
-
-  return 0;
-}
-
-static int wfs_open(const char* path, struct fuse_file_info* fi) {
-  auto item = wfs->GetObject(path);
-  if (!item->IsFile())
-    return -ENOENT;
-
-  if ((fi->flags & O_ACCMODE) != O_RDONLY)
-    return -EACCES;
-
-  fi->fh = reinterpret_cast<uint64_t>(
-      new locked_stream{std::unique_ptr<File::stream>(new File::stream(std::dynamic_pointer_cast<File>(item)))});
-
-  return 0;
-}
-
-static int wfs_release(const char* path, struct fuse_file_info* fi) {
-  (void)path;
-
-  delete reinterpret_cast<locked_stream*>(fi->fh);
-  return 0;
-}
-
-static int wfs_read(const char* path, char* buf, size_t size, off_t offset, struct fuse_file_info* fi) {
-  (void)path;
-
-  auto stream = reinterpret_cast<locked_stream*>(fi->fh);
-  std::lock_guard<std::mutex> guard(stream->lock);
-
-  stream->stream->seekg(offset, stream->stream->beg);
-  stream->stream->read(buf, size);
-
-  return static_cast<int>(stream->stream->gcount());
-}
-
-int wfs_readlink(const char* path, char* buf, size_t size) {
-  // TODO
-  auto item = wfs->GetObject(path);
-  if (!item || !item->IsLink())
-    return -ENOENT;
-
-  // TODO
-  return -ENOENT;
-}
-
-static const char* usage =
-    "usage: wfs-fuse <device_file> <mountpoint> --otp <otp_path> [--seeprom <seeprom_path>] [--usb] [--mlc] [fuse "
-    "options]\n"
-    "\n"
-    "options:\n"
-    "    --help|-h              print this help message\n"
-    "    --otp <path>           otp file\n"
-    "    --seeprom <path>       seeprom file (required if usb)\n"
-    "    --usb                  device is usb (default)\n"
-    "    --mlc                  device is mlc\n"
-    "    -d   -o debug          enable debug output (implies -f)\n"
-    "    -o default_permissions check access permission instead the operation system\n"
-    "    -o allow_other         allow access to the mount for all users\n"
-    "    -f                     foreground operation\n"
-    "    -s                     disable multi-threaded operation\n"
-    "\n";
-
-struct wfs_param {
-  char* file;
-  char* otp;
-  char* seeprom;
-  int is_usb;
-  int is_mlc;
-  int is_help;
-};
-
-#define WFS_OPT(t, p) \
-  { t, offsetof(struct wfs_param, p), 1 }
-
-static const struct fuse_opt wfs_opts[] = {WFS_OPT("--otp %s", otp),
-                                           WFS_OPT("--seeprom %s", seeprom),
-                                           WFS_OPT("--usb", is_usb),
-                                           WFS_OPT("--mlc", is_mlc),
-                                           FUSE_OPT_KEY("-h", 0),
-                                           FUSE_OPT_KEY("--help", 0),
-                                           FUSE_OPT_END};
-
-static int wfs_process_arg(void* data, const char* arg, int key, struct fuse_args* outargs) {
-  struct wfs_param* param = static_cast<wfs_param*>(data);
-
-  (void)outargs;
-  (void)arg;
-
-  switch (key) {
-    case 0:
-      param->is_help = 1;
-      fprintf(stderr, "%s", usage);
-      return fuse_opt_add_arg(outargs, "-ho");
-
-    case FUSE_OPT_KEY_NONOPT:
-      if (!param->file) {
-        param->file = strdup(arg);
-        return 0;
-      }
-      return 1;
-    default:
-      return 1;
-  }
-}
-
-int main(int argc, char* argv[]) {
-  struct fuse_args args = FUSE_ARGS_INIT(argc, argv);
-  struct wfs_param param = {NULL, NULL, NULL, 0, 0, 0};
-
-  if (argc < 3) {
-    fprintf(stderr, "%s", usage);
-    return 1;
-  }
-  if (fuse_opt_parse(&args, &param, wfs_opts, wfs_process_arg)) {
-    printf("failed to parse option\n");
-    return 1;
-  }
-
-  if (param.is_help) {
-    return 0;
-  }
-  if (!param.otp) {
-    printf("Missing otp file (--otp)\n");
-    return 1;
-  }
-  if (!param.is_mlc && !param.seeprom) {
-    printf("Missing seeprom file (--seeprom)\n");
-    return 1;
-  }
-  if (param.is_usb && param.is_mlc) {
-    printf("Can't specify both --mlc and --usb\n");
-    return 1;
-  }
-
-  try {
-    std::vector<std::byte> key;
-    std::unique_ptr<OTP> otp;
-    // open otp
-    try {
-      otp.reset(OTP::LoadFromFile(param.otp));
-    } catch (std::exception& e) {
-      std::cerr << "Failed to open OTP: " << e.what() << std::endl;
-      return 1;
-    }
-
-    if (param.is_mlc) {
-      // mlc
-      key = otp->GetMLCKey();
-    } else {
-      // usb
-      std::unique_ptr<SEEPROM> seeprom;
-      try {
-        seeprom.reset(SEEPROM::LoadFromFile(param.seeprom));
-      } catch (std::exception& e) {
-        std::cerr << "Failed to open SEEPROM: " << e.what() << std::endl;
-        return 1;
-      }
-      key = seeprom->GetUSBKey(*otp);
-    }
-    auto device = std::make_shared<FileDevice>(param.file, 9);
-    Wfs::DetectDeviceSectorSizeAndCount(device, key);
-    wfs.reset(new Wfs(device, key));
-  } catch (std::exception& e) {
-    std::cerr << "Error: " << e.what() << std::endl;
-    return 1;
-  }
-
-  struct fuse_operations wfs_oper = {0};
-  wfs_oper.getattr = wfs_getattr;
-  wfs_oper.readdir = wfs_readdir;
-  wfs_oper.open = wfs_open;
-  wfs_oper.release = wfs_release;
-  wfs_oper.read = wfs_read;
-  wfs_oper.readlink = wfs_readlink;
-
-  return fuse_main(args.argc, args.argv, &wfs_oper, NULL);
-}
diff --git a/wfslib b/wfslib
index 76bab411147e..c6ae08a7bbe9 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 76bab411147e9d1715da65144d3ee698e2fe6f01
+Subproject commit c6ae08a7bbe991cb4f46a2287387be309d1100a6

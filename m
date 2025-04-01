From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/72] Refactor error handling (#24)
Date: Tue, 01 Apr 2025 12:36:54 +0000
Message-ID: <395161.patch.b651f087b67c@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/b651f087b67c307467098b6befc9a05540bbd93f
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't fail on entire directory if it contains a corrupted entry, give better information on corruptions.
Update to C++23.
---
 .github/workflows/build.yml      | 189 +++++++++++++++----------------
 README.md                        |   2 +-
 vcpkg.json                       |   1 -
 wfs-extract/CMakeLists.txt       |   2 +-
 wfs-extract/src/main.cpp         |  18 +--
 wfs-file-injector/CMakeLists.txt |   2 +-
 wfs-fuse/CMakeLists.txt          |   2 +-
 wfs-fuse/src/main.cpp            |   4 +-
 wfs-info/CMakeLists.txt          |   2 +-
 wfs-info/src/main.cpp            |  56 +++++----
 wfslib                           |   2 +-
 11 files changed, 138 insertions(+), 142 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 7c2b18d65575..16b253b16ce1 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -4,112 +4,111 @@ on:
   push:
   schedule:
     # Every week
-    - cron: '0 0 * * 0'
+    - cron: "0 0 * * 0"
 
 jobs:
   build:
     strategy:
       matrix:
-        platform: [ubuntu-latest, windows-latest, macos-latest]
+        platform: [ubuntu-latest, windows-latest, macos-13]
         include:
           - platform: ubuntu-latest
-            configure_preset: 'static'
-            build_preset: 'static-release'
-            release_name: 'linux-x86-64'
-            cc: 'gcc-11'
-            cxx: 'g++-11'
+            configure_preset: "static"
+            build_preset: "static-release"
+            release_name: "linux-x86-64"
+            cc: "gcc-13"
+            cxx: "g++-13"
 
           - platform: windows-latest
-            configure_preset: 'windows-static'
-            build_preset: 'windows-static-release'
-            release_name: 'windows-x64'
+            configure_preset: "windows-static"
+            build_preset: "windows-static-release"
+            release_name: "windows-x64"
 
-          - platform: macos-latest
-            configure_preset: 'default'
-            build_preset: 'release'
-            release_name: 'macos-x64'
-            cc: '/usr/local/opt/llvm/bin/clang'
-            cxx: '/usr/local/opt/llvm/bin/clang++'
+          - platform: macos-13
+            configure_preset: "default"
+            build_preset: "release"
+            release_name: "macos-x64"
+            cc: "/usr/local/opt/llvm/bin/clang"
+            cxx: "/usr/local/opt/llvm/bin/clang++"
 
     runs-on: ${{matrix.platform}}
 
     steps:
-    - uses: actions/checkout@v2
-      with:
-        submodules: 'true'
-
-    - uses: lukka/get-cmake@latest
-
-    - name: Run vcpkg
-      uses: lukka/run-vcpkg@v10
-      with:
-        vcpkgJsonGlob: 'vcpkg.json'
-
-    - name: Install requirements
-      run: sudo apt install libfuse-dev
-      if: matrix.platform == 'ubuntu-latest'
-
-    - name: Install requirements (MacOS)
-      run: |
-           brew update
-           # Temporary fix, see https://github.com/actions/setup-python/issues/577
-           rm /usr/local/bin/2to3 || true
-           rm /usr/local/bin/idle3 || true
-           rm /usr/local/bin/pydoc3 || true
-           rm /usr/local/bin/python3 || true
-           rm /usr/local/bin/python3-config || true
-           brew install llvm
-           brew install macfuse
-           echo "LDFLAGS=-L/usr/local/opt/llvm/lib" >> $GITHUB_ENV
-           echo "CXXFLAGS=-isystem /usr/local/opt/llvm/include" >> $GITHUB_ENV
-      shell: bash
-      if: matrix.platform == 'macos-latest'
-
-    - name: Set compiler
-      run: |
-           echo "CC=${{matrix.cc}}" >> $GITHUB_ENV
-           echo "CXX=${{matrix.cxx}}" >> $GITHUB_ENV
-      shell: bash
-      if: matrix.cc != ''
-
-    - name: Run cmake
-      uses: lukka/run-cmake@v10
-      with:
-        configurePreset: ${{matrix.configure_preset}}
-        buildPreset: ${{matrix.build_preset}}
-
-    - name: Upload wfs-extract
-      uses: actions/upload-artifact@v2
-      with:
-        name: wfs-extract-${{matrix.release_name}}
-        path: build/${{matrix.configure_preset}}/wfs-extract/Release
-    - name: Upload wfs-file-injector
-      uses: actions/upload-artifact@v2
-      with:
-        name: wfs-file-injector-${{matrix.release_name}}
-        path: build/${{matrix.configure_preset}}/wfs-file-injector/Release
-    - name: Upload wfs-fuse
-      uses: actions/upload-artifact@v2
-      with:
-        name: wfs-fuse-${{matrix.release_name}}
-        path: build/${{matrix.configure_preset}}/wfs-fuse/Release
-      if: matrix.platform != 'windows-latest'
-    - name: Upload wfs-info
-      uses: actions/upload-artifact@v2
-      with:
-        name: wfs-info-${{matrix.release_name}}
-        path: build/${{matrix.configure_preset}}/wfs-info/Release
-
-    - name: Prepare Release Windows
-      run: powershell Compress-Archive -Path build\${{matrix.configure_preset}}\wfs-file-injector\Release\wfs-file-injector.exe, build\${{matrix.configure_preset}}\wfs-extract\Release\wfs-extract.exe, build\${{matrix.configure_preset}}\wfs-info\Release\wfs-info.exe -DestinationPath wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
-      if: startsWith(github.ref, 'refs/tags/') && matrix.platform == 'windows-latest'
-    - name: Prepare Release Linux & MacOS
-      run: zip -r -j wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip build/${{matrix.configure_preset}}/wfs-file-injector/Release/wfs-file-injector build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-extract build/${{matrix.configure_preset}}/wfs-fuse/Release/wfs-fuse build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-info
-      if: startsWith(github.ref, 'refs/tags/') && matrix.platform != 'windows-latest'
-
-    - name: Release
-      uses: softprops/action-gh-release@v1
-      if: startsWith(github.ref, 'refs/tags/')
-      with:
-        files: wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
-
+      - uses: actions/checkout@v2
+        with:
+          submodules: "true"
+
+      - uses: lukka/get-cmake@latest
+
+      - name: Run vcpkg
+        uses: lukka/run-vcpkg@v10
+        with:
+          vcpkgJsonGlob: "vcpkg.json"
+
+      - name: Install requirements
+        run: sudo apt install libfuse-dev gcc-13 g++-13
+        if: matrix.platform == 'ubuntu-latest'
+
+      - name: Install requirements (MacOS)
+        run: |
+          brew update
+          # Temporary fix, see https://github.com/actions/setup-python/issues/577
+          rm /usr/local/bin/2to3 || true
+          rm /usr/local/bin/idle3 || true
+          rm /usr/local/bin/pydoc3 || true
+          rm /usr/local/bin/python3 || true
+          rm /usr/local/bin/python3-config || true
+          brew install llvm
+          brew install macfuse
+          echo "LDFLAGS=-L/usr/local/opt/llvm/lib" >> $GITHUB_ENV
+          echo "CXXFLAGS=-isystem /usr/local/opt/llvm/include" >> $GITHUB_ENV
+        shell: bash
+        if: matrix.platform == 'macos-13'
+
+      - name: Set compiler
+        run: |
+          echo "CC=${{matrix.cc}}" >> $GITHUB_ENV
+          echo "CXX=${{matrix.cxx}}" >> $GITHUB_ENV
+        shell: bash
+        if: matrix.cc != ''
+
+      - name: Run cmake
+        uses: lukka/run-cmake@v10
+        with:
+          configurePreset: ${{matrix.configure_preset}}
+          buildPreset: ${{matrix.build_preset}}
+
+      - name: Upload wfs-extract
+        uses: actions/upload-artifact@v2
+        with:
+          name: wfs-extract-${{matrix.release_name}}
+          path: build/${{matrix.configure_preset}}/wfs-extract/Release
+      - name: Upload wfs-file-injector
+        uses: actions/upload-artifact@v2
+        with:
+          name: wfs-file-injector-${{matrix.release_name}}
+          path: build/${{matrix.configure_preset}}/wfs-file-injector/Release
+      - name: Upload wfs-fuse
+        uses: actions/upload-artifact@v2
+        with:
+          name: wfs-fuse-${{matrix.release_name}}
+          path: build/${{matrix.configure_preset}}/wfs-fuse/Release
+        if: matrix.platform != 'windows-latest'
+      - name: Upload wfs-info
+        uses: actions/upload-artifact@v2
+        with:
+          name: wfs-info-${{matrix.release_name}}
+          path: build/${{matrix.configure_preset}}/wfs-info/Release
+
+      - name: Prepare Release Windows
+        run: powershell Compress-Archive -Path build\${{matrix.configure_preset}}\wfs-file-injector\Release\wfs-file-injector.exe, build\${{matrix.configure_preset}}\wfs-extract\Release\wfs-extract.exe, build\${{matrix.configure_preset}}\wfs-info\Release\wfs-info.exe -DestinationPath wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
+        if: startsWith(github.ref, 'refs/tags/') && matrix.platform == 'windows-latest'
+      - name: Prepare Release Linux & MacOS
+        run: zip -r -j wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip build/${{matrix.configure_preset}}/wfs-file-injector/Release/wfs-file-injector build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-extract build/${{matrix.configure_preset}}/wfs-fuse/Release/wfs-fuse build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-info
+        if: startsWith(github.ref, 'refs/tags/') && matrix.platform != 'windows-latest'
+
+      - name: Release
+        uses: softprops/action-gh-release@v1
+        if: startsWith(github.ref, 'refs/tags/')
+        with:
+          files: wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
diff --git a/README.md b/README.md
index c39b91164303..a46cb93180a2 100644
--- a/README.md
+++ b/README.md
@@ -93,7 +93,7 @@ sudo wfs-fuse /dev/sdb /mnt --otp otp.bin --seeprom seeprom.bin -o default_permi
 
 ## Build
 Requirements:
-* Visual Studio 2022 17.4+ / GCC 11+ / LLVM 16+
+* Visual Studio 2022 17.4+ / GCC 13+ / LLVM 17+
 * CMake 3.20+
 * Ninja
 
diff --git a/vcpkg.json b/vcpkg.json
index 729886cb63ed..3ac58e88d78b 100644
--- a/vcpkg.json
+++ b/vcpkg.json
@@ -5,7 +5,6 @@
     "boost-algorithm",
     "boost-dynamic-bitset",
     "boost-endian",
-    "boost-format",
     "boost-iostreams",
     "boost-program-options",
     "cryptopp"
diff --git a/wfs-extract/CMakeLists.txt b/wfs-extract/CMakeLists.txt
index c8de0c7d1047..3e6f33e067b6 100644
--- a/wfs-extract/CMakeLists.txt
+++ b/wfs-extract/CMakeLists.txt
@@ -2,7 +2,7 @@ project(wfs-extract VERSION 1.0.0 LANGUAGES CXX)
 
 add_executable(${PROJECT_NAME} src/main.cpp)
 
-target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_20)
+target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_23)
 target_compile_options(${PROJECT_NAME} PRIVATE
   $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
   $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror>
diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index b07dd34de658..a4daec7bb580 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -10,6 +10,7 @@
 #include <boost/program_options.hpp>
 #include <cstdio>
 #include <filesystem>
+#include <format>
 #include <fstream>
 #include <iostream>
 #include <memory>
@@ -17,7 +18,7 @@
 
 #include <wfslib/wfslib.h>
 
-std::string inline pretify_path(const std::filesystem::path& path) {
+std::string inline prettify_path(const std::filesystem::path& path) {
   return "/" + path.generic_string();
 }
 
@@ -34,14 +35,15 @@ void dumpdir(const std::filesystem::path& target,
       return;
     }
   }
-  try {
-    for (auto item : *dir) {
-      auto const npath = path / item->GetRealName();
+  for (auto [name, item_or_error] : *dir) {
+    auto const npath = path / name;
+    try {
+      auto item = throw_if_error(item_or_error);
       if (verbose)
         std::cout << "Dumping /" << npath.generic_string() << std::endl;
-      if (item->IsDirectory())
+      if (item->IsDirectory()) {
         dumpdir(target, std::dynamic_pointer_cast<Directory>(item), npath, verbose);
-      else if (item->IsFile()) {
+      } else if (item->IsFile()) {
         auto file = std::dynamic_pointer_cast<File>(item);
         std::ofstream output_file((target / npath).string(), std::ios::binary | std::ios::out);
         size_t to_read = file->Size();
@@ -59,9 +61,9 @@ void dumpdir(const std::filesystem::path& target,
         }
         output_file.close();
       }
+    } catch (const WfsException& e) {
+      std::cout << std::format("Error: Failed to dump {} ({})\n", prettify_path(npath), e.what());
     }
-  } catch (std::exception&) {
-    std::cerr << "Error: Failed to dump folder /" << path.generic_string() << std::endl;
   }
 }
 
diff --git a/wfs-file-injector/CMakeLists.txt b/wfs-file-injector/CMakeLists.txt
index 5cabfb894336..fe45a679e7e7 100644
--- a/wfs-file-injector/CMakeLists.txt
+++ b/wfs-file-injector/CMakeLists.txt
@@ -2,7 +2,7 @@ project(wfs-file-injector VERSION 1.0.0 LANGUAGES CXX)
 
 add_executable(${PROJECT_NAME} src/main.cpp)
 
-target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_20)
+target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_23)
 target_compile_options(${PROJECT_NAME} PRIVATE
   $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
   $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror>
diff --git a/wfs-fuse/CMakeLists.txt b/wfs-fuse/CMakeLists.txt
index 24613833a8d0..58088ef469e9 100644
--- a/wfs-fuse/CMakeLists.txt
+++ b/wfs-fuse/CMakeLists.txt
@@ -8,7 +8,7 @@ endif()
 
 add_executable(${PROJECT_NAME} src/main.cpp)
 
-target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_20)
+target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_23)
 target_compile_options(${PROJECT_NAME} PRIVATE
   $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
   $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror -D_FILE_OFFSET_BITS=64>
diff --git a/wfs-fuse/src/main.cpp b/wfs-fuse/src/main.cpp
index 791c11e49ade..ab549ad65576 100644
--- a/wfs-fuse/src/main.cpp
+++ b/wfs-fuse/src/main.cpp
@@ -54,8 +54,8 @@ static int wfs_readdir(const char* path, void* buf, fuse_fill_dir_t filler, off_
   filler(buf, ".", NULL, 0);
   filler(buf, "..", NULL, 0);
 
-  for (auto subitem : *std::dynamic_pointer_cast<Directory>(item)) {
-    filler(buf, subitem->GetName().c_str(), NULL, 0);
+  for (auto [name, subitem] : *std::dynamic_pointer_cast<Directory>(item)) {
+    filler(buf, name.c_str(), NULL, 0);
   }
 
   return 0;
diff --git a/wfs-info/CMakeLists.txt b/wfs-info/CMakeLists.txt
index 282b4d46c503..0238668c97ae 100644
--- a/wfs-info/CMakeLists.txt
+++ b/wfs-info/CMakeLists.txt
@@ -2,7 +2,7 @@ project(wfs-info VERSION 1.0.0 LANGUAGES CXX)
 
 add_executable(${PROJECT_NAME} src/main.cpp)
 
-target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_20)
+target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_23)
 target_compile_options(${PROJECT_NAME} PRIVATE
   $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
   $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror>
diff --git a/wfs-info/src/main.cpp b/wfs-info/src/main.cpp
index 88e6dff60e2c..7e76a82e651f 100644
--- a/wfs-info/src/main.cpp
+++ b/wfs-info/src/main.cpp
@@ -10,6 +10,7 @@
 #include <boost/program_options.hpp>
 #include <cstdio>
 #include <filesystem>
+#include <format>
 #include <fstream>
 #include <iostream>
 #include <memory>
@@ -19,30 +20,26 @@
 #include "../../wfslib/src/area.h"                   // TOOD: Public header?
 #include "../../wfslib/src/free_blocks_allocator.h"  // TOOD: Public header?
 
-std::string inline pretify_path(const std::filesystem::path& path) {
+std::string inline prettify_path(const std::filesystem::path& path) {
   return "/" + path.generic_string();
 }
 
 constexpr int blocks_counts[] = {0, 3, 6, 10, 14, 18, 22, 26};
 
 void dumpArea(int depth, const std::filesystem::path& path, const std::shared_ptr<const Area>& area) {
-  std::cout << std::setw(depth) << std::setfill('\t') << ""
-            << "Area " << pretify_path(path) << " [0x" << std::hex << std::setw(8) << std::setfill('0')
-            << area->BlockNumber() << "-0x" << std::hex << std::setw(8) << std::setfill('0')
-            << area->AbsoluteBlockNumber(area->BlocksCount()) << "]:" << std::endl;
-  auto allocator = area->GetFreeBlocksAllocator();
-  std::cout << std::setw(depth + 1) << std::setfill('\t') << ""
-            << "Free blocks: " << std::hex << std::setw(8) << std::setfill('0')
-            << allocator->header()->free_blocks_count.value() << std::endl;
-  std::cout << std::setw(depth + 1) << std::setfill('\t') << ""
-            << "Free metadata blocks: " << std::hex << std::setw(8) << std::setfill('0')
-            << allocator->header()->free_metadata_blocks_count.value() << std::endl;
-  std::cout << std::setw(depth + 1) << std::setfill('\t') << ""
-            << "Free metadata block: " << std::hex << std::setw(8) << std::setfill('0')
-            << area->AbsoluteBlockNumber(allocator->header()->free_metadata_block.value()) << std::endl;
-  std::cout << std::setw(depth + 1) << std::setfill('\t') << ""
-            << "Unknown: " << std::hex << std::setw(8) << std::setfill('0') << allocator->header()->unknown.value()
-            << std::endl;
+  std::string padding(depth, '\t');
+  std::cout << std::format("{}Area {} [0x{:08x}-0x{:08x}]:\n", padding, prettify_path(path), area->BlockNumber(),
+                           area->AbsoluteBlockNumber(area->BlocksCount()));
+
+  padding += '\t';
+  auto allocator = throw_if_error(area->GetFreeBlocksAllocator());
+  std::cout << std::format("{}Free blocks: 0x{:08x}\n", padding, allocator->header()->free_blocks_count.value());
+  std::cout << std::format("{}Free metadata blocks: 0x{:08x}\n", padding,
+                           allocator->header()->free_metadata_blocks_count.value());
+  std::cout << std::format("{}Free metadata block: 0x{:08x}\n", padding,
+                           area->AbsoluteBlockNumber(allocator->header()->free_metadata_block.value()));
+  std::cout << std::format("{}Unknown: 0x{:08x}\n", padding, allocator->header()->unknown.value());
+
   std::map<uint32_t, uint32_t> free_ranges;
   for (const auto& [tree_block_number, free_tree] : allocator->tree()) {
     int size = 0;
@@ -68,28 +65,27 @@ void dumpArea(int depth, const std::filesystem::path& path, const std::shared_pt
       ++current;
     }
   }
-  std::cout << std::setw(depth + 1) << std::setfill('\t') << ""
-            << "Free ranges:" << std::endl;
+  std::cout << std::format("{}Free ranges:\n", padding);
+  padding += '\t';
   for (const auto& [start_block, end_block] : free_ranges) {
-    std::cout << std::setw(depth + 2) << std::setfill('\t') << ""
-              << "[0x" << std::hex << std::setw(8) << std::setfill('0') << start_block << "-0x" << std::hex
-              << std::setw(8) << std::setfill('0') << end_block << "]" << std::endl;
+    std::cout << std::format("{}[0x{:08x}-0x{:08x}]\n", padding, start_block, end_block);
   }
 }
 
 void dumpdir(int depth, const std::shared_ptr<Directory>& dir, const std::filesystem::path& path) {
-  if (dir->area()->GetRootDirectory()->GetName() == dir->GetName()) {  // TODO: Better check
+  if ((*dir->area()->GetRootDirectory())->GetName() == dir->GetName()) {  // TODO: Better check
     dumpArea(depth, path, dir->area());
     depth += 1;
   }
-  try {
-    for (auto item : *dir) {
-      auto const npath = path / item->GetRealName();
+  for (auto [name, item_or_error] : *dir) {
+    auto const npath = path / name;
+    try {
+      auto item = throw_if_error(item_or_error);
       if (item->IsDirectory())
         dumpdir(depth, std::dynamic_pointer_cast<Directory>(item), npath);
+    } catch (const WfsException& e) {
+      std::cout << std::format("Error: Failed to dump {} ({})\n", prettify_path(npath), e.what());
     }
-  } catch (std::exception&) {
-    std::cerr << "Error: Failed to dump folder " << pretify_path(path) << std::endl;
   }
 }
 
@@ -159,7 +155,7 @@ int main(int argc, char* argv[]) {
     auto device = std::make_shared<FileDevice>(vm["input"].as<std::string>(), 9);
     Wfs::DetectDeviceSectorSizeAndCount(device, key);
     std::cout << "Allocator state:" << std::endl;
-    dumpdir(0, Wfs(device, key).GetRootArea()->GetRootDirectory(), {});
+    dumpdir(0, throw_if_error(Wfs(device, key).GetRootArea()->GetRootDirectory()), {});
     std::cout << "Done!" << std::endl;
   } catch (std::exception& e) {
     std::cerr << "Error: " << e.what() << std::endl;
diff --git a/wfslib b/wfslib
index 61adb33ebf26..c0e97e63a49d 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 61adb33ebf2612a926a64fd918d2f08f50df857d
+Subproject commit c0e97e63a49d74f804e1a4caafe866484dd797b0

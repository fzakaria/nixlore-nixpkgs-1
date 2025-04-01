From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/72] Add wfs-info tool to print free blocks (#15)
Date: Tue, 01 Apr 2025 12:36:47 +0000
Message-ID: <395161.patch.da2003462786@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/da20034627864c331d5b491d3fcaacd84afa3196
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml |   9 ++-
 CMakeLists.txt              |   1 +
 wfs-info/CMakeLists.txt     |  26 ++++++
 wfs-info/src/main.cpp       | 154 ++++++++++++++++++++++++++++++++++++
 wfslib                      |   2 +-
 5 files changed, 189 insertions(+), 3 deletions(-)
 create mode 100644 wfs-info/CMakeLists.txt
 create mode 100644 wfs-info/src/main.cpp

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 23a772df66cd..6f93d4d0e5d3 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -71,12 +71,17 @@ jobs:
         name: wfs-fuse-${{matrix.release_name}}
         path: build/${{matrix.configure_preset}}/wfs-extract/Release
       if: matrix.platform != 'windows-latest'
+    - name: Upload wfs-info
+      uses: actions/upload-artifact@v2
+      with:
+        name: wfs-info-${{matrix.release_name}}
+        path: build/${{matrix.configure_preset}}/wfs-info/Release
 
     - name: Prepare Release Windows
-      run: powershell Compress-Archive -Path build\${{matrix.configure_preset}}\wfs-file-injector\Release\wfs-file-injector.exe, build\${{matrix.configure_preset}}\wfs-extract\Release\wfs-extract.exe -DestinationPath wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
+      run: powershell Compress-Archive -Path build\${{matrix.configure_preset}}\wfs-file-injector\Release\wfs-file-injector.exe, build\${{matrix.configure_preset}}\wfs-extract\Release\wfs-extract.exe, build\${{matrix.configure_preset}}\wfs-info\Release\wfs-info.exe -DestinationPath wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
       if: startsWith(github.ref, 'refs/tags/') && matrix.platform == 'windows-latest'
     - name: Prepare Release Linux
-      run: zip -r -j wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip build/${{matrix.configure_preset}}/wfs-file-injector/Release/wfs-file-injector build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-extract build/${{matrix.configure_preset}}/wfs-fuse/Release/wfs-fuse
+      run: zip -r -j wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip build/${{matrix.configure_preset}}/wfs-file-injector/Release/wfs-file-injector build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-extract build/${{matrix.configure_preset}}/wfs-fuse/Release/wfs-fuse build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-info
       if: startsWith(github.ref, 'refs/tags/') && matrix.platform == 'ubuntu-latest'
 
     - name: Release
diff --git a/CMakeLists.txt b/CMakeLists.txt
index 688b8660fbed..8ad66566e859 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -6,6 +6,7 @@ add_subdirectory(wfslib)
 
 add_subdirectory(wfs-extract)
 add_subdirectory(wfs-file-injector)
+add_subdirectory(wfs-info)
 if(NOT WIN32)
     add_subdirectory(wfs-fuse)
 endif()
diff --git a/wfs-info/CMakeLists.txt b/wfs-info/CMakeLists.txt
new file mode 100644
index 000000000000..282b4d46c503
--- /dev/null
+++ b/wfs-info/CMakeLists.txt
@@ -0,0 +1,26 @@
+project(wfs-info VERSION 1.0.0 LANGUAGES CXX)
+
+add_executable(${PROJECT_NAME} src/main.cpp)
+
+target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_20)
+target_compile_options(${PROJECT_NAME} PRIVATE
+  $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
+  $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror>
+)
+
+if(BUILD_STATIC AND MSVC)
+    set_property(TARGET ${PROJECT_NAME} PROPERTY
+        MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
+endif()
+
+find_package(Boost 1.70.0 COMPONENTS program_options REQUIRED)
+get_property(wfs_include_dirs TARGET wfslib PROPERTY INCLUDE_DIRECTORIES)
+
+target_include_directories(${PROJECT_NAME} PRIVATE ${wfs_include_dirs})
+
+target_link_libraries(${PROJECT_NAME}
+    PRIVATE
+        wfslib
+        Boost::boost
+        Boost::program_options
+)
diff --git a/wfs-info/src/main.cpp b/wfs-info/src/main.cpp
new file mode 100644
index 000000000000..838d1c0fcc89
--- /dev/null
+++ b/wfs-info/src/main.cpp
@@ -0,0 +1,154 @@
+/*
+ * Copyright (C) 2022 koolkdev
+ *
+ * This software may be modified and distributed under the terms
+ * of the MIT license.  See the LICENSE file for details.
+ */
+
+#include <boost/algorithm/string/case_conv.hpp>
+#include <boost/algorithm/string/trim.hpp>
+#include <boost/program_options.hpp>
+#include <cstdio>
+#include <filesystem>
+#include <fstream>
+#include <iostream>
+#include <memory>
+#include <vector>
+
+#include <wfslib/wfslib.h>
+#include "../../wfslib/src/area.h"  // TOOD: Public header?
+
+std::string inline pretify_path(const std::filesystem::path& path) {
+  return "/" + path.generic_string();
+}
+
+constexpr int blocks_counts[] = {0, 3, 6, 10, 14, 18, 22, 26};
+
+void dumpArea(int depth, const std::filesystem::path& path, const std::shared_ptr<Area>& area) {
+  std::cout << std::setw(depth) << std::setfill('\t') << ""
+            << "Area " << pretify_path(path) << " [0x" << std::hex << std::setw(8) << std::setfill('0')
+            << area->BlockNumber() << "-0x" << std::hex << std::setw(8) << std::setfill('0')
+            << area->AbsoluteBlockNumber(area->BlocksCount()) << "]:" << std::endl;
+  const auto& tree = area->GetFreeBlocksAllocatorTree();
+  std::map<uint32_t, uint32_t> free_ranges;
+  for (const auto& [tree_block_number, free_tree] : tree) {
+    int size = 0;
+    for (const auto& free_tree_per_size : free_tree) {
+      for (const auto& [block_number, blocks_count] : free_tree_per_size) {
+        free_ranges[area->AbsoluteBlockNumber(block_number)] =
+            area->AbsoluteBlockNumber(block_number + (static_cast<int>(blocks_count) + 1) * (1 << blocks_counts[size]));
+      }
+      ++size;
+    }
+  }
+  // Coalesce
+  auto current = free_ranges.begin();
+  while (current != free_ranges.end()) {
+    auto next = current;
+    ++next;
+    if (next == free_ranges.end())
+      break;
+    if (current->second == next->first) {
+      current->second = next->second;
+      free_ranges.erase(next);
+    } else {
+      ++current;
+    }
+  }
+  for (const auto& [start_block, end_block] : free_ranges) {
+    std::cout << std::setw(depth + 1) << std::setfill('\t') << ""
+              << "Free range [0x" << std::hex << std::setw(8) << std::setfill('0') << start_block << "-0x" << std::hex
+              << std::setw(8) << std::setfill('0') << end_block << "]" << std::endl;
+  }
+}
+
+void dumpdir(int depth, const std::shared_ptr<Directory>& dir, const std::filesystem::path& path) {
+  if (dir->area()->GetRootDirectory()->GetName() == dir->GetName()) {  // TODO: Better check
+    dumpArea(depth, path, dir->area());
+    depth += 1;
+  }
+  try {
+    for (auto item : *dir) {
+      auto const npath = path / item->GetRealName();
+      if (item->IsDirectory())
+        dumpdir(depth, std::dynamic_pointer_cast<Directory>(item), npath);
+    }
+  } catch (std::exception&) {
+    std::cerr << "Error: Failed to dump folder " << pretify_path(path) << std::endl;
+  }
+}
+
+int main(int argc, char* argv[]) {
+  try {
+    boost::program_options::options_description desc("Allowed options");
+    std::string wfs_path;
+    desc.add_options()("help", "produce help message")("input", boost::program_options::value<std::string>(),
+                                                       "input file")(
+        "otp", boost::program_options::value<std::string>(), "otp file")(
+        "seeprom", boost::program_options::value<std::string>(), "seeprom file (required if usb)")(
+        "mlc", "device is mlc (default: device is usb)")("usb", "device is usb");
+
+    boost::program_options::variables_map vm;
+    boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
+    boost::program_options::notify(vm);
+
+    bool bad = false;
+    if (!vm.count("input")) {
+      std::cerr << "Missing input file (--input)" << std::endl;
+      bad = true;
+    }
+    if (!vm.count("otp")) {
+      std::cerr << "Missing otp file (--otp)" << std::endl;
+      bad = true;
+    }
+    if ((!vm.count("seeprom") && !vm.count("mlc"))) {
+      std::cerr << "Missing seeprom file (--seeprom)" << std::endl;
+      bad = true;
+    }
+    if (vm.count("mlc") + vm.count("usb") > 1) {
+      std::cerr << "Can't specify both --mlc and --usb" << std::endl;
+      bad = true;
+    }
+    if (vm.count("help") || bad) {
+      std::cout << "Usage: wfs-extract --input <input file> --output <output directory> --otp <opt path> [--seeprom "
+                   "<seeprom path>] [--mlc] [--usb] [--dump-path <directory to dump>] [--verbose]"
+                << std::endl;
+      std::cout << desc << "\n";
+      return 1;
+    }
+
+    std::vector<std::byte> key;
+    std::unique_ptr<OTP> otp;
+    // open otp
+    try {
+      otp.reset(OTP::LoadFromFile(vm["otp"].as<std::string>()));
+    } catch (std::exception& e) {
+      std::cerr << "Failed to open OTP: " << e.what() << std::endl;
+      return 1;
+    }
+
+    if (vm.count("mlc")) {
+      // mlc
+      key = otp->GetMLCKey();
+    } else {
+      // usb
+      std::unique_ptr<SEEPROM> seeprom;
+      try {
+        seeprom.reset(SEEPROM::LoadFromFile(vm["seeprom"].as<std::string>()));
+      } catch (std::exception& e) {
+        std::cerr << "Failed to open SEEPROM: " << e.what() << std::endl;
+        return 1;
+      }
+      key = seeprom->GetUSBKey(*otp);
+    }
+    auto device = std::make_shared<FileDevice>(vm["input"].as<std::string>(), 9);
+    Wfs::DetectDeviceSectorSizeAndCount(device, key);
+    std::cout << "Free blocks:" << std::endl;
+    dumpdir(0, Wfs(device, key).GetRootArea()->GetRootDirectory(), {});
+    std::cout << "Done!" << std::endl;
+  } catch (std::exception& e) {
+    std::cerr << "Error: " << e.what() << std::endl;
+    return 1;
+  }
+  return 0;
+}
diff --git a/wfslib b/wfslib
index 41f7b257eab0..e764fc24e35f 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 41f7b257eab0f6c408275fe407239baed63844ad
+Subproject commit e764fc24e35fdcaf7bb476668a8b534c81938dbd

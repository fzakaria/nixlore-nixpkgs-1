From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/72] Add wfs-reencryptor tool (#26)
Date: Tue, 01 Apr 2025 12:36:59 +0000
Message-ID: <395161.patch.eda8d3f07f68@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/eda8d3f07f68f6fd5b81578df802cf7b862cec15
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml    |   9 +-
 CMakeLists.txt                 |   1 +
 README.md                      |  18 ++-
 wfs-file-injector/src/main.cpp |   2 +-
 wfs-info/src/main.cpp          |   2 +-
 wfs-reencryptor/CMakeLists.txt |  26 ++++
 wfs-reencryptor/src/main.cpp   | 238 +++++++++++++++++++++++++++++++++
 wfslib                         |   2 +-
 8 files changed, 292 insertions(+), 6 deletions(-)
 create mode 100644 wfs-reencryptor/CMakeLists.txt
 create mode 100644 wfs-reencryptor/src/main.cpp

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 8792e0eb0dbb..a0d640da73e4 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -121,12 +121,17 @@ jobs:
         with:
           name: wfs-info-${{matrix.release_name}}
           path: build/${{matrix.configure_preset}}/wfs-info/Release
+      - name: Upload wfs-reencryptor
+        uses: actions/upload-artifact@v2
+        with:
+          name: wfs-reencryptor-${{matrix.release_name}}
+          path: build/${{matrix.configure_preset}}/wfs-reencryptor/Release
 
       - name: Prepare Release Windows
-        run: powershell Compress-Archive -Path build\${{matrix.configure_preset}}\wfs-file-injector\Release\wfs-file-injector.exe, build\${{matrix.configure_preset}}\wfs-extract\Release\wfs-extract.exe, build\${{matrix.configure_preset}}\wfs-info\Release\wfs-info.exe -DestinationPath wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
+        run: powershell Compress-Archive -Path build\${{matrix.configure_preset}}\wfs-file-injector\Release\wfs-file-injector.exe, build\${{matrix.configure_preset}}\wfs-extract\Release\wfs-extract.exe, build\${{matrix.configure_preset}}\wfs-info\Release\wfs-info.exe, build\${{matrix.configure_preset}}\wfs-reencryptor\Release\wfs-reencryptor.exe -DestinationPath wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
         if: github.event_name == 'push' && startsWith(github.ref, 'refs/tags/') && matrix.platform == 'windows-latest'
       - name: Prepare Release Linux & MacOS
-        run: zip -r -j wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip build/${{matrix.configure_preset}}/wfs-file-injector/Release/wfs-file-injector build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-extract build/${{matrix.configure_preset}}/wfs-fuse/Release/wfs-fuse build/${{matrix.configure_preset}}/wfs-info/Release/wfs-info
+        run: zip -r -j wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip build/${{matrix.configure_preset}}/wfs-file-injector/Release/wfs-file-injector build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-extract build/${{matrix.configure_preset}}/wfs-fuse/Release/wfs-fuse build/${{matrix.configure_preset}}/wfs-info/Release/wfs-info build/${{matrix.configure_preset}}/wfs-reencryptor/Release/wfs-reencryptor
         if: github.event_name == 'push' && startsWith(github.ref, 'refs/tags/') && matrix.platform != 'windows-latest'
 
       - name: Release
diff --git a/CMakeLists.txt b/CMakeLists.txt
index 8ad66566e859..10590ca724a6 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -7,6 +7,7 @@ add_subdirectory(wfslib)
 add_subdirectory(wfs-extract)
 add_subdirectory(wfs-file-injector)
 add_subdirectory(wfs-info)
+add_subdirectory(wfs-reencryptor)
 if(NOT WIN32)
     add_subdirectory(wfs-fuse)
 endif()
diff --git a/README.md b/README.md
index a46cb93180a2..873981258411 100644
--- a/README.md
+++ b/README.md
@@ -42,7 +42,23 @@ Allowed options:
   --usb                 device is usb
 ```
 
-### wfs-fuse (Linux only)
+### wfs-reencryptor
+A tool reencrypt a disk with a new key.
+```
+Usage: wfs-reencryptor --input <input file> --output <output file> --input-otp <input otp path> --output-otp <output otp path> [--input-seeprom <input seeprom path> --output-seeprom <outpu seeprom path>] [--mlc] [--usb]
+Allowed options:
+  --help                produce help message
+  --input arg           input file
+  --output arg          output file
+  --input-otp arg       input otp file
+  --input-seeprom arg   input seeprom file (required if usb)
+  --output-otp arg      output otp file
+  --output-seeprom arg  output seeprom file (required if usb)
+  --mlc                 device is mlc (default: device is usb)
+  --usb                 device is usb
+```
+
+### wfs-fuse (Linux/MacOS only)
 ```
 wfs-fuse --help
 ```
diff --git a/wfs-file-injector/src/main.cpp b/wfs-file-injector/src/main.cpp
index 304a13cef429..bac447984c3c 100644
--- a/wfs-file-injector/src/main.cpp
+++ b/wfs-file-injector/src/main.cpp
@@ -101,7 +101,7 @@ int main(int argc, char* argv[]) {
     size_t file_size = static_cast<size_t>(input_file.tellg());
     input_file.seekg(0, std::ios::beg);
 
-    auto device = std::make_shared<FileDevice>(vm["image"].as<std::string>(), 9, false);
+    auto device = std::make_shared<FileDevice>(vm["image"].as<std::string>(), 9, 0, false);
     Wfs::DetectDeviceSectorSizeAndCount(device, key);
     auto file = Wfs(device, key).GetFile(boost::to_lower_copy(vm["inject-path"].as<std::string>()));
     if (!file) {
diff --git a/wfs-info/src/main.cpp b/wfs-info/src/main.cpp
index 7e76a82e651f..5cbc3381981f 100644
--- a/wfs-info/src/main.cpp
+++ b/wfs-info/src/main.cpp
@@ -73,7 +73,7 @@ void dumpArea(int depth, const std::filesystem::path& path, const std::shared_pt
 }
 
 void dumpdir(int depth, const std::shared_ptr<Directory>& dir, const std::filesystem::path& path) {
-  if ((*dir->area()->GetRootDirectory())->GetName() == dir->GetName()) {  // TODO: Better check
+  if (dir->IsQuota()) {
     dumpArea(depth, path, dir->area());
     depth += 1;
   }
diff --git a/wfs-reencryptor/CMakeLists.txt b/wfs-reencryptor/CMakeLists.txt
new file mode 100644
index 000000000000..a651621b2d5e
--- /dev/null
+++ b/wfs-reencryptor/CMakeLists.txt
@@ -0,0 +1,26 @@
+project(wfs-reencryptor VERSION 1.0.0 LANGUAGES CXX)
+
+add_executable(${PROJECT_NAME} src/main.cpp)
+
+target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_23)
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
diff --git a/wfs-reencryptor/src/main.cpp b/wfs-reencryptor/src/main.cpp
new file mode 100644
index 000000000000..59d3afa9bcf5
--- /dev/null
+++ b/wfs-reencryptor/src/main.cpp
@@ -0,0 +1,238 @@
+/*
+ * Copyright (C) 2024 koolkdev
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
+#include <format>
+#include <fstream>
+#include <iostream>
+#include <memory>
+#include <vector>
+
+#include <wfslib/blocks_device.h>
+#include <wfslib/wfslib.h>
+// TOOD: Public header?
+#include "../../wfslib/src/area.h"
+#include "../../wfslib/src/device_encryption.h"
+#include "../../wfslib/src/free_blocks_allocator.h"
+
+class ReencryptorBlocksDevice final : public BlocksDevice {
+ public:
+  struct BlockInfo {
+    uint32_t data_size;
+    uint32_t size_in_blocks;
+    uint32_t iv;
+    bool encrypted;
+  };
+  ReencryptorBlocksDevice(const std::shared_ptr<Device>& device, const std::span<std::byte>& key)
+      : BlocksDevice(device, key) {}
+  ~ReencryptorBlocksDevice() final override = default;
+
+  bool ReadBlock(uint32_t block_number,
+                 uint32_t size_in_blocks,
+                 const std::span<std::byte>& data,
+                 const std::span<const std::byte>& hash,
+                 uint32_t iv,
+                 bool encrypt,
+                 bool check_hash) override {
+    assert(check_hash);
+    assert(blocks_.find(block_number) == blocks_.end());
+    bool res = BlocksDevice::ReadBlock(block_number, size_in_blocks, data, hash, iv, encrypt, check_hash);
+    if (!res && block_number == 0)
+      return res;
+    if (res)
+      blocks_[block_number] = BlockInfo{static_cast<uint32_t>(data.size()), size_in_blocks, iv, encrypt};
+    else
+      bad_blocks_[block_number] = BlockInfo{static_cast<uint32_t>(data.size()), size_in_blocks, iv, encrypt};
+    return res;
+  }
+
+  const std::map<uint32_t, BlockInfo>& blocks() { return blocks_; }
+
+  void Reencrypt(std::shared_ptr<BlocksDevice> output_device) {
+    for (const auto& [block_number, info] : blocks()) {
+      std::vector<std::byte> data(info.data_size, std::byte{0});
+      BlocksDevice::ReadBlock(block_number, info.size_in_blocks, data, {}, info.iv, info.encrypted,
+                              /*check_hash=*/false);
+      output_device->WriteBlock(block_number, info.size_in_blocks, data, {}, info.iv, info.encrypted,
+                                /*recalculate_hash=*/false);
+    }
+  }
+
+ private:
+  std::map<uint32_t, BlockInfo> blocks_;
+  std::map<uint32_t, BlockInfo> bad_blocks_;
+};
+
+std::string inline prettify_path(const std::filesystem::path& path) {
+  return "/" + path.generic_string();
+}
+
+void exploreDir(const std::shared_ptr<Directory>& dir, const std::filesystem::path& path, bool shadow = false) {
+  if (!shadow && dir->IsQuota()) {
+    // It is an area, iterate its allocator
+    auto area = dir->area();
+    try {
+      auto allocator = throw_if_error(area->GetFreeBlocksAllocator());
+      for (const auto& [tree_block_number, free_tree] : allocator->tree()) {
+        for (const auto& free_tree_per_size : free_tree) {
+          for (const auto& [block_number, blocks_count] : free_tree_per_size) {
+            std::ignore = block_number;
+            std::ignore = blocks_count;
+          }
+        }
+      }
+    } catch (const WfsException& e) {
+      std::cout << std::format("Error: Failed to explore {} free blocks allocator ({})\n", prettify_path(path),
+                               e.what());
+    }
+    auto shadow_dir_1 = area->GetShadowDirectory1();
+    if (shadow_dir_1.has_value()) {
+      exploreDir(*shadow_dir_1, path / ".shadow_dir_1", true);
+    } else {
+      std::cout << std::format("Error: Failed to explore {} shadow dir 1 ({})\n", prettify_path(path),
+                               WfsException(shadow_dir_1.error()).what());
+    }
+    auto shadow_dir_2 = area->GetShadowDirectory1();
+    if (shadow_dir_2.has_value()) {
+      exploreDir(*shadow_dir_1, path / ".shadow_dir_1", true);
+    } else {
+      std::cout << std::format("Error: Failed to explore {} shadow dir 2 ({})\n", prettify_path(path),
+                               WfsException(shadow_dir_2.error()).what());
+    }
+  }
+  for (auto [name, item_or_error] : *dir) {
+    auto const npath = path / name;
+    try {
+      auto item = throw_if_error(item_or_error);
+      if (item->IsDirectory())
+        exploreDir(std::dynamic_pointer_cast<Directory>(item), npath);
+      else if (item->IsFile()) {
+        auto file = std::dynamic_pointer_cast<File>(item);
+        size_t to_read = file->Size();
+        File::stream stream(file);
+        std::array<char, 0x2000> data;
+        while (to_read > 0) {
+          stream.read(data.data(), std::min(data.size(), to_read));
+          auto read = stream.gcount();
+          if (read <= 0) {
+            std::cerr << "Error: Failed to read /" << npath.generic_string() << std::endl;
+            break;
+          }
+          to_read -= static_cast<size_t>(read);
+        }
+      }
+    } catch (const WfsException& e) {
+      std::cout << std::format("Error: Failed to explore {} ({})\n", prettify_path(npath), e.what());
+    }
+  }
+}
+
+int main(int argc, char* argv[]) {
+  try {
+    boost::program_options::options_description desc("Allowed options");
+    std::string wfs_path;
+    desc.add_options()("help", "produce help message")("input", boost::program_options::value<std::string>(),
+                                                       "input file")(
+        "output", boost::program_options::value<std::string>(), "output file")(
+        "input-otp", boost::program_options::value<std::string>(), "input otp file")(
+        "input-seeprom", boost::program_options::value<std::string>(), "input seeprom file (required if usb)")(
+        "output-otp", boost::program_options::value<std::string>(), "output otp file")(
+        "output-seeprom", boost::program_options::value<std::string>(), "output seeprom file (required if usb)")(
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
+    if (!vm.count("output")) {
+      std::cerr << "Missing output file (--output)" << std::endl;
+      bad = true;
+    }
+    if (!vm.count("input-otp")) {
+      std::cerr << "Missing input otp file (--input-otp)" << std::endl;
+      bad = true;
+    }
+    if (!vm.count("output-otp")) {
+      std::cerr << "Missing output otp file (--output-otp)" << std::endl;
+      bad = true;
+    }
+    if ((!vm.count("input-seeprom") && !vm.count("mlc"))) {
+      std::cerr << "Missing input seeprom file (--input-seeprom)" << std::endl;
+      bad = true;
+    }
+    if ((!vm.count("output-seeprom") && !vm.count("mlc"))) {
+      std::cerr << "Missing output seeprom file (--output-seeprom)" << std::endl;
+      bad = true;
+    }
+    if (vm.count("mlc") + vm.count("usb") > 1) {
+      std::cerr << "Can't specify both --mlc and --usb" << std::endl;
+      bad = true;
+    }
+    if (vm.count("help") || bad) {
+      std::cout << "Usage: wfs-reencryptor --input <input file> --output <output file> --input-otp <input otp path> "
+                   "--output-otp "
+                   "<output otp path> [--input-seeprom <input seeprom path> --output-seeprom <outpu seeprom path>] "
+                   "[--mlc] [--usb]"
+                << std::endl;
+      std::cout << desc << "\n";
+      return 1;
+    }
+
+    std::vector<std::byte> input_key, output_key;
+    std::unique_ptr<OTP> input_otp, output_otp;
+    // open otp
+    try {
+      input_otp.reset(OTP::LoadFromFile(vm["input-otp"].as<std::string>()));
+      output_otp.reset(OTP::LoadFromFile(vm["output-otp"].as<std::string>()));
+    } catch (std::exception& e) {
+      std::cerr << "Failed to open OTP: " << e.what() << std::endl;
+      return 1;
+    }
+
+    if (vm.count("mlc")) {
+      // mlc
+      input_key = input_otp->GetMLCKey();
+      output_key = output_otp->GetMLCKey();
+    } else {
+      // usb
+      std::unique_ptr<SEEPROM> input_seeprom, output_seeprom;
+      try {
+        input_seeprom.reset(SEEPROM::LoadFromFile(vm["input-seeprom"].as<std::string>()));
+        output_seeprom.reset(SEEPROM::LoadFromFile(vm["output-seeprom"].as<std::string>()));
+      } catch (std::exception& e) {
+        std::cerr << "Failed to open SEEPROM: " << e.what() << std::endl;
+        return 1;
+      }
+      input_key = input_seeprom->GetUSBKey(*input_otp);
+      output_key = output_seeprom->GetUSBKey(*output_otp);
+    }
+    auto input_device = std::make_shared<FileDevice>(vm["input"].as<std::string>(), 9);
+    Wfs::DetectDeviceSectorSizeAndCount(input_device, input_key);
+    auto output_device =
+        std::make_shared<FileDevice>(vm["output"].as<std::string>(), input_device->Log2SectorSize(),
+                                     input_device->SectorsCount(), /*read_only=*/false, /*create=*/true);
+    std::cout << "Exploring blocks..." << std::endl;
+    auto reencryptor = std::make_shared<ReencryptorBlocksDevice>(input_device, input_key);
+    exploreDir(throw_if_error(Wfs(reencryptor).GetRootArea()->GetRootDirectory()), {});
+    std::cout << std::format("Found {} blocks! Reencrypting...\n", reencryptor->blocks().size());
+    reencryptor->Reencrypt(std::make_shared<BlocksDevice>(output_device, output_key));
+    std::cout << "Done!" << std::endl;
+  } catch (std::exception& e) {
+    std::cerr << "Error: " << e.what() << std::endl;
+    return 1;
+  }
+  return 0;
+}
diff --git a/wfslib b/wfslib
index 9a9d2c01cadb..ba491a3b7020 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 9a9d2c01cadbfc0cd70b7b47fcf98d704af93e70
+Subproject commit ba491a3b70207d41620f6a6befdba9e158c1db33

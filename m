From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/72] use `std::println` instead of `std::cout` and `std::format` (#38)
Date: Tue, 01 Apr 2025 12:37:17 +0000
Message-ID: <395161.patch.2b7898ad388c@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/2b7898ad388c22626bba6a95851786020a3fafb2
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml    | 14 +++++-----
 README.md                      |  9 +++----
 wfs-extract/src/main.cpp       | 44 +++++++++++++++----------------
 wfs-file-injector/src/main.cpp | 33 ++++++++++++-----------
 wfs-fuse/src/main.cpp          | 31 +++++++++++++---------
 wfs-info/src/main.cpp          | 48 ++++++++++++++++------------------
 wfs-reencryptor/src/main.cpp   | 41 ++++++++++++++---------------
 7 files changed, 108 insertions(+), 112 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index d5e93377e8b2..b9be78e9b798 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -65,28 +65,28 @@ jobs:
           sudo apt install gcc-14 g++-14
           sudo apt install libfuse-dev
         if: matrix.platform == 'ubuntu-latest'
-
-      - name: Install requirements (MacOS)
+    
+      - name: Brew python fix
         run: |
-          brew update
           # Temporary fix, see https://github.com/actions/setup-python/issues/577
           rm /usr/local/bin/2to3 || true
           rm /usr/local/bin/idle3 || true
           rm /usr/local/bin/pydoc3 || true
           rm /usr/local/bin/python3 || true
           rm /usr/local/bin/python3-config || true
-          brew install llvm
-          brew install macfuse
         shell: bash
         if: matrix.platform == 'macos-13'
 
-      - name: Install requirements (MacOS arm64)
+      - name: Install requirements (MacOS)
         run: |
           brew update
           brew install llvm
           brew install macfuse
+          # Hack to properly target the os libcxx dynlib
+          sed -i '' '/^#define _LIBCPP_HAS_NO_VENDOR_AVAILABILITY_ANNOTATIONS/d' "$(brew --prefix llvm)"/include/c++/v1/__config_site
+          echo "CXXFLAGS=-mmacos-version-min=13.3" >> $GITHUB_ENV
         shell: bash
-        if: matrix.platform == 'macos-14'
+        if: matrix.platform == 'macos-13' || matrix.platform == 'macos-14'
 
       - name: Set compiler
         run: |
diff --git a/README.md b/README.md
index 20ba93a5d099..b518d40ce562 100644
--- a/README.md
+++ b/README.md
@@ -148,10 +148,7 @@ brew install cmake ninja pkg-config llvm macfuse
 ```
 Build using the installled llvm:
 ```
-# For x86-64
-export CC=/usr/local/opt/llvm/bin/clang
-export CXX=/usr/local/opt/llvm/bin/clang++
-# For arm
-export CC=/opt/homebrew/opt/llvm/bin/clang
-export CXX=/opt/homebrew/opt/llvm/bin/clang++
+export CC="$(brew --prefix llvm)"/bin/clang
+export CXX="$(brew --prefix llvm)"/bin/clang++
+export LDFLAGS=-L"$(brew --prefix llvm)"/lib/c++
 ```
diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index 3a5322e3a5e1..e5e41a60c0bf 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -9,10 +9,10 @@
 #include <boost/program_options.hpp>
 #include <cstdio>
 #include <filesystem>
-#include <format>
 #include <fstream>
 #include <iostream>
 #include <memory>
+#include <print>
 #include <vector>
 
 #include <wfslib/wfslib.h>
@@ -30,7 +30,7 @@ void dumpdir(const std::filesystem::path& target,
     target_dir /= path;
   if (!std::filesystem::exists(target_dir)) {
     if (!std::filesystem::create_directories(target_dir)) {
-      std::cerr << "Error: Failed to create directory " << target_dir.string() << std::endl;
+      std::println(std::cerr, "Error: Failed to create directory {}", target_dir.string());
       return;
     }
   }
@@ -39,7 +39,7 @@ void dumpdir(const std::filesystem::path& target,
     try {
       auto item = throw_if_error(item_or_error);
       if (verbose)
-        std::cout << "Dumping /" << npath.generic_string() << std::endl;
+        std::println("Dumping /{}", npath.generic_string());
       if (item->is_directory()) {
         dumpdir(target, std::dynamic_pointer_cast<Directory>(item), npath, verbose);
       } else if (item->is_file()) {
@@ -52,7 +52,7 @@ void dumpdir(const std::filesystem::path& target,
           stream.read(data.data(), std::min(data.size(), to_read));
           auto read = stream.gcount();
           if (read <= 0) {
-            std::cerr << "Error: Failed to read /" << npath.generic_string() << std::endl;
+            std::println(std::cerr, "Error: Failed to read /{}", npath.generic_string());
             break;
           }
           output_file.write(data.data(), read);
@@ -61,7 +61,7 @@ void dumpdir(const std::filesystem::path& target,
         output_file.close();
       }
     } catch (const WfsException& e) {
-      std::cout << std::format("Error: Failed to dump {} ({})\n", prettify_path(npath), e.what());
+      std::println(std::cerr, "Error: Failed to dump {} ({})", prettify_path(npath), e.what());
     }
   }
 }
@@ -112,10 +112,10 @@ int main(int argc, char* argv[]) {
       boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
 
       if (vm.count("help")) {
-        std::cout << "usage: wfs-extract --input <input file> [--type <type>]" << std::endl
-                  << "                   [--otp <path> [--seeprom <path>]]" << std::endl
-                  << "                   [--dump-path <directory to dump>] [--verbose]" << std::endl
-                  << std::endl;
+        std::println("usage: wfs-extract --input <input file> [--type <type>]");
+        std::println("                   [--otp <path> [--seeprom <path>]]");
+        std::println("                   [--dump-path <directory to dump>] [--verbose]");
+        std::println("");
         std::cout << desc << std::endl;
         return 0;
       }
@@ -139,8 +139,8 @@ int main(int argc, char* argv[]) {
         throw boost::program_options::error("Missing --seeprom");
 
     } catch (const boost::program_options::error& e) {
-      std::cerr << "Error: " << e.what() << std::endl;
-      std::cerr << "Use --help to display program options" << std::endl;
+      std::println(std::cerr, "Error: {}", e.what());
+      std::println(std::cerr, "Use --help to display program options");
       return 1;
     }
 
@@ -154,9 +154,9 @@ int main(int argc, char* argv[]) {
       auto wfs_with_usr_dir = Recovery::OpenUsrDirectoryWithoutWfsDeviceHeader(device, key);
       if (!wfs_with_usr_dir.has_value()) {
         if (wfs_with_usr_dir.error() == WfsError::kInvalidWfsVersion) {
-          std::cerr
-              << "Error: Didn't find directory at the expected location, either the /usr dir is also corrupted or "
-                 "the keys are wrong";
+          std::println(std::cerr,
+                       "Error: Didn't find directory at the expected location, either the /usr dir is also corrupted "
+                       "or the keys are wrong");
         } else {
           throw WfsException(wfs_with_usr_dir.error());
         }
@@ -169,17 +169,17 @@ int main(int argc, char* argv[]) {
         } else if (dump_path.starts_with("usr/")) {
           dump_path = dump_path.substr(4);
         } else {
-          std::cerr << "Error: can only dump the /usr directory in this mode";
+          std::println(std::cerr, "Error: can only dump the /usr directory in this mode");
           return 1;
         }
       }
       auto dir = (*wfs_with_usr_dir)->GetDirectory(dump_path);
       if (!dir) {
-        std::cerr << "Error: Didn't find directory /usr/" << dump_path << " in wfs" << std::endl;
+        std::println(std::cerr, "Error: Didn't find directory /usr/{} in wfs", dump_path);
         return 1;
       }
       dumpdir(std::filesystem::path(output_path), dir, "usr/" + dump_path, verbose);
-      std::cout << "Done!" << std::endl;
+      std::println("Done!");
       return 0;
     }
 
@@ -187,21 +187,21 @@ int main(int argc, char* argv[]) {
     auto detection_result = Recovery::DetectDeviceParams(device, key);
     if (detection_result.has_value()) {
       if (*detection_result == WfsError::kInvalidWfsVersion)
-        std::cerr << "Error: Incorrect WFS version, possible wrong keys";
+        std::println(std::cerr, "Error: Incorrect WFS version, possible wrong keys");
       else
         throw WfsException(*detection_result);
       return 1;
     }
     auto dir = throw_if_error(WfsDevice::Open(device, key))->GetDirectory(dump_path);
     if (!dir) {
-      std::cerr << "Error: Didn't find directory " << dump_path << " in wfs" << std::endl;
+      std::println(std::cerr, "Error: Didn't find directory {} in wfs", dump_path);
       return 1;
     }
-    std::cout << "Dumping..." << std::endl;
+    std::println("Dumping...");
     dumpdir(std::filesystem::path(output_path), dir, dump_path, verbose);
-    std::cout << "Done!" << std::endl;
+    std::println("Done!");
   } catch (std::exception& e) {
-    std::cerr << "Error: " << e.what() << std::endl;
+    std::println(std::cerr, "Error: {}", e.what());
     return 1;
   }
   return 0;
diff --git a/wfs-file-injector/src/main.cpp b/wfs-file-injector/src/main.cpp
index 930e13b7def8..7ef8eae7f999 100644
--- a/wfs-file-injector/src/main.cpp
+++ b/wfs-file-injector/src/main.cpp
@@ -6,10 +6,10 @@
  */
 
 #include <boost/program_options.hpp>
-#include <cstdio>
 #include <fstream>
 #include <iostream>
 #include <memory>
+#include <print>
 #include <vector>
 
 #include <wfslib/wfslib.h>
@@ -60,11 +60,10 @@ int main(int argc, char* argv[]) {
       boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
 
       if (vm.count("help")) {
-        std::cout << "usage: wfs-file-injector --image <wfs image> [--type <type>]" << std::endl
-                  << "                         [--otp <path> [--seeprom <path>]]" << std::endl
-                  << "                         --inject-file <file to inject> --inject-path <file path in wfs>"
-                  << std::endl
-                  << std::endl;
+        std::println("usage: wfs-file-injector --image <wfs image> [--type <type>]");
+        std::println("                         [--otp <path> [--seeprom <path>]]");
+        std::println("                         --inject-file <file to inject> --inject-path <file path in wfs>");
+        std::println("");
         std::cout << desc << std::endl;
         return 0;
       }
@@ -85,8 +84,8 @@ int main(int argc, char* argv[]) {
         throw boost::program_options::error("Missing --seeprom");
 
     } catch (const boost::program_options::error& e) {
-      std::cerr << "Error: " << e.what() << std::endl;
-      std::cerr << "Use --help to display program options" << std::endl;
+      std::println(std::cerr, "Error: {}", e.what());
+      std::println(std::cerr, "Use --help to display program options");
       return 1;
     }
 
@@ -94,12 +93,12 @@ int main(int argc, char* argv[]) {
 
     std::ifstream input_file(inject_file, std::ios::binary | std::ios::in);
     if (input_file.fail()) {
-      std::cerr << "Failed to open file to inject" << std::endl;
+      std::println(std::cerr, "Failed to open file to inject");
       return 1;
     }
     input_file.seekg(0, std::ios::end);
     if (static_cast<uint64_t>(input_file.tellg()) > SIZE_MAX) {
-      std::cerr << "Error: File to inject too big" << std::endl;
+      std::println(std::cerr, "Error: File to inject too big");
       return 1;
     }
     size_t file_size = static_cast<size_t>(input_file.tellg());
@@ -109,19 +108,19 @@ int main(int argc, char* argv[]) {
     auto detection_result = Recovery::DetectDeviceParams(device, key);
     if (detection_result.has_value()) {
       if (*detection_result == WfsError::kInvalidWfsVersion)
-        std::cerr << "Error: Incorrect WFS version, possible wrong keys";
+        std::println(std::cerr, "Error: Incorrect WFS version, possible wrong keys");
       else
         throw WfsException(*detection_result);
       return 1;
     }
     auto file = throw_if_error(WfsDevice::Open(device, key))->GetFile(inject_path);
     if (!file) {
-      std::cerr << "Error: Didn't find file " << inject_path << " in wfs" << std::endl;
+      std::println(std::cerr, "Error: Didn't find file {} in wfs", inject_path);
       return 1;
     }
     if (file_size > file->SizeOnDisk()) {
-      std::cerr << "Error: File to inject too big (wanted size: " << file_size
-                << " bytes, available size: " << file->SizeOnDisk() << ")" << std::endl;
+      std::println(std::cerr, "Error: File to inject too big (wanted size: {} bytes, available size: {})", file_size,
+                   file->SizeOnDisk());
       return 1;
     }
     File::stream stream(file);
@@ -131,7 +130,7 @@ int main(int argc, char* argv[]) {
       input_file.read(data.data(), std::min(data.size(), to_copy));
       auto read = input_file.gcount();
       if (read <= 0) {
-        std::cerr << "Error: Failed to read file to inject" << std::endl;
+        std::println(std::cerr, "Error: Failed to read file to inject");
         return 1;
       }
       stream.write(data.data(), read);
@@ -142,9 +141,9 @@ int main(int argc, char* argv[]) {
     if (file_size < file->Size()) {
       file->Resize(file_size);
     }
-    std::cout << "Done!" << std::endl;
+    std::println("Done!");
   } catch (std::exception& e) {
-    std::cerr << "Error: " << e.what() << std::endl;
+    std::println(std::cerr, "Error: {}", e.what());
     return 1;
   }
   return 0;
diff --git a/wfs-fuse/src/main.cpp b/wfs-fuse/src/main.cpp
index 1f46c5cd3c46..16f646e957f7 100644
--- a/wfs-fuse/src/main.cpp
+++ b/wfs-fuse/src/main.cpp
@@ -11,7 +11,7 @@
 #include <mutex>
 #include <string>
 
-static std::shared_ptr<WfsDevice> wfs_device;
+static std::shared_ptr<WfsDevice> g_wfs_device;
 
 struct locked_stream {
   std::unique_ptr<File::stream> stream;
@@ -21,7 +21,7 @@ struct locked_stream {
 static int wfs_getattr(const char* path, struct stat* stbuf) {
   memset(stbuf, 0, sizeof(struct stat));
 
-  auto item = wfs_device->GetObject(path);
+  auto item = g_wfs_device->GetObject(path);
   if (!item)
     return -ENOENT;
   if (item->is_directory()) {
@@ -47,7 +47,7 @@ static int wfs_readdir(const char* path, void* buf, fuse_fill_dir_t filler, off_
   (void)offset;
   (void)fi;
 
-  auto item = wfs_device->GetObject(path);
+  auto item = g_wfs_device->GetObject(path);
   if (!item || !item->is_directory())
     return -ENOENT;
 
@@ -62,7 +62,7 @@ static int wfs_readdir(const char* path, void* buf, fuse_fill_dir_t filler, off_
 }
 
 static int wfs_open(const char* path, struct fuse_file_info* fi) {
-  auto item = wfs_device->GetObject(path);
+  auto item = g_wfs_device->GetObject(path);
   if (!item->is_file())
     return -ENOENT;
 
@@ -96,7 +96,7 @@ static int wfs_read(const char* path, char* buf, size_t size, off_t offset, stru
 
 int wfs_readlink(const char* path, [[maybe_unused]] char* buf, [[maybe_unused]] size_t size) {
   // TODO
-  auto item = wfs_device->GetObject(path);
+  auto item = g_wfs_device->GetObject(path);
   if (!item || !item->is_link())
     return -ENOENT;
 
@@ -190,7 +190,7 @@ int main(int argc, char* argv[]) {
     return 1;
   }
   if (fuse_opt_parse(&args, &param, wfs_opts, wfs_process_arg)) {
-    printf("failed to parse option\n");
+    fprintf(stderr, "failed to parse option\n");
     return 1;
   }
 
@@ -202,15 +202,15 @@ int main(int argc, char* argv[]) {
   is_mlc = param.type && !strcmp(param.type, "mlc");
   is_plain = param.type && !strcmp(param.type, "plain");
   if (!is_usb && !is_mlc && !is_plain) {
-    printf("Unsupported type (--type=usb/mlc/plain)\n");
+    fprintf(stderr, "Unsupported type (--type=usb/mlc/plain)\n");
     return 1;
   }
   if ((is_mlc || is_usb) && !param.otp) {
-    printf("Missing otp file (--otp)\n");
+    fprintf(stderr, "Missing otp file (--otp)\n");
     return 1;
   }
   if (is_usb && !param.seeprom) {
-    printf("Missing seeprom file (--seeprom)\n");
+    fprintf(stderr, "Missing seeprom file (--seeprom)\n");
     return 1;
   }
   if (param.otp)
@@ -224,14 +224,19 @@ int main(int argc, char* argv[]) {
     auto detection_result = Recovery::DetectDeviceParams(device, key);
     if (detection_result.has_value()) {
       if (*detection_result == WfsError::kInvalidWfsVersion)
-        std::cerr << "Error: Incorrect WFS version, possible wrong keys";
+        fprintf(stderr, "Error: Incorrect WFS version, possible wrong keys\n");
       else
-        throw WfsException(*detection_result);
+        fprintf(stderr, "Error: %s\n", WfsException(*detection_result).what());
       return 1;
     }
-    wfs_device = throw_if_error(WfsDevice::Open(device, key));
+    auto wfs_device = WfsDevice::Open(device, key);
+    if (!wfs_device.has_value()) {
+      fprintf(stderr, "Error: %s\n", WfsException(wfs_device.error()).what());
+      return 1;
+    }
+    g_wfs_device = std::move(*wfs_device);
   } catch (std::exception& e) {
-    std::cerr << "Error: " << e.what() << std::endl;
+    fprintf(stderr, "Error: %s\n", e.what());
     return 1;
   }
 
diff --git a/wfs-info/src/main.cpp b/wfs-info/src/main.cpp
index 89fc35cc45c3..23f07db266fa 100644
--- a/wfs-info/src/main.cpp
+++ b/wfs-info/src/main.cpp
@@ -6,12 +6,11 @@
  */
 
 #include <boost/program_options.hpp>
-#include <cstdio>
 #include <filesystem>
-#include <format>
 #include <fstream>
 #include <iostream>
 #include <memory>
+#include <print>
 #include <vector>
 
 #include <wfslib/wfslib.h>
@@ -25,19 +24,19 @@ std::string inline prettify_path(const std::filesystem::path& path) {
 
 void quotaInfo(int depth, const std::filesystem::path& path, const std::shared_ptr<QuotaArea>& quota) {
   std::string padding(depth, '\t');
-  std::cout << std::format("{}Area {} [0x{:08x}-0x{:08x}]:\n", padding, prettify_path(path),
-                           quota->device_block_number(), quota->to_area_block_number(quota->blocks_count()));
+  std::println("{}Area {} [0x{:08x}-0x{:08x}]:", padding, prettify_path(path), quota->device_block_number(),
+               quota->to_area_block_number(quota->blocks_count()));
 
   padding += '\t';
   std::shared_ptr<FreeBlocksAllocator> allocator = throw_if_error(quota->GetFreeBlocksAllocator());
   FreeBlocksTree tree(allocator.get());
   auto* allocator_header = EPTree(allocator.get()).extra_header();
 
-  std::cout << std::format("{}Free blocks: 0x{:08x}\n", padding, allocator_header->free_blocks_count.value());
-  std::cout << std::format("{}Free metadata blocks: 0x{:08x}\n", padding,
-                           quota->to_device_block_number(allocator_header->free_blocks_cache_count.value()));
-  std::cout << std::format("{}Free metadata block: 0x{:08x}\n", padding,
-                           quota->to_device_block_number(allocator_header->free_blocks_cache_count.value()));
+  std::println("{}Free blocks: 0x{:08x}", padding, allocator_header->free_blocks_count.value());
+  std::println("{}Free metadata blocks: 0x{:08x}", padding,
+               quota->to_device_block_number(allocator_header->free_blocks_cache_count.value()));
+  std::println("{}Free metadata block: 0x{:08x}", padding,
+               quota->to_device_block_number(allocator_header->free_blocks_cache_count.value()));
 
   std::vector<FreeBlocksRangeInfo> ranges;
   for (const auto& extent : tree) {
@@ -47,11 +46,11 @@ void quotaInfo(int depth, const std::filesystem::path& path, const std::shared_p
       ranges.push_back({extent.block_number(), extent.blocks_count()});
   }
 
-  std::cout << std::format("{}Free ranges:\n", padding);
+  std::println("{}Free ranges:", padding);
   padding += '\t';
   for (const auto& range : ranges) {
-    std::cout << std::format("{}[0x{:08x}-0x{:08x}]\n", padding, quota->to_device_block_number(range.block_number),
-                             quota->to_device_block_number(range.block_number + range.blocks_count));
+    std::println("{}[0x{:08x}-0x{:08x}]", padding, quota->to_device_block_number(range.block_number),
+                 quota->to_device_block_number(range.block_number + range.blocks_count));
   }
 }
 
@@ -67,7 +66,7 @@ void dirInfo(int depth, const std::shared_ptr<Directory>& dir, const std::filesy
       if (item->is_directory())
         dirInfo(depth, std::dynamic_pointer_cast<Directory>(item), npath);
     } catch (const WfsException& e) {
-      std::cout << std::format("Error: Failed to dump {} ({})\n", prettify_path(npath), e.what());
+      std::println(std::cerr, "Error: Failed to dump {} ({})", prettify_path(npath), e.what());
     }
   }
 }
@@ -112,10 +111,9 @@ int main(int argc, char* argv[]) {
       boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
 
       if (vm.count("help")) {
-        std::cout << "usage: wfs-info --input <input file> [--type <type>]" << std::endl
-                  << "                [--otp <path> [--seeprom <path>]]" << std::endl
-                  << std::endl
-                  << std::endl;
+        std::println("usage: wfs-info --input <input file> [--type <type>]");
+        std::println("                [--otp <path> [--seeprom <path>]]");
+        std::println("");
         std::cout << desc << std::endl;
         return 0;
       }
@@ -136,8 +134,8 @@ int main(int argc, char* argv[]) {
         throw boost::program_options::error("Missing --seeprom");
 
     } catch (const boost::program_options::error& e) {
-      std::cerr << "Error: " << e.what() << std::endl;
-      std::cerr << "Use --help to display program options" << std::endl;
+      std::println(std::cerr, "Error: {}", e.what());
+      std::println(std::cerr, "Use --help to display program options");
       return 1;
     }
 
@@ -146,20 +144,20 @@ int main(int argc, char* argv[]) {
     auto detection_result = Recovery::DetectDeviceParams(device, key);
     if (detection_result.has_value()) {
       if (*detection_result == WfsError::kInvalidWfsVersion)
-        std::cerr << "Error: Incorrect WFS version, possible wrong keys";
+        std::println(std::cerr, "Error: Incorrect WFS version, possible wrong keys");
       else
         throw WfsException(*detection_result);
       return 1;
     }
     auto wfs_device = throw_if_error(WfsDevice::Open(device, key));
-    std::cout << "Allocator state:" << std::endl;
+    std::println("Allocator state:");
     auto transactions_area = throw_if_error(wfs_device->GetTransactionsArea());
-    std::cout << std::format("Transactions area [0x{:08x}-0x{:08x}]\n", transactions_area->device_block_number(),
-                             transactions_area->to_device_blocks_count(transactions_area->blocks_count()));
+    std::println("Transactions area [0x{:08x}-0x{:08x}]", transactions_area->device_block_number(),
+                 transactions_area->to_device_blocks_count(transactions_area->blocks_count()));
     dirInfo(0, throw_if_error(wfs_device->GetRootDirectory()), {});
-    std::cout << "Done!" << std::endl;
+    std::println("Done!");
   } catch (std::exception& e) {
-    std::cerr << "Error: " << e.what() << std::endl;
+    std::println(std::cerr, "Error: {}", e.what());
     return 1;
   }
   return 0;
diff --git a/wfs-reencryptor/src/main.cpp b/wfs-reencryptor/src/main.cpp
index 328c1992ef87..979327dd5de8 100644
--- a/wfs-reencryptor/src/main.cpp
+++ b/wfs-reencryptor/src/main.cpp
@@ -8,10 +8,10 @@
 #include <boost/program_options.hpp>
 #include <cstdio>
 #include <filesystem>
-#include <format>
 #include <fstream>
 #include <iostream>
 #include <memory>
+#include <print>
 #include <vector>
 
 #include <wfslib/blocks_device.h>
@@ -83,18 +83,17 @@ void exploreDir(const std::shared_ptr<Directory>& dir, const std::filesystem::pa
       for ([[maybe_unused]] const auto& extent : tree) {
       }
     } catch (const WfsException& e) {
-      std::cout << std::format("Error: Failed to explore {} free blocks allocator ({})\n", prettify_path(path),
-                               e.what());
+      std::println(std::cerr, "Error: Failed to explore {} free blocks allocator ({})", prettify_path(path), e.what());
     }
     try {
       exploreDir(throw_if_error(quota->GetShadowDirectory1()), path / ".shadow_dir_1", true);
     } catch (const WfsException& e) {
-      std::cout << std::format("Error: Failed to explore {} shadow dir 12 ({})\n", prettify_path(path), e.what());
+      std::println(std::cerr, "Error: Failed to explore {} shadow dir 12 ({})", prettify_path(path), e.what());
     }
     try {
       exploreDir(throw_if_error(quota->GetShadowDirectory2()), path / ".shadow_dir_2", true);
     } catch (const WfsException& e) {
-      std::cout << std::format("Error: Failed to explore {} shadow dir 2 ({})\n", prettify_path(path), e.what());
+      std::println(std::cerr, "Error: Failed to explore {} shadow dir 2 ({})", prettify_path(path), e.what());
     }
   }
   for (auto [name, item_or_error] : *dir) {
@@ -112,14 +111,14 @@ void exploreDir(const std::shared_ptr<Directory>& dir, const std::filesystem::pa
           stream.read(data.data(), std::min(data.size(), to_read));
           auto read = stream.gcount();
           if (read <= 0) {
-            std::cerr << "Error: Failed to read /" << npath.generic_string() << std::endl;
+            std::println(std::cerr, "Error: Failed to read /{}", npath.generic_string());
             break;
           }
           to_read -= static_cast<size_t>(read);
         }
       }
     } catch (const WfsException& e) {
-      std::cout << std::format("Error: Failed to explore {} ({})\n", prettify_path(npath), e.what());
+      std::println(std::cerr, "Error: Failed to explore {} ({})", prettify_path(npath), e.what());
     }
   }
 }
@@ -128,12 +127,12 @@ void exploreTransactions(const std::shared_ptr<WfsDevice>& wfs_device) {
   try {
     throw_if_error(wfs_device->GetTransactionsArea(false));
   } catch (const WfsException& e) {
-    std::cout << std::format("Error: Failed to explore transactions area 1 ({})\n", e.what());
+    std::println(std::cerr, "Error: Failed to explore transactions area 1 ({})", e.what());
   }
   try {
     throw_if_error(wfs_device->GetTransactionsArea(true));
   } catch (const WfsException& e) {
-    std::cout << std::format("Error: Failed to explore transactions area 2 ({})\n", e.what());
+    std::println(std::cerr, "Error: Failed to explore transactions area 2 ({})", e.what());
   }
 }
 
@@ -183,12 +182,10 @@ int main(int argc, char* argv[]) {
       boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
 
       if (vm.count("help")) {
-        std::cout << "usage: wfs-reencryptor --input <input file> [--output <output file>]" << std::endl
-                  << "                       [--input-type <type>] [--input-otp <path> [--input-seeprom <path>]]"
-                  << std::endl
-                  << "                       [--output-type <type>] [--output-otp <path> [--output-seeprom <path>]]"
-                  << std::endl
-                  << std::endl;
+        std::println("usage: wfs-reencryptor --input <input file> [--output <output file>]");
+        std::println("                       [--input-type <type>] [--input-otp <path> [--input-seeprom <path>]]");
+        std::println("                       [--output-type <type>] [--output-otp <path> [--output-seeprom <path>]]");
+        std::println("");
         std::cout << desc << std::endl;
         return 0;
       }
@@ -225,8 +222,8 @@ int main(int argc, char* argv[]) {
         throw boost::program_options::error("Missing --output-seeprom");
 
     } catch (const boost::program_options::error& e) {
-      std::cerr << "Error: " << e.what() << std::endl;
-      std::cerr << "Use --help to display program options" << std::endl;
+      std::println(std::cerr, "Error: {}", e.what());
+      std::println(std::cerr, "Use --help to display program options");
       return 1;
     }
 
@@ -237,7 +234,7 @@ int main(int argc, char* argv[]) {
     auto detection_result = Recovery::DetectDeviceParams(input_device, input_key);
     if (detection_result.has_value()) {
       if (*detection_result == WfsError::kInvalidWfsVersion)
-        std::cerr << "Error: Incorrect WFS version, possible wrong keys";
+        std::println(std::cerr, "Error: Incorrect WFS version, possible wrong keys");
       else
         throw WfsException(*detection_result);
       return 1;
@@ -248,17 +245,17 @@ int main(int argc, char* argv[]) {
                                                                     /*read_only=*/false, /*open_create=*/true)
                                      : input_device;
 
-    std::cout << "Exploring blocks..." << std::endl;
+    std::println("Exploring blocks...");
     auto reencryptor = std::make_shared<ReencryptorBlocksDevice>(input_device, input_key);
 
     auto wfs_device = throw_if_error(WfsDevice::Open(reencryptor));
     exploreTransactions(wfs_device);
     exploreDir(throw_if_error(wfs_device->GetRootDirectory()), {});
-    std::cout << std::format("Found {} blocks! Reencrypting...\n", reencryptor->blocks().size());
+    std::println("Found {} blocks! Reencrypting...", reencryptor->blocks().size());
     reencryptor->Reencrypt(std::make_shared<ReencryptorBlocksDevice>(output_device, output_key));
-    std::cout << "Done!" << std::endl;
+    std::println("Done!");
   } catch (std::exception& e) {
-    std::cerr << "Error: " << e.what() << std::endl;
+    std::println(std::cerr, "Error: {}", e.what());
     return 1;
   }
   return 0;

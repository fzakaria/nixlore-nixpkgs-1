From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/72] wfs-extract: fix paths, fix bug with path with upper case, update wfslib
Date: Tue, 01 Apr 2025 12:36:35 +0000
Message-ID: <395161.patch.8b2f1e8fec70@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/8b2f1e8fec702ced9051a81ee7d0125e4025a38c
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 vcpkg.json                     |  1 +
 wfs-extract/src/main.cpp       | 37 ++++++++++++++++++++--------------
 wfs-file-injector/src/main.cpp |  7 ++++---
 wfslib                         |  2 +-
 4 files changed, 28 insertions(+), 19 deletions(-)

diff --git a/vcpkg.json b/vcpkg.json
index 57e2a568743d..dfcab8efd1b5 100644
--- a/vcpkg.json
+++ b/vcpkg.json
@@ -2,6 +2,7 @@
   "name": "wfs-tools",
   "version-string": "1.0.0",
   "dependencies": [
+    "boost-algorithm",
     "boost-endian",
     "boost-format",
     "boost-iostreams",
diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index 457dcec1727a..2557b4bd23e4 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -5,6 +5,8 @@
  * of the MIT license.  See the LICENSE file for details.
  */
 
+#include <boost/algorithm/string/case_conv.hpp>
+#include <boost/algorithm/string/trim.hpp>
 #include <boost/program_options.hpp>
 #include <cstdio>
 #include <filesystem>
@@ -15,25 +17,30 @@
 
 #include <wfslib/wfslib.h>
 
+std::string inline pretify_path(const std::filesystem::path& path) {
+  return "/" + path.generic_string();
+}
+
 void dumpdir(const std::filesystem::path& target,
              const std::shared_ptr<Directory>& dir,
              const std::filesystem::path& path,
-             const std::string& pretty_path,
              bool verbose) {
-  if (!std::filesystem::exists(target / path)) {
-    if (!std::filesystem::create_directories(target / path)) {
-      std::cerr << "Error: Failed to create directory " << (target / path) << std::endl;
+  auto target_dir = target;
+  if (!path.empty())
+    target_dir /= path;
+  if (!std::filesystem::exists(target_dir)) {
+    if (!std::filesystem::create_directories(target_dir)) {
+      std::cerr << "Error: Failed to create directory " << (target_dir) << std::endl;
       return;
     }
   }
   try {
     for (auto item : *dir) {
       auto const npath = path / item->GetRealName();
-      auto const npretty_path = pretty_path + (pretty_path.ends_with("/") ? "" : "/") + item->GetRealName();
       if (verbose)
-        std::cout << "Dumping " << npretty_path << std::endl;
+        std::cout << "Dumping /" << npath.generic_string() << std::endl;
       if (item->IsDirectory())
-        dumpdir(target, std::dynamic_pointer_cast<Directory>(item), npath, npretty_path, verbose);
+        dumpdir(target, std::dynamic_pointer_cast<Directory>(item), npath, verbose);
       else if (item->IsFile()) {
         auto file = std::dynamic_pointer_cast<File>(item);
         std::ofstream output_file((target / npath).string(), std::ios::binary | std::ios::out);
@@ -41,20 +48,20 @@ void dumpdir(const std::filesystem::path& target,
         File::stream stream(file);
         std::array<char, 0x2000> data;
         while (to_read > 0) {
-          stream.read(&*data.begin(), std::min(data.size(), to_read));
+          stream.read(data.data(), std::min(data.size(), to_read));
           auto read = stream.gcount();
           if (read <= 0) {
-            std::cerr << "Error: Failed to read " << npath << std::endl;
+            std::cerr << "Error: Failed to read /" << npath << std::endl;
             break;
           }
-          output_file.write((char*)&*data.begin(), read);
+          output_file.write(data.data(), read);
           to_read -= static_cast<size_t>(read);
         }
         output_file.close();
       }
     }
   } catch (std::exception&) {
-    std::cerr << "Error: Failed to dump folder " << path << std::endl;
+    std::cerr << "Error: Failed to dump folder /" << path << std::endl;
   }
 }
 
@@ -130,15 +137,15 @@ int main(int argc, char* argv[]) {
     }
     auto device = std::make_shared<FileDevice>(vm["input"].as<std::string>(), 9);
     Wfs::DetectDeviceSectorSizeAndCount(device, key);
-    auto dir = Wfs(device, key).GetDirectory(vm["dump-path"].as<std::string>());
+    auto dump_path = std::filesystem::path(vm["dump-path"].as<std::string>()).generic_string();
+    boost::trim_if(dump_path, boost::is_any_of("/"));
+    auto dir = Wfs(device, key).GetDirectory(boost::to_lower_copy(dump_path));
     if (!dir) {
       std::cerr << "Error: Didn't find directory " << vm["dump-path"].as<std::string>() << " in wfs" << std::endl;
       return 1;
     }
     std::cout << "Dumping..." << std::endl;
-    auto pretty_path = vm["dump-path"].as<std::string>();
-    dumpdir(std::filesystem::path(vm["output"].as<std::string>()), dir, std::filesystem::path(""),
-            vm["dump-path"].as<std::string>(), !!vm.count("verbose"));
+    dumpdir(std::filesystem::path(vm["output"].as<std::string>()), dir, dump_path, !!vm.count("verbose"));
     std::cout << "Done!" << std::endl;
   } catch (std::exception& e) {
     std::cerr << "Error: " << e.what() << std::endl;
diff --git a/wfs-file-injector/src/main.cpp b/wfs-file-injector/src/main.cpp
index e753deebb4f6..304a13cef429 100644
--- a/wfs-file-injector/src/main.cpp
+++ b/wfs-file-injector/src/main.cpp
@@ -5,6 +5,7 @@
  * of the MIT license.  See the LICENSE file for details.
  */
 
+#include <boost/algorithm/string/case_conv.hpp>
 #include <boost/program_options.hpp>
 #include <cstdio>
 #include <fstream>
@@ -102,7 +103,7 @@ int main(int argc, char* argv[]) {
 
     auto device = std::make_shared<FileDevice>(vm["image"].as<std::string>(), 9, false);
     Wfs::DetectDeviceSectorSizeAndCount(device, key);
-    auto file = Wfs(device, key).GetFile(vm["inject-path"].as<std::string>());
+    auto file = Wfs(device, key).GetFile(boost::to_lower_copy(vm["inject-path"].as<std::string>()));
     if (!file) {
       std::cerr << "Error: Didn't find file " << vm["inject-path"].as<std::string>() << " in wfs" << std::endl;
       return 1;
@@ -116,13 +117,13 @@ int main(int argc, char* argv[]) {
     std::vector<char> data(0x2000);
     size_t to_copy = file_size;
     while (to_copy > 0) {
-      input_file.read((char*)&*data.begin(), std::min(data.size(), to_copy));
+      input_file.read(data.data(), std::min(data.size(), to_copy));
       auto read = input_file.gcount();
       if (read <= 0) {
         std::cerr << "Error: Failed to read file to inject" << std::endl;
         return 1;
       }
-      stream.write(&*data.begin(), read);
+      stream.write(data.data(), read);
       to_copy -= static_cast<size_t>(read);
     }
     input_file.close();
diff --git a/wfslib b/wfslib
index df403d58f09e..56ad5a2af65b 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit df403d58f09e4dfcaa957cc4e61bcc8a81f8f564
+Subproject commit 56ad5a2af65b1df108236abf4280584fef8a14f2

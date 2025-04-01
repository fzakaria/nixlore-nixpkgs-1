From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/72] replace boost::filesystem with std::filesystem
Date: Tue, 01 Apr 2025 12:36:34 +0000
Message-ID: <395161.patch.616a74cc3277@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/616a74cc3277d93f723d8937ccb998e14045ab53
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 vcpkg.json                       |  1 -
 wfs-extract/CMakeLists.txt       |  3 +--
 wfs-extract/src/main.cpp         | 23 +++++++++++++----------
 wfs-file-injector/CMakeLists.txt |  3 +--
 wfs-file-injector/src/main.cpp   |  1 -
 wfslib                           |  2 +-
 6 files changed, 16 insertions(+), 17 deletions(-)

diff --git a/vcpkg.json b/vcpkg.json
index 00a0568e9922..57e2a568743d 100644
--- a/vcpkg.json
+++ b/vcpkg.json
@@ -4,7 +4,6 @@
   "dependencies": [
     "boost-endian",
     "boost-format",
-    "boost-filesystem",
     "boost-iostreams",
     "boost-program-options",
     "cryptopp"
diff --git a/wfs-extract/CMakeLists.txt b/wfs-extract/CMakeLists.txt
index 2f50432f316b..5c06ed3bb6f1 100644
--- a/wfs-extract/CMakeLists.txt
+++ b/wfs-extract/CMakeLists.txt
@@ -13,7 +13,7 @@ if (BUILD_STATIC_MSVC)
         MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
 endif()
 
-find_package(Boost 1.70.0 COMPONENTS filesystem program_options REQUIRED)
+find_package(Boost 1.70.0 COMPONENTS program_options REQUIRED)
 get_property(wfs_include_dirs TARGET wfslib PROPERTY INCLUDE_DIRECTORIES)
 
 target_include_directories(${PROJECT_NAME} PRIVATE ${wfs_include_dirs})
@@ -22,6 +22,5 @@ target_link_libraries(${PROJECT_NAME}
     PRIVATE
         wfslib
         Boost::boost
-        Boost::filesystem
         Boost::program_options
 )
diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index c6c8e4c83dc7..457dcec1727a 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -5,9 +5,9 @@
  * of the MIT license.  See the LICENSE file for details.
  */
 
-#include <boost/filesystem.hpp>
 #include <boost/program_options.hpp>
 #include <cstdio>
+#include <filesystem>
 #include <fstream>
 #include <iostream>
 #include <memory>
@@ -15,23 +15,25 @@
 
 #include <wfslib/wfslib.h>
 
-void dumpdir(const boost::filesystem::path& target,
+void dumpdir(const std::filesystem::path& target,
              const std::shared_ptr<Directory>& dir,
-             const boost::filesystem::path& path,
+             const std::filesystem::path& path,
+             const std::string& pretty_path,
              bool verbose) {
-  if (!boost::filesystem::exists(target / path)) {
-    if (!boost::filesystem::create_directories(target / path)) {
+  if (!std::filesystem::exists(target / path)) {
+    if (!std::filesystem::create_directories(target / path)) {
       std::cerr << "Error: Failed to create directory " << (target / path) << std::endl;
       return;
     }
   }
   try {
     for (auto item : *dir) {
-      boost::filesystem::path npath = path / item->GetRealName();
+      auto const npath = path / item->GetRealName();
+      auto const npretty_path = pretty_path + (pretty_path.ends_with("/") ? "" : "/") + item->GetRealName();
       if (verbose)
-        std::cout << "Dumping " << npath << std::endl;
+        std::cout << "Dumping " << npretty_path << std::endl;
       if (item->IsDirectory())
-        dumpdir(target, std::dynamic_pointer_cast<Directory>(item), npath, verbose);
+        dumpdir(target, std::dynamic_pointer_cast<Directory>(item), npath, npretty_path, verbose);
       else if (item->IsFile()) {
         auto file = std::dynamic_pointer_cast<File>(item);
         std::ofstream output_file((target / npath).string(), std::ios::binary | std::ios::out);
@@ -134,8 +136,9 @@ int main(int argc, char* argv[]) {
       return 1;
     }
     std::cout << "Dumping..." << std::endl;
-    dumpdir(boost::filesystem::path(vm["output"].as<std::string>()), dir, boost::filesystem::path(""),
-            !!vm.count("verbose"));
+    auto pretty_path = vm["dump-path"].as<std::string>();
+    dumpdir(std::filesystem::path(vm["output"].as<std::string>()), dir, std::filesystem::path(""),
+            vm["dump-path"].as<std::string>(), !!vm.count("verbose"));
     std::cout << "Done!" << std::endl;
   } catch (std::exception& e) {
     std::cerr << "Error: " << e.what() << std::endl;
diff --git a/wfs-file-injector/CMakeLists.txt b/wfs-file-injector/CMakeLists.txt
index f820e69f862d..1db589b9776b 100644
--- a/wfs-file-injector/CMakeLists.txt
+++ b/wfs-file-injector/CMakeLists.txt
@@ -13,7 +13,7 @@ if (BUILD_STATIC_MSVC)
         MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
 endif()
 
-find_package(Boost 1.70.0 COMPONENTS filesystem program_options REQUIRED)
+find_package(Boost 1.70.0 COMPONENTS program_options REQUIRED)
 get_property(wfs_include_dirs TARGET wfslib PROPERTY INCLUDE_DIRECTORIES)
 
 target_include_directories(${PROJECT_NAME} PRIVATE ${wfs_include_dirs})
@@ -22,6 +22,5 @@ target_link_libraries(${PROJECT_NAME}
     PRIVATE
         wfslib
         Boost::boost
-        Boost::filesystem
         Boost::program_options
 )
diff --git a/wfs-file-injector/src/main.cpp b/wfs-file-injector/src/main.cpp
index 0159e269f6ae..e753deebb4f6 100644
--- a/wfs-file-injector/src/main.cpp
+++ b/wfs-file-injector/src/main.cpp
@@ -5,7 +5,6 @@
  * of the MIT license.  See the LICENSE file for details.
  */
 
-#include <boost/filesystem.hpp>
 #include <boost/program_options.hpp>
 #include <cstdio>
 #include <fstream>
diff --git a/wfslib b/wfslib
index 5bb2e9df2760..df403d58f09e 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 5bb2e9df276095ba6e84f29725e09100333ac044
+Subproject commit df403d58f09e4dfcaa957cc4e61bcc8a81f8f564

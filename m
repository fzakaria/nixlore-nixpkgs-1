From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/72] remove unnecessary boost dependency (#27)
Date: Tue, 01 Apr 2025 12:37:02 +0000
Message-ID: <395161.patch.6c2e44647f33@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/6c2e44647f33f0bc7a638734da39ef609563935a
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 vcpkg.json                     | 1 -
 wfs-extract/src/main.cpp       | 3 +--
 wfs-file-injector/src/main.cpp | 3 +--
 wfs-info/src/main.cpp          | 2 --
 wfs-reencryptor/src/main.cpp   | 2 --
 wfslib                         | 2 +-
 6 files changed, 3 insertions(+), 10 deletions(-)

diff --git a/vcpkg.json b/vcpkg.json
index 3ac58e88d78b..bd6a259138e9 100644
--- a/vcpkg.json
+++ b/vcpkg.json
@@ -4,7 +4,6 @@
   "dependencies": [
     "boost-algorithm",
     "boost-dynamic-bitset",
-    "boost-endian",
     "boost-iostreams",
     "boost-program-options",
     "cryptopp"
diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index a4daec7bb580..621da39c4b17 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -5,7 +5,6 @@
  * of the MIT license.  See the LICENSE file for details.
  */
 
-#include <boost/algorithm/string/case_conv.hpp>
 #include <boost/algorithm/string/trim.hpp>
 #include <boost/program_options.hpp>
 #include <cstdio>
@@ -141,7 +140,7 @@ int main(int argc, char* argv[]) {
     Wfs::DetectDeviceSectorSizeAndCount(device, key);
     auto dump_path = std::filesystem::path(vm["dump-path"].as<std::string>()).generic_string();
     boost::trim_if(dump_path, boost::is_any_of("/"));
-    auto dir = Wfs(device, key).GetDirectory(boost::to_lower_copy(dump_path));
+    auto dir = Wfs(device, key).GetDirectory(dump_path);
     if (!dir) {
       std::cerr << "Error: Didn't find directory " << vm["dump-path"].as<std::string>() << " in wfs" << std::endl;
       return 1;
diff --git a/wfs-file-injector/src/main.cpp b/wfs-file-injector/src/main.cpp
index bac447984c3c..fb7c46ddf8f2 100644
--- a/wfs-file-injector/src/main.cpp
+++ b/wfs-file-injector/src/main.cpp
@@ -5,7 +5,6 @@
  * of the MIT license.  See the LICENSE file for details.
  */
 
-#include <boost/algorithm/string/case_conv.hpp>
 #include <boost/program_options.hpp>
 #include <cstdio>
 #include <fstream>
@@ -103,7 +102,7 @@ int main(int argc, char* argv[]) {
 
     auto device = std::make_shared<FileDevice>(vm["image"].as<std::string>(), 9, 0, false);
     Wfs::DetectDeviceSectorSizeAndCount(device, key);
-    auto file = Wfs(device, key).GetFile(boost::to_lower_copy(vm["inject-path"].as<std::string>()));
+    auto file = Wfs(device, key).GetFile(vm["inject-path"].as<std::string>());
     if (!file) {
       std::cerr << "Error: Didn't find file " << vm["inject-path"].as<std::string>() << " in wfs" << std::endl;
       return 1;
diff --git a/wfs-info/src/main.cpp b/wfs-info/src/main.cpp
index 5cbc3381981f..17a363779176 100644
--- a/wfs-info/src/main.cpp
+++ b/wfs-info/src/main.cpp
@@ -5,8 +5,6 @@
  * of the MIT license.  See the LICENSE file for details.
  */
 
-#include <boost/algorithm/string/case_conv.hpp>
-#include <boost/algorithm/string/trim.hpp>
 #include <boost/program_options.hpp>
 #include <cstdio>
 #include <filesystem>
diff --git a/wfs-reencryptor/src/main.cpp b/wfs-reencryptor/src/main.cpp
index aa33b0dd95af..23d1ac1cd841 100644
--- a/wfs-reencryptor/src/main.cpp
+++ b/wfs-reencryptor/src/main.cpp
@@ -5,8 +5,6 @@
  * of the MIT license.  See the LICENSE file for details.
  */
 
-#include <boost/algorithm/string/case_conv.hpp>
-#include <boost/algorithm/string/trim.hpp>
 #include <boost/program_options.hpp>
 #include <cstdio>
 #include <filesystem>
diff --git a/wfslib b/wfslib
index c67ff8d25641..54d8fc9dd8e1 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit c67ff8d256413f087b15abdbd677363bc8b03864
+Subproject commit 54d8fc9dd8e15fba520c3dffbdb8021fb8718d65
